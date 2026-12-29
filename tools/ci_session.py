"""Provision and consume a dedicated CI login without passing secrets in argv."""

import base64
import binascii
import getpass
import os
import struct
import subprocess
import sys
from pathlib import Path

from cryptography.exceptions import InvalidTag
from cryptography.hazmat.primitives import hashes
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from cryptography.hazmat.primitives.kdf.hkdf import HKDF

REPOSITORY = "octoleo/luagram"
IMAGE = "luagram-live:ci"
NAMES = ("TELEGRAM_API_ID", "TELEGRAM_API_HASH", "LUAGRAM_SESSION_B64")
CONTEXT = b"octoleo/luagram/ci/v1"
HEADER = b"LGC1"

# A successful process exit alone cannot prove every live check ran. These
# fixed markers are the only container output that may enter the Actions log.
READ_CHECK = b"PASS  Direct session, identity, dialogs, Saved Messages and update difference"
SAVED_CHECKS = (
    b"PASS  Saved Messages send and readback",
    b"PASS  Saved Messages reply and parent",
    b"PASS  Saved Messages edit and readback",
    b"PASS  Saved Messages upload and byte-for-byte download",
    b"PASS  Saved Messages deletion and verified cleanup",
)
SAVED_STAGES = ("send", "reply", "edit", "upload", "download", "ownership",
                "delete", "verification", "history", "cleanup")
SAVED_NOTICES = (
    b"INFO  Saved Messages earlier test marker visible",
    b"INFO  Saved Messages rechecking a still-visible ID",
    b"INFO  Saved Messages empty placeholder with zero ID",
    b"INFO  Saved Messages lookup returned invalid ID",
)
ERROR_NAMES = (
    b"AUTH_KEY_DUPLICATED", b"AUTH_KEY_UNREGISTERED", b"SESSION_REVOKED", b"SESSION_EXPIRED",
    b"FLOOD_WAIT_", b"timeout", b"io_error", b"http_403", b"http_404", b"http_429",
    b"invalid_endpoint", b"invalid_mtproto_packet", b"invalid_tl_reply", b"rpc_result_timeout",
    b"REPLY_MESSAGE_ID_INVALID", b"MESSAGE_ID_INVALID", b"MESSAGE_NOT_MODIFIED",
    b"MESSAGE_EDIT_TIME_EXPIRED", b"MESSAGE_DELETE_FORBIDDEN", b"FILE_REFERENCE_EXPIRED",
    b"FILE_MIGRATE_", b"FILE_PART_INVALID", b"MD5_CHECKSUM_INVALID", b"invalid_chunk",
    b"file_unavailable", b"upload_refused", b"unsupported_file_redirect", b"sink_stopped",
)


def session_id(raw):
    """Check the LG01 interchange header before allowing a network call."""
    if len(raw) not in (266, 274) or not raw.startswith(b"LG01"):
        raise ValueError("invalid session")
    api_id, dc, test = struct.unpack_from("<iBB", raw, 4)
    if not 0 < api_id or not 1 <= dc <= 5 or test != 0:
        raise ValueError("expected a production test account")
    return str(api_id)


def cipher(api_id, api_hash, salt):
    # Bind the portable value to this application's credentials. Telegram
    # itself uses the authorization key after login, never the hash on resume.
    if len(api_hash) != 32 or len(bytes.fromhex(api_hash)) != 16:
        raise ValueError("invalid app hash")
    if not api_id.isascii() or not api_id.isdecimal() or not 0 < int(api_id) <= 0x7fffffff:
        raise ValueError("invalid app ID")
    key = HKDF(algorithm=hashes.SHA256(), length=32, salt=salt,
               info=CONTEXT + b"/" + api_id.encode("ascii")).derive(bytes.fromhex(api_hash))
    return AESGCM(key)


def seal(raw, api_hash):
    salt, nonce = os.urandom(16), os.urandom(12)
    box = cipher(session_id(raw), api_hash, salt)
    return base64.b64encode(HEADER + salt + nonce + box.encrypt(nonce, raw, HEADER)).decode("ascii")


def restore(api_id, api_hash, portable):
    if not portable or len(portable) > 512:
        raise ValueError("invalid session length")
    data = base64.b64decode(portable, validate=True)
    if len(data) not in (314, 322) or data[:4] != HEADER:
        raise ValueError("invalid bundle")
    box = cipher(api_id, api_hash, data[4:20])
    raw = box.decrypt(data[20:32], data[32:], HEADER)
    if session_id(raw) != api_id:
        raise ValueError("mismatched application")
    return raw


def publish(api_id, api_hash, portable):
    # gh encrypts each secret locally. Keep both values and diagnostics out
    # of shell history, process arguments, stdout and GitHub annotations.
    for name, value in zip(NAMES, (api_id, api_hash, portable)):
        subprocess.run(["gh", "secret", "set", name, "--repo", REPOSITORY],
                       input=value.encode("ascii"), capture_output=True, check=True)
    # Set the opt-in last. Missing or inconsistent secrets must fail an
    # enabled check, never silently turn it into a successful offline test.
    subprocess.run(["gh", "variable", "set", "LUAGRAM_LIVE", "--repo", REPOSITORY,
                    "--body", "true"], check=True, capture_output=True)


