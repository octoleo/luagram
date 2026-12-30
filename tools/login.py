"""Create one dedicated Linux test session. Never read an existing Telegram login."""

import asyncio
import getpass
import logging
import os
import re
import struct
import subprocess
import sys
from pathlib import Path

from telethon import TelegramClient
from telethon.errors import SessionPasswordNeededError
from telethon.sessions import MemorySession


def credentials():
    app_id = os.environ.pop("TELEGRAM_API_ID", "") or getpass.getpass("Telegram API ID: ")
    app_hash = os.environ.pop("TELEGRAM_API_HASH", "") or getpass.getpass("Telegram API hash: ")
    if not app_id.isdecimal() or not 0 < int(app_id) <= 0x7FFFFFFF:
        raise ValueError("invalid API ID")
    if not re.fullmatch(r"[a-fA-F0-9]{32}", app_hash):
        raise ValueError("invalid API hash")
    return int(app_id), app_hash


async def provision(app_id, app_hash):
    # A fresh in-memory authorization avoids reusing a desktop session on a
    # second connection. The helper exits before the Lua client connects.
    phone = getpass.getpass("Test account phone with country code: ").strip()
    if not re.fullmatch(r"\+[1-9][0-9]{4,14}", phone):
        raise ValueError("invalid phone number")
    session = MemorySession()
    # Telethon supplies its own version for this provisioning connection.
    client = TelegramClient(session, app_id, app_hash, device_model="LuaGram Linux test",
                            receive_updates=False, request_retries=1, flood_sleep_threshold=0)
    try:
        await client.connect()
        challenge = await client.send_code_request(phone)
        code = (await asyncio.to_thread(getpass.getpass, "Telegram login code: ")).strip()
        if not code:
            raise ValueError("empty login code")
        try:
            login = await client.sign_in(
                phone=phone, phone_code_hash=challenge.phone_code_hash,
                code=code,
            )
        except SessionPasswordNeededError:
            password = await asyncio.to_thread(getpass.getpass, "Telegram two-step password: ")
            if not password:
                raise ValueError("empty password")
            login = await client.sign_in(password=password)
        if not login or not login.id or not 1 <= session.dc_id <= 5:
            raise RuntimeError("authorization incomplete")
        key = session.auth_key.key
        if len(key) != 256:
            raise RuntimeError("incomplete key")
        return struct.pack("<4siBB", b"LG01", app_id, session.dc_id, 0) + key
    finally:
        await client.disconnect()


def main(path):
    if not sys.stdin.isatty():
        raise RuntimeError("interactive terminal required")
    if path.exists() or path.is_symlink():
        raise FileExistsError("session already exists")
    logging.disable(logging.CRITICAL)
    api_id, api_hash = credentials()
    session = asyncio.run(provision(api_id, api_hash))
    # Never create an unencrypted session file. GnuPG prompts via pinentry.
    binary = subprocess.run(
        ["gpg", "--no-options", "--symmetric", "--cipher-algo", "AES256", "--output", "-"],
        input=session, stdout=subprocess.PIPE, check=True,
    ).stdout
    if not binary:
        raise RuntimeError("session encryption failed")
    with path.open("xb") as output:
        output.write(binary)
    print("Dedicated session encrypted. Run tools/live check to verify the Lua transport.")


if __name__ == "__main__":
    os.umask(0o077)
    try:
        main(Path(sys.argv[1]))
    except (Exception, KeyboardInterrupt) as exc:
        # Exceptions from login APIs may contain personally identifying data.
        sys.exit(f"Login stopped ({type(exc).__name__}). Check credentials. Revoke any unused LuaGram login in Telegram Settings > Devices.")
