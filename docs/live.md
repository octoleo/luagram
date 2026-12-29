# Sign in once and test LuaGram in GitHub Actions

Use a dedicated Telegram test account with no personal chats or unrelated
administrative privileges. Live runs connect to Telegram's **production
network** and create, edit and delete test messages in **Saved Messages**.
The optional [two-account checks](two-accounts.md) also use a private
conversation between dedicated test users.
Sign in on your own machine, outside GitHub. Telegram needs a network
connection for that first sign-in. You can export an existing login offline.

## One-time setup on Ubuntu

From a trusted checkout on Ubuntu 24.04 or newer, install the dependencies
and sign in to GitHub with permission to manage Actions secrets and variables
on `octoleo/luagram`. Skip `gh auth login` if already signed in.

```bash
sudo apt update
sudo apt install build-essential pkg-config lua5.4 liblua5.4-dev libssl-dev \
  libcurl4-openssl-dev zlib1g-dev python3-venv gnupg pinentry-curses \
  python3-cryptography gh
gh auth login
tools/setup-live
```

Use a normal user account in an interactive terminal. The setup script builds
the Linux adapters, runs the tests, installs Telethon 1.45.0 in `.venv` and
checks login with a simulated account. No local Docker installation is required.

Get your numeric API ID and 32-character API hash from
[Telegram API development tools](https://my.telegram.org/apps).
If you already have a dedicated LuaGram test login that you can reserve for
CI, set `LUAGRAM_SESSION` to its absolute path and run only `tools/live github`.
For a new CI login run the following in the same shell.

```bash
export LUAGRAM_SESSION="$HOME/.local/state/luagram/ci.gpg"
tools/live login &&
tools/live check &&
tools/live github
unset LUAGRAM_SESSION TELEGRAM_API_ID TELEGRAM_API_HASH
```

1. Enter your API ID, hash, phone number with country code, Telegram login
   code and any two-step password at the local prompts. A secret manager can
   supply `TELEGRAM_API_ID` and `TELEGRAM_API_HASH`. Choose a GnuPG passphrase
   in pinentry. Keep all credentials out of chats, issues, logs and PRs.
2. Login uses a fresh in-memory Telethon session, disconnects and saves only
   an encrypted LuaGram session. The check starts the direct Lua client with
   that login and verifies read access. Stop here if it fails.
3. The GitHub command unlocks the local file and prompts for the same API
   hash again unless supplied by your secret manager. The ID comes from the
   session. It sends three repository Actions secrets to the GitHub CLI via
   stdin and sets the repository variable `LUAGRAM_LIVE=true` last. Running
   this command replaces existing values with those names.

Reserve this authorization for Actions from now on. Use a separate login for
local development and a separate one for each reader, even for the same
account. [Telegram may invalidate a key](https://core.telegram.org/api/errors#406-not-acceptable)
if multiple connections use it concurrently from different IP addresses.

## What GitHub receives

- `TELEGRAM_API_ID` is the application ID used in the session.
- `TELEGRAM_API_HASH` is the matching application hash.
- `LUAGRAM_SESSION_B64` is one line of Base64 containing an encrypted
  LuaGram login. The helper uses HKDF-SHA256 with a random salt, the API
  hash and the ID to derive an AES-GCM key. A mismatched set fails before
  Docker connects. Telegram authorizes resumed requests with the saved key.
  Reopening a bundle checks local consistency, not the hash with Telegram.

The phone number, login code, two-step password, GnuPG passphrase and local
GPG file stay off GitHub. **The three secrets together give account access.**
Only enable this in a repository where you trust everyone with write access.
They can change workflows or code that handles credentials. Never put a CI
login in a distributed application, firmware, Docker image or build artifact.

### Manual alternative

Run `tools/live export` with the same `LUAGRAM_SESSION` to create a private
`.ci.b64` file beside the encrypted session. The command works offline and
refuses to overwrite an earlier export. Under **Settings → Secrets and
variables → Actions**, add the three repository secrets above, using the
contents of the export for `LUAGRAM_SESSION_B64`. Add `LUAGRAM_LIVE` with
value `true` on the **Variables** tab. Remove the export after transfer.
Keep the original encrypted login private.

## Verify the workflow

Open **Actions → Telegram in Docker**. For the first test before merging,
open the current trusted PR run and choose **Re-run all jobs**, or push
another change to that PR. After the workflow reaches the default branch,
you can also start a run manually.

```bash
gh workflow run telegram.yml --ref main --repo octoleo/luagram
```

- Every PR against `main` and every push to `main` tests the Docker image
  with a synthetic encrypted login. The test container has networking disabled.
- With `LUAGRAM_LIVE=true`, pushes to `main` and trusted same-repository
  human PRs targeting `main` also run the live job. Forks and bot PRs stay
  offline. A manual run on `main` requests the live check explicitly.
- Look for **Restore Telegram and verify live messaging**. A skipped job means
  the account was never checked. An enabled job fails on missing or inconsistent
  secrets. Live jobs queue to avoid concurrent use of the same authorization.

The runner builds an image without credentials. It decrypts the login in
memory and passes it through stdin to two consecutive non-root containers
with read-only filesystems. The first uses OpenSSL for AES-IGE and only reads
from Telegram. The second uses LuaGram's portable Lua AES implementation.
Both verify the current user, update state, dialogs, Saved Messages history
and an account difference. Look for two session restoration PASS lines.
Telegram may display the account as online. Logs omit message contents,
account IDs and raw server responses.

With `LUAGRAM_TWO_ACCOUNT=true`, a third container runs the
[two-account checks](two-accounts.md) after Saved Messages. The step stays
skipped until you opt in and requires its own successful result.

This verifies session reuse after process restarts. A reader's secure storage,
initial authorization, Wi-Fi wake and power budget still need device tests.

### Saved Messages checks

The second container then runs five checks. A successful run prints all five
additional lines in order.

```text
PASS  Saved Messages send and readback
PASS  Saved Messages reply and parent
PASS  Saved Messages edit and readback
PASS  Saved Messages upload and byte-for-byte download
PASS  Saved Messages deletion and verified cleanup
```

Each run uses a unique random marker starting with `LuaGram CI `. It sends
a text, checks that the reply points to it, then edits the original and
reads it back. It uploads a synthetic binary document with a caption and
compares every downloaded byte. The 32 KiB first part and 257-byte final
part exercise both full and partial transfers. The test deletes only its
three messages using `self` scope and verifies their removal by ID. Before
each edit or deletion, it checks the peer and the exact text or caption.
If a deleted message still appears, the runner repeats the lookup once.
An ambiguous empty placeholder or invalid-ID response needs confirmation
from the exact ID range in Saved Messages history. The runner never repeats
the delete or removes leftovers from an earlier run.

If a check fails, the runner attempts cleanup without blindly resending
writes. An interruption or a Telegram error can leave test messages behind.
Inspect Saved Messages before retrying. The test messages from one run
share the same random marker. Never bulk-delete by prefix.

## Local tests

For local work, open another terminal and leave `LUAGRAM_SESSION` unset to
use `${XDG_STATE_HOME:-$HOME/.local/state}/luagram/test.gpg`, or set it to
another absolute path. Use `tools/live login` once per new login. Repeat
`tools/live check` to verify a restart. Each check verifies the file's owner
and permissions, waits for authenticated decryption and feeds Lua via stdin.

To reproduce the second container's reads, writes and cleanup with your
separate local session, run `tools/live lifecycle`. For a read-only check,
use `tools/live check`.

To leave test messages available for manual inspection, use either command
below.

```bash
tools/live saved
tools/live media
```

The first sends a text and reply and verifies the reply ID. The second
uploads a small text file, sends it with a caption, downloads it and compares
the bytes. Both target only Saved Messages. Check Saved Messages before
repeating a failed write. The media test reports `FILE_MIGRATE_N` if Telegram
locates the file on a different DC.

## Troubleshooting

### HTTP 403 after a successful login

Keep the encrypted session. The GnuPG messages about AES256 and a passphrase
are normal. An HTTP status means LuaGram got past decryption and attempted
an HTTPS request. A failed logout does not confirm revocation.

For an older checkout using the `/api` route, update the branch and rebuild
the Linux adapter, which also checks the URL. From the checkout, with the
same `LUAGRAM_SESSION` as at login and before transferring it to CI, run

```bash
git pull --ff-only &&
make check &&
tools/live check &&
tools/live check
```

If HTTPS still fails, run the `tools/live network` command printed by the
client. It accepts a DC number from 1 to 5 and defaults to DC 2. It only
checks a public MTProto request and the response's matching random nonce.
It never reads the GPG file, creates a session or requests a code. A passing
network check establishes endpoint reachability only. Only a successful
`tools/live check` verifies the account. Do not repeat login or logout to
diagnose a network issue.

### Other errors

Share only the failing command name, OS, Lua version, Git commit and sanitized
error name. A successful local check prints
`PASS  Direct session, identity, dialogs, Saved Messages and update difference`.

- If provisioning fails, check `gh auth status` and repository permissions.
  Correct any mismatch by setting the three values together again.
- For `FLOOD_WAIT_N`, wait the full indicated interval before retrying.
- For `AUTH_KEY_DUPLICATED`, `AUTH_KEY_UNREGISTERED`, `SESSION_EXPIRED`
  or `SESSION_REVOKED`, stop automatic checks, inspect Telegram's device list
  and provision a new dedicated session if necessary.
- For `io_error` or `timeout` check the clock, CA certificates and connectivity
  to Telegram's data centers. Never disable certificate verification.
- Over SSH, use an interactive terminal with GnuPG pinentry. If login or
  encryption fails after Telegram approves the device, revoke the unused
  login in **Settings → Devices**.

## Stop, rotate or revoke

Pause automatic runs, avoid manual dispatch and wait for live jobs to finish.

```bash
gh variable set LUAGRAM_LIVE --body false --repo octoleo/luagram
```

Revoke the corresponding **LuaGram Linux test** authorization in Telegram
under **Settings → Devices**, or point `LUAGRAM_SESSION` at its local GPG
file and run `tools/live logout`. Deleting the file alone leaves the device
registered. After confirming revocation, remove the obsolete local file.
For rotation, repeat the one-time login and upload. To retire the integration,
remove its three Actions secrets after confirming no other workflows use them.
If you enabled two-account testing, also [revoke the second login](two-accounts.md#troubleshooting-and-shutdown).

See [Telegram authorization](https://core.telegram.org/api/auth),
[Telethon sessions](https://docs.telethon.dev/en/stable/concepts/sessions.html),
[GitHub Actions secrets](https://docs.github.com/en/actions/security-for-github-actions/security-guides/using-secrets-in-github-actions)
and the separate [native TDLib login](tdlib.md).
