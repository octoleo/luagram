"""Exercise the operator-to-CI handoff without an account, Docker or GitHub access."""

import base64
import importlib.util
import io
import os
import struct
import subprocess
import tempfile
from contextlib import redirect_stdout
from pathlib import Path
from unittest import TestCase, main, mock

from cryptography.exceptions import InvalidTag

spec = importlib.util.spec_from_file_location("ci", Path(__file__).resolve().parents[1] / "tools/ci_session.py")
ci = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ci)

API_ID = "321"
API_HASH = "12" * 16
SESSION = struct.pack("<4siBB", b"LG01", int(API_ID), 2, 0) + os.urandom(256)
SUCCESS = b"PASS  Direct session, identity, dialogs, Saved Messages and update difference\n"
SAVED = (
    b"PASS  Saved Messages send and readback\n"
    b"PASS  Saved Messages reply and parent\n"
    b"PASS  Saved Messages edit and readback\n"
    b"PASS  Saved Messages upload and byte-for-byte download\n"
    b"PASS  Saved Messages deletion and verified cleanup\n"
)
SECOND = struct.pack("<4siBB", b"LG01", int(API_ID), 4, 0) + os.urandom(256)
PAIR = (
    b"PASS  Pair distinct users and verified peers\n"
    b"PASS  Pair typing and cancellation\n"
    b"PASS  Pair delivery, synchronization and read receipt\n"
    b"PASS  Pair reply, edit and reaction\n"
    b"PASS  Pair file delivery and byte-for-byte download\n"
    b"PASS  Pair deletion verified by both users\n"
)
ROLES = b"PASS  Pair private group and channel roles\n"


def settings():
    return dict(zip(ci.NAMES, [API_ID, API_HASH, ci.seal(SESSION, API_HASH)]))