def prepare(mode, path):
    raw = sys.stdin.buffer.read(275)
    api_id = session_id(raw)
    if os.environ.pop(NAMES[0], api_id) != api_id:
        raise ValueError("mismatched application")
    os.environ.pop(NAMES[2], None)
    api_hash = os.environ.pop(NAMES[1], "")
    if not api_hash:
        # stdin is the session pipe. Refuse the getpass fallback without a TTY.
        with open("/dev/tty", "w") as terminal:
            api_hash = getpass.getpass("Telegram API hash for this session: ", stream=terminal)
    portable = seal(raw, api_hash)
    if restore(api_id, api_hash, portable) != raw:
        raise ValueError("session round trip failed")
    if mode == "export":
        with os.fdopen(os.open(path, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600), "w", encoding="ascii") as file:
            file.write(portable)
        print("Portable value saved beside the session as .ci.b64. Keep it private.")
        return
    publish(api_id, api_hash, portable)
    print("Configured the three Actions secrets and LUAGRAM_LIVE=true for " + REPOSITORY + ".")
    print("Reserve this login for CI. Do not run local checks with this key.")


def run_container(mode, raw):
    isolation = ["--network=none"] if mode == "selftest" else []
    return subprocess.run([
        "docker", "run", "--rm", "--interactive", "--read-only", "--cap-drop=ALL",
        "--security-opt=no-new-privileges", "--pids-limit=64", "--memory=128m",
        "--ulimit", "core=0", "--log-driver=none", *isolation, IMAGE, mode,
    ], input=raw, capture_output=True, timeout=240)


def selftest():
    """Run the full handoff with a throwaway key and Docker networking disabled."""
    fixture = struct.pack("<4siBB", b"LG01", 1, 2, 0) + os.urandom(256)
    digest = os.urandom(16).hex()
    restored = restore("1", digest, seal(fixture, digest))
    result = run_container("selftest", restored)
    if result.returncode or result.stdout.strip() != b"PASS  Offline Docker session restore and encrypted requests":
        sys.exit("Offline Docker session check failed.")
    print("PASS  Offline Docker session restore and encrypted requests")


def check_result(mode, result):
    """Report confirmed progress, never echoing raw output or server data."""
    expected = (READ_CHECK,) + (SAVED_CHECKS if mode == "lifecycle" else ())
    reported = tuple(result.stdout.splitlines())
    if mode == "lifecycle":
        for notice in SAVED_NOTICES:
            if notice in reported:
                print(notice.decode("ascii"))
        reported = tuple(line for line in reported if line not in SAVED_NOTICES)
    for marker, actual in zip(expected, reported):
        if actual != marker:
            break
        if marker == READ_CHECK:
            print("PASS  Restored session, account identity, dialogs, history and synchronization")
        else:
            print(marker.decode("ascii"))

    if result.returncode or result.stderr:
        errors = result.stderr.splitlines()
        for stage in SAVED_STAGES:
            marker = "FAIL  Saved Messages " + stage
            if marker.encode("ascii") in errors:
                print(marker, flush=True)
        for reason in ERROR_NAMES:
            if reason in result.stderr:
                sys.exit("Live Telegram check failed (" + reason.decode("ascii") + "). See docs/live.md.")
        sys.exit("Live Telegram check failed. See docs/live.md.")
    if reported != expected:
        sys.exit("Live check did not confirm every expected operation in order.")


def verify(*, saved_messages=False):
    # Remove credentials from the process environment before starting Docker.
    values = [os.environ.pop(name, "") for name in NAMES]
    if not all(values):
        sys.exit("Live testing enabled but a required Telegram secret is missing.")
    raw = restore(*values)
    for mode in ("check", "lifecycle" if saved_messages else "portable"):
        print("Starting a new Telegram client (" + mode + ")", flush=True)
        check_result(mode, run_container(mode, raw))


if __name__ == "__main__":
    os.umask(0o077)
    try:
        if sys.argv[1:] == ["verify"]:
            verify()
        elif sys.argv[1:] == ["verify", "--saved-messages"]:
            verify(saved_messages=True)
        elif sys.argv[1:] == ["selftest"]:
            selftest()
        elif len(sys.argv) == 3 and sys.argv[1] in ("export", "github"):
            prepare(sys.argv[1], Path(sys.argv[2]))
        else:
            sys.exit("Use tools/live github or tools/live export.")
    except (InvalidTag, ValueError, binascii.Error):
        sys.exit("Invalid session or application credentials. Check all three matching values.")
    except subprocess.CalledProcessError:
        sys.exit("Secret setup incomplete. Verify gh login and permission to set Actions secrets and variables.")
    except (OSError, subprocess.TimeoutExpired):
        sys.exit("Session operation failed. Check file permissions, existing export, gh or Docker.")
