# Test a real Telegram account on Ubuntu

Use a dedicated test account you control. This connects to Telegram's
**production network**. The local test uses a fresh Telegram session. It does
not read an existing desktop login, use a bot or start a server.

## Prepare the checkout

From the repository root on Ubuntu 24.04 or newer, run

```bash
sudo apt update
sudo apt install build-essential pkg-config lua5.4 liblua5.4-dev libssl-dev \
  libcurl4-openssl-dev zlib1g-dev python3-venv gnupg pinentry-curses
tools/setup-live
```

The script builds the Linux adapters, runs the local checks, installs
Telethon 1.45.0 into `.venv` and tests the helper against a simulated login.
Use a normal user account in an interactive terminal. Only installing the
Ubuntu packages needs elevated privileges.

## Supply credentials privately

Create your own application in [Telegram API development tools](https://my.telegram.org/apps).
Use a numeric API ID and the corresponding 32-character API hash. By default
`tools/live login` prompts for both with echo disabled. An existing local
secret manager can supply `TELEGRAM_API_ID` and `TELEGRAM_API_HASH` instead.
There is no need to enter credentials into a file or shell history.

- `TELEGRAM_API_ID` and `TELEGRAM_API_HASH` are used only for initial login.
- `LUAGRAM_SESSION` optionally selects an absolute path for the encrypted
  file. The default is `${XDG_STATE_HOME:-$HOME/.local/state}/luagram/test.gpg`.
  Use the same path for subsequent commands.
- Enter the phone number with its country code, Telegram login code and any
  two-step password only at the local prompts. Enter the GnuPG passphrase
  in pinentry. Never send these values, the API hash, a QR token or a
  session file in a message, issue, build log or PR.

```bash
tools/live login
tools/live check
tools/live check
```

The first command asks Telethon to sign in using a blank memory session.
It retrieves that dedicated data-center key, disconnects, encrypts the
LuaGram session with GnuPG and exits. No Telethon database is created.
If you exported credentials yourself, unset them after login with
`unset TELEGRAM_API_ID TELEGRAM_API_HASH`.

Each check verifies the encrypted file's ownership and permissions, completes
authenticated decryption and passes the session to a new Lua process through
stdin. LuaGram connects directly over HTTPS. It fetches update state, a small
dialogs page, Saved Messages history and an account difference. It prints a
pass result without message text, contacts or account IDs. The second run
checks that the same authorization survives a process restart. It does not
mark messages read or publish anything. A connected session may be visible
to Telegram as online.

## Optional write checks

Run each command only if you want to create the described test messages
in **your own Saved Messages**.

```bash
tools/live saved
tools/live media
```

`saved` sends a uniquely tagged text and a reply, then checks the reply ID.
`media` uploads a small text file, sends it with a caption, downloads it and
compares the bytes. The test messages remain for inspection. These commands
cannot take a recipient. Check Saved Messages before repeating a failed
write, especially after a timeout. The media test reports `FILE_MIGRATE_N`
if Telegram locates the file on a different DC.

## What to report

Share the failing command name, OS, Lua version, Git commit and sanitized
error name only. A typical successful run includes
`PASS  Direct session, dialogs, Saved Messages history and update difference`.
Do not paste terminal transcripts that contain account information.

- `FLOOD_WAIT_N` means wait the full N seconds before retrying.
- `AUTH_KEY_UNREGISTERED` or `SESSION_REVOKED` calls for checking the device
  list and creating a fresh login if needed.
- For `io_error` or `timeout` check the clock, CA certificates and connectivity
  to Telegram's data centers. Never disable certificate verification.
- On an SSH terminal, confirm that GnuPG pinentry is available and that the
  terminal has a TTY. If login or encryption fails after Telegram approved
  it, revoke the unused session in Telegram under **Settings → Devices**.

## Revoke access

```bash
tools/live logout
```

After confirmation remove only the corresponding local encrypted test file.
If the command fails, revoke **LuaGram Linux test** from another authorized
Telegram client. Deleting a file alone leaves the Telegram device registered.
Do not run the same key concurrently on different machines. The Linux helper
is for testing and is separate from the [native TDLib login](tdlib.md).

Sources include the [Telegram application guide](https://core.telegram.org/api/obtaining_api_id),
[authorization flow](https://core.telegram.org/api/auth) and
[Telethon session documentation](https://docs.telethon.dev/en/stable/concepts/sessions.html).