class PortableTest(TestCase):
    def test_round_trip_and_rejection(self):
        for raw in (SESSION, SESSION + b"12345678"):
            blob = ci.seal(raw, API_HASH)
            self.assertNotEqual(blob, ci.seal(raw, API_HASH))
            self.assertEqual(ci.restore(API_ID, API_HASH, blob), raw)
            altered = bytearray(base64.b64decode(blob))
            altered[-1] ^= 1
            with self.assertRaises(InvalidTag):
                ci.restore(API_ID, API_HASH, base64.b64encode(altered))
            for app_id, digest in (("322", API_HASH), (API_ID, "23" * 16)):
                with self.assertRaises(InvalidTag):
                    ci.restore(app_id, digest, blob)
        for bad in (SESSION[1:], SESSION + b"a", SESSION[:8] + b"\6" + SESSION[9:],
                    SESSION[:9] + b"\1" + SESSION[10:]):
            with self.assertRaises(ValueError):
                ci.seal(bad, API_HASH)

    @mock.patch.object(ci.subprocess, "run")
    def test_secret_values_go_only_to_gh_stdin(self, run):
        values = settings()
        ci.publish(*values.values())
        self.assertEqual(run.call_count, 4)
        for call, (name, value) in zip(run.call_args_list, values.items()):
            self.assertEqual(call.args[0], ["gh", "secret", "set", name, "--repo", "octoleo/luagram"])
            self.assertEqual(call.kwargs["input"], value.encode("ascii"))
            self.assertTrue(call.kwargs["check"] and call.kwargs["capture_output"])
        self.assertEqual(run.call_args.args[0][1:4], ["variable", "set", "LUAGRAM_LIVE"])
        run.reset_mock()
        run.side_effect = subprocess.CalledProcessError(1, "gh")
        with self.assertRaises(subprocess.CalledProcessError):
            ci.publish(*values.values())
        self.assertEqual(run.call_count, 1)

    @mock.patch.dict(os.environ, {"TELEGRAM_API_HASH": API_HASH}, clear=True)
    def test_export_refuses_overwrite(self):
        with tempfile.TemporaryDirectory() as directory, redirect_stdout(io.StringIO()):
            target = Path(directory) / "session.ci.b64"
            with mock.patch.object(ci.sys, "stdin", buffer=io.BytesIO(SESSION)):
                ci.prepare("export", target)
            self.assertEqual(ci.restore(API_ID, API_HASH, target.read_text()), SESSION)
            self.assertEqual(target.stat().st_mode & 0o777, 0o600)
            os.environ["TELEGRAM_API_HASH"] = API_HASH
            with mock.patch.object(ci.sys, "stdin", buffer=io.BytesIO(SESSION)):
                with self.assertRaises(FileExistsError):
                    ci.prepare("export", target)

    @mock.patch.dict(os.environ, {}, clear=True)
    @mock.patch.object(ci.subprocess, "run")
    def test_missing_mismatched_or_failed_login_stops(self, run):
        with self.assertRaises(SystemExit):
            ci.verify()
        os.environ.update(settings())
        os.environ["TELEGRAM_API_ID"] = "1"
        with self.assertRaises(InvalidTag):
            ci.verify()
        run.assert_not_called()
        for status in (0, 1):
            os.environ.update(settings())
            run.reset_mock()
            run.return_value = subprocess.CompletedProcess([], status, b"unexpected", b"private_data")
            log = io.StringIO()
            with redirect_stdout(log), self.assertRaises(SystemExit) as failure:
                ci.verify()
            self.assertNotIn("private_data", str(failure.exception) + log.getvalue())
            self.assertEqual(run.call_count, 1)

    @mock.patch.dict(os.environ, {}, clear=True)
    @mock.patch.object(ci.subprocess, "run")
    def test_transport_error_omits_response(self, run):
        os.environ.update(settings())
        run.return_value = subprocess.CompletedProcess([], 1, b"", b"request failed (http_403) private_data")
        with redirect_stdout(io.StringIO()), self.assertRaises(SystemExit) as error:
            ci.verify()
        self.assertIn("http_403", str(error.exception))
        self.assertNotIn("private_data", str(error.exception))
        self.assertEqual(run.call_count, 1)

    @mock.patch.dict(os.environ, {}, clear=True)
    def test_independent_sequential_containers(self):
        values = settings()
        os.environ.update(values)
        calls = []

        def docker(args, **kwargs):
            self.assertTrue(set(os.environ).isdisjoint(ci.NAMES))
            self.assertEqual(args[:2], ["docker", "run"])
            self.assertIn("--read-only", args)
            self.assertIn("--interactive", args)
            self.assertNotIn("--env", args)
            self.assertNotIn("-e", args)
            self.assertEqual(kwargs["input"], SESSION)
            self.assertTrue(kwargs["capture_output"])
            calls.append(args[-1])
            return subprocess.CompletedProcess(args, 0, SUCCESS, b"")

        log = io.StringIO()
        with mock.patch.object(ci.subprocess, "run", docker), redirect_stdout(log):
            ci.verify()
        self.assertEqual(calls, ["check", "portable"])
        self.assertNotIn(values["LUAGRAM_SESSION_B64"], log.getvalue())

    @mock.patch.dict(os.environ, {}, clear=True)
    @mock.patch.object(ci, "run_container")
    def test_saved_messages_only_after_successful_read(self, run):
        os.environ.update(settings())
        run.return_value = subprocess.CompletedProcess([], 0, b"", b"")
        with redirect_stdout(io.StringIO()), self.assertRaises(SystemExit):
            ci.verify(saved_messages=True)
        run.assert_called_once_with("check", SESSION)

        os.environ.update(settings())
        run.reset_mock()
        run.side_effect = [subprocess.CompletedProcess([], 0, SUCCESS, b""),
                           subprocess.CompletedProcess([], 0, SUCCESS + SAVED, b"")]
        with redirect_stdout(io.StringIO()) as output:
            ci.verify(saved_messages=True)
        self.assertEqual(run.call_args_list, [mock.call("check", SESSION), mock.call("lifecycle", SESSION)])
        self.assertEqual(output.getvalue().count("PASS  Restored session"), 2)
        self.assertIn(SAVED.decode("ascii"), output.getvalue())

    def test_saved_messages_requires_complete_ordered_output_and_clean_exit(self):
        complete = SUCCESS + SAVED
        stages = SAVED.splitlines(keepends=True)
        for reported in [SUCCESS, SAVED, complete + stages[0], complete + b"::error::private_data",
                         SUCCESS + b"".join(reversed(stages)),
                         *(complete.replace(stage, b"") for stage in stages)]:
            with redirect_stdout(io.StringIO()) as output, self.assertRaises(SystemExit) as failure:
                ci.check_result("lifecycle", subprocess.CompletedProcess([], 0, reported, b""))
            self.assertNotIn("private_data", output.getvalue() + str(failure.exception))
        for status, stderr in ((1, b""), (0, b"FAIL  Saved Messages cleanup\n")):
            with redirect_stdout(io.StringIO()), self.assertRaises(SystemExit):
                ci.check_result("lifecycle", subprocess.CompletedProcess([], status, complete, stderr))

    def test_cleanup_notice_cannot_replace_confirmation(self):
        notice = b"INFO  Saved Messages rechecking a still-visible ID\n"
        with redirect_stdout(io.StringIO()) as output:
            ci.check_result("lifecycle", subprocess.CompletedProcess([], 0, SUCCESS + notice + SAVED, b""))
            with self.assertRaises(SystemExit):
                ci.check_result("lifecycle", subprocess.CompletedProcess([], 0, SUCCESS + notice, b""))
        self.assertIn(notice.decode("ascii"), output.getvalue())

    def test_failed_saved_operation_reports_only_verified_stages_and_known_errors(self):
        progress = SUCCESS + SAVED.splitlines(keepends=True)[0]
        stderr = (b"FAIL  Saved Messages reply\nFAIL  Saved Messages cleanup\n"
                  b"FAIL  Saved Messages edit private_data\n"
                  b"::error::private_data REPLY_MESSAGE_ID_INVALID\n")
        result = subprocess.CompletedProcess([], 1, progress + b"private_data", stderr)
        with redirect_stdout(io.StringIO()) as output, self.assertRaises(SystemExit) as failure:
            ci.check_result("lifecycle", result)
        log = output.getvalue() + str(failure.exception)
        for line in ("PASS  Saved Messages send and readback", "FAIL  Saved Messages reply",
                     "FAIL  Saved Messages cleanup", "REPLY_MESSAGE_ID_INVALID"):
            self.assertIn(line, log)
        for value in ("private_data", "::error::", "PASS  Saved Messages reply", "FAIL  Saved Messages edit"):
            self.assertNotIn(value, log)


