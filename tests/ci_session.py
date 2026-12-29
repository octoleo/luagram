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


if __name__ == "__main__":
    main()
