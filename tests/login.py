"""Offline checks for the optional Telethon provisioning tool, using synthetic data."""

import asyncio
import importlib.util
import os
import subprocess
import tempfile
from pathlib import Path
from types import SimpleNamespace
from unittest import TestCase, main, mock

from telethon.crypto import AuthKey
from telethon.errors import SessionPasswordNeededError

spec = importlib.util.spec_from_file_location("login", Path(__file__).resolve().parents[1] / "tools/login.py")
login = importlib.util.module_from_spec(spec)
spec.loader.exec_module(login)


class ProvisioningTest(TestCase):
    def test_empty_and_invalid_inputs(self):
        for app_id, app_hash in (("-1", "a" * 32), ("1", "not-a-hash")):
            with mock.patch.dict(os.environ, TELEGRAM_API_ID=app_id, TELEGRAM_API_HASH=app_hash):
                with self.assertRaises(ValueError):
                    login.credentials()

    def test_dedicated_session(self):
        for needs_password in (True, False):
            client = mock.AsyncMock()
            client.send_code_request.return_value = SimpleNamespace(phone_code_hash="challenge")
            authorized = SimpleNamespace(id=42)
            client.sign_in.side_effect = (
                [SessionPasswordNeededError(request=None), authorized] if needs_password else [authorized]
            )

            def create(session, *args, **kwargs):
                session.set_dc(2, "127.0.0.1", 443)
                session.auth_key = AuthKey(b"x" * 256)
                return client

            with mock.patch.object(login, "TelegramClient", create), mock.patch.object(
                login.getpass, "getpass", side_effect=["+12025550123", "00123", "demo"]
            ):
                data = asyncio.run(login.provision(123, "b" * 32))
            self.assertEqual(data, b"LG01\x7b\0\0\0\x02\0" + b"x" * 256)
            self.assertEqual(client.sign_in.await_args_list[0].kwargs["code"], "00123")
            self.assertEqual(client.sign_in.await_count, 2 if needs_password else 1)
            client.disconnect.assert_awaited_once()

    def test_failed_encryption_creates_no_session_file(self):
        with tempfile.TemporaryDirectory() as directory, mock.patch.object(
            login.sys.stdin, "isatty", return_value=True
        ), mock.patch.object(login, "credentials", return_value=(42, "a" * 32)), mock.patch.object(
            login, "provision", mock.AsyncMock(return_value=b"fake")
        ), mock.patch.object(login.subprocess, "run", side_effect=subprocess.CalledProcessError(1, "gpg")):
            path = Path(directory) / "test.gpg"
            with self.assertRaises(subprocess.CalledProcessError):
                login.main(path)
            self.assertFalse(path.exists())
            path.write_bytes(b"existing")
            with self.assertRaises(FileExistsError):
                login.main(path)
            self.assertEqual(path.read_bytes(), b"existing")


if __name__ == "__main__":
    main()