@mock.patch.dict(os.environ, {}, clear=True)
class PairTest(TestCase):
    def credentials(self, first=SESSION, second=SECOND):
        os.environ.update(TELEGRAM_API_ID=API_ID, TELEGRAM_API_HASH=API_HASH,
                          LUAGRAM_SESSION_B64=ci.seal(first, API_HASH),
                          LUAGRAM_SECOND_SESSION_B64=ci.seal(second, API_HASH))

    def test_second_upload_refuses_implicit_or_primary_session(self):
        live = Path(ci.__file__).with_name("live")
        with tempfile.TemporaryDirectory() as home:
            state = Path(home) / ".local/state/luagram"
            state.mkdir(parents=True)
            primary = state / "ci.gpg"
            default = state / "test.gpg"
            primary.touch(mode=0o600)
            default.touch(mode=0o600)
            alias = state / "another-name.gpg"
            os.link(primary, alias)
            # Prevent any real gh access even if the guard regresses.
            gh = Path(home) / "gh"
            gh.write_text("#!/bin/sh\nexit 1\n")
            gh.chmod(0o700)
            env = {"HOME": home, "PATH": home + ":/usr/bin:/bin"}
            for selected in (None, default, primary, alias):
                if selected:
                    env["LUAGRAM_SESSION"] = str(selected)
                result = subprocess.run([live, "github-second"], capture_output=True, env=env)
                self.assertEqual(result.returncode, 2)
                self.assertIn(b"Set LUAGRAM_SESSION", result.stderr)

    @mock.patch.object(ci.subprocess, "run")
    def test_provisioning_preserves_primary_and_sets_opt_in_last(self, run):
        self.credentials()
        with mock.patch.object(ci.sys, "stdin", buffer=io.BytesIO(SECOND)), redirect_stdout(io.StringIO()) as log:
            ci.prepare("github-second", None)
        self.assertEqual(run.call_count, 2)
        upload, enable = run.call_args_list
        self.assertEqual(upload.args[0], ["gh", "secret", "set", "LUAGRAM_SECOND_SESSION_B64",
                                         "--repo", "octoleo/luagram"])
        bundle = upload.kwargs["input"].decode("ascii")
        self.assertEqual(ci.restore(API_ID, API_HASH, bundle), SECOND)
        self.assertNotIn(bundle, log.getvalue())
        self.assertNotIn(API_HASH, log.getvalue())
        self.assertEqual(enable.args[0], ["gh", "variable", "set", "LUAGRAM_TWO_ACCOUNT",
                                         "--repo", "octoleo/luagram", "--body", "true"])
        self.assertTrue(all(c.kwargs["check"] and c.kwargs["capture_output"] for c in run.call_args_list))
        self.assertTrue(set(os.environ).isdisjoint((*ci.NAMES, ci.SECOND_SESSION)))

        run.reset_mock()
        run.side_effect = subprocess.CalledProcessError(1, "gh")
        with self.assertRaises(subprocess.CalledProcessError):
            ci.publish(API_ID, API_HASH, bundle, second=True)
        self.assertEqual(run.call_count, 1)

    @mock.patch.object(ci, "run_container")
    def test_invalid_or_duplicate_key_never_starts_docker(self, run):
        for missing in (*ci.NAMES, ci.SECOND_SESSION):
            self.credentials()
            os.environ.pop(missing)
            with self.assertRaises(SystemExit):
                ci.verify_pair()
        for second in (SESSION, SESSION + b"12345678", SECOND[:10] + SESSION[10:]):
            self.credentials(second=second)
            with self.assertRaisesRegex(SystemExit, "share an authorization key"):
                ci.verify_pair()
        for value in (ci.seal(SECOND, "aa" * 16),
                      ci.seal(SECOND[:4] + struct.pack("<i", 322) + SECOND[8:], API_HASH)):
            self.credentials()
            os.environ[ci.SECOND_SESSION] = value
            with self.assertRaises(InvalidTag):
                ci.verify_pair()
        run.assert_not_called()

    @mock.patch.object(ci, "run_container")
    def test_both_role_ids_must_be_positive_raw_numbers(self, run):
        for a, b in (("1", ""), ("", "2"), ("01", "2"), ("0", "2"), ("1", "-100123"),
                     ("one", "2"), ("1", "2\n"), (str(2**63), "2")):
            self.credentials()
            os.environ.update(LUAGRAM_TEST_GROUP_ID=a, LUAGRAM_TEST_CHANNEL_ID=b)
            with self.assertRaisesRegex(SystemExit, "positive raw IDs"):
                ci.verify_pair()
        run.assert_not_called()

    def test_both_sessions_pass_only_on_binary_stdin(self):
        for first, second in ((SESSION, SECOND + b"12345678"), (SESSION + b"87654321", SECOND)):
            for roles in (False, True):
                self.credentials(first, second)
                os.environ.update(LUAGRAM_TEST_GROUP_ID="12345" if roles else "",
                                  LUAGRAM_TEST_CHANNEL_ID="67890" if roles else "")
                result = subprocess.CompletedProcess([], 0, PAIR + (ROLES if roles else b""), b"")
                with mock.patch.object(ci.subprocess, "run", return_value=result) as run, redirect_stdout(io.StringIO()):
                    ci.verify_pair()
                self.assertTrue(set(os.environ).isdisjoint((*ci.NAMES, ci.SECOND_SESSION)))
                run.assert_called_once()
                args = run.call_args.args[0]
                self.assertEqual(args[-2:], ["luagram-live:ci", "pair"])
                forwarded = [args[i+1] for i, arg in enumerate(args) if arg == "--env"]
                self.assertEqual(forwarded, list(ci.ROLE_IDS) if roles else [])
                self.assertNotIn("12345", args)
                self.assertNotIn("67890", args)
                self.assertEqual(run.call_args.kwargs["input"], struct.pack("<H", len(first)) + first + second)
                self.assertTrue(run.call_args.kwargs["capture_output"])

    def test_sender_only_verification_requires_distinct_data_centers(self):
        alternate = PAIR.replace(b"PASS  Pair file delivery and byte-for-byte download", ci.CROSS_DC)
        result = subprocess.CompletedProcess([], 0, alternate, b"")
        with mock.patch.object(ci, "run_container", return_value=result), redirect_stdout(io.StringIO()) as log:
            self.credentials()
            ci.verify_pair()
            self.assertIn("sender-side byte verification", log.getvalue())
            self.credentials(second=SESSION[:10] + SECOND[10:])
            with self.assertRaises(SystemExit):
                ci.verify_pair()

    def test_pair_requires_exact_confirmation_and_sanitizes_errors(self):
        for roles, reported in ((False, PAIR + ROLES), (True, PAIR), (False, SUCCESS + SAVED),
                                (False, PAIR + b"::error::private_data"), (False, PAIR.splitlines()[0])):
            with redirect_stdout(io.StringIO()) as log, self.assertRaises(SystemExit) as failure:
                ci.check_result("pair", subprocess.CompletedProcess([], 0, reported, b""), roles=roles)
            self.assertNotIn("private_data", log.getvalue() + str(failure.exception))
        error = b"FAIL  Pair peers\npair_peer_unavailable\n::error::private_data"
        with redirect_stdout(io.StringIO()) as log, self.assertRaises(SystemExit) as failure:
            ci.check_result("pair", subprocess.CompletedProcess([], 1, b"", error))
        self.assertIn("FAIL  Pair peers", log.getvalue())
        self.assertIn("pair_peer_unavailable", str(failure.exception))
        self.assertNotIn("private_data", log.getvalue() + str(failure.exception))


if __name__ == "__main__":
    main()
