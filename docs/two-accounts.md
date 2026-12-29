# Test delivery between two Telegram accounts

Start with a passing [single-account workflow](live.md). The extra step uses
two real **production** users and sends messages in their existing private
chat. You only need a second phone number and login. Both sessions use the
**same Telegram API ID and hash**.

## Prepare the accounts

1. Use two dedicated test accounts you control. Keep personal data, unrelated
   contacts and administrative access to real communities off both. Anyone
   who can change trusted workflow code can potentially access both accounts.
2. In regular Telegram clients, send a harmless private message **each way**.
   Leave those messages in place. Read the chat on both sides, clear any
   manual unread marks and keep the chat near the top of both dialog lists.
   A recent conversation is enough. Public usernames are optional.
3. Leave this chat closed in **every other Telegram client on both accounts**
   throughout CI. The new message must remain unread until the test marks it
   read. Avoid sending other messages during the run. Make sure both accounts
   can send free messages, documents and reactions to each other.

The original login stays reserved for Actions. Do not reopen its `ci.gpg`
file locally. The second account needs its own fresh authorization.

## Add the second login

From the repository root on Ubuntu with the [prerequisites](live.md#one-time-setup-on-ubuntu)
installed, check out the trusted PR branch. After merge, use `main` instead.

```bash
git fetch origin &&
git switch feat/two-account-live &&
git pull --ff-only origin feat/two-account-live &&
gh auth status --hostname github.com &&
tools/setup-live
```

Run the following in an interactive terminal. The subshell keeps the second
session path separate from your usual shell settings.

```bash
(
  export GPG_TTY="$(tty)"
  export LUAGRAM_SESSION="$HOME/.local/state/luagram/ci-second.gpg"
  tools/live login &&
  tools/live check &&
  tools/live github-second
)
```

Enter the original application credentials and the **second account's**
phone number with country code, login code and two-step password if prompted.
Choose a GnuPG passphrase to protect the new local file. The final command
may ask for the application hash again. If you already created and verified
this second login locally, run only `tools/live github-second` with the same
explicit path. The login helper refuses to overwrite a file.

`github-second` writes just the encrypted `LUAGRAM_SECOND_SESSION_B64`
repository secret, then sets the Actions variable `LUAGRAM_TWO_ACCOUNT=true`.
It preserves all three primary secrets and the existing `LUAGRAM_LIVE` setting.
Keep both local files private and reserve both authorizations for CI from
now on. Concurrent local use can invalidate a key.

## Run the PR check

Uploading a secret does not start a workflow. Once the current PR run has
finished, rerun **all jobs** for the checked-out commit. For automatic PR
runs the existing `LUAGRAM_LIVE` variable must be `true`.

```bash
(
  set -e
  repo=octoleo/luagram
  run_id=$(gh run list --repo "$repo" --workflow telegram.yml \
    --event pull_request --branch feat/two-account-live --commit "$(git rev-parse HEAD)" \
    --limit 1 --json databaseId --jq '.[0].databaseId // empty')
  test -n "$run_id" || { echo "No PR run found for this commit." >&2; exit 1; }
  gh run rerun "$run_id" --repo "$repo"
  gh run watch "$run_id" --repo "$repo" --exit-status
  gh run view "$run_id" --repo "$repo" --verbose
)
```

After merge, use the [manual workflow on main](live.md#verify-the-workflow).
In **Telegram in Docker → Restore Telegram and verify live messaging**, check
that **Test delivery and cleanup between two dedicated accounts** ran. A
green workflow with a skipped step only confirms the earlier checks.

## What a passing run proves

After the Saved Messages checks, a third container receives both restored
sessions over standard input. The runner rejects inconsistent credentials
or identical authorization keys before starting this container. LuaGram
checks the two user IDs, resolves each peer independently and requires a
nonempty, fully read private chat on each side before any pair writes.

```text
PASS  Pair distinct users and verified peers
PASS  Pair typing and cancellation
PASS  Pair delivery, synchronization and read receipt
PASS  Pair reply, edit and reaction
PASS  Pair file delivery and byte-for-byte download
PASS  Pair deletion verified by both users
```

The typing check verifies Telegram acknowledged the start and cancellation
requests. It cannot confirm what another device displayed. The second user
finds the original in history and the account update difference, marks it
read and replies. The first user checks the read receipt and reply, edits
the original and verifies the second user's reaction.

Normally the second user downloads a synthetic two-part document and checks
every byte. If the accounts use different data centers and the file lives
on the sender's data center, the recipient verifies delivery, document ID
and size. The sender downloads and verifies the bytes. In that case the
fifth line changes to
`PASS  Pair cross-DC file delivery and sender-side byte verification`.
This result leaves downloading across data centers untested.

Each sender deletes its own test messages for everyone. The runner checks
both histories using each account's local IDs. It attempts cleanup on
failure. An interruption may leave messages behind. Inspect both sides for
the exact `LuaGram pair ` marker and random token before retrying. Never
bulk-delete by prefix.

## Optional private group and channel checks

Leave both variables unset to run just the private chat test. For additional
read-only checks, use a dedicated private **supergroup** and a separate
private **broadcast channel**. Keep both in each account's recent dialogs.
The first account must own or administer both, and the second must be an
ordinary unrestricted member of both. Avoid public usernames and location
groups. LuaGram checks each account's own membership and role before private
chat writes. It never creates, joins, posts in or changes either space.

Use the first number after `/c/` in each [private Telegram message link](https://core.telegram.org/api/links#message-links).
Supply two distinct positive decimal IDs without the Bot API `-100` prefix.
These are repository variables visible to collaborators. Set both before
starting another run. An incomplete configuration fails the pair check.

```bash
printf "Private supergroup ID: "
read -r group_id
printf "Private broadcast channel ID: "
read -r channel_id
gh variable set LUAGRAM_TEST_GROUP_ID --repo octoleo/luagram --body "$group_id" &&
gh variable set LUAGRAM_TEST_CHANNEL_ID --repo octoleo/luagram --body "$channel_id"
```

When enabled, the run must end with
`PASS  Pair private group and channel roles`.

## Troubleshooting and shutdown

- `pair_same_user` means two authorizations belong to one Telegram user.
  Provision the second account with its own phone number.
- For `pair_peer_unavailable`, `pair_not_mutual` or `pair_unread`, repeat the
  private chat preparation and clear unread marks on both accounts.
- `FILE_MIGRATE_` means the verifying account cannot download the file
  from its current data center. If neither account can fetch the file,
  the check fails. Cross-data-center downloads and CDN redirects are
  unsupported.
- For `pair_role_mismatch`, check both raw IDs, chat types, visibility,
  recent dialogs and memberships. Remove both optional variables to stop
  testing roles.

To pause only the extra step, run the following and let active jobs finish.

```bash
gh variable set LUAGRAM_TWO_ACCOUNT --repo octoleo/luagram --body false
```

To retire the login, revoke the second account's **LuaGram Linux test**
authorization in **Telegram → Settings → Devices**, then delete its Actions
secret with `gh secret delete LUAGRAM_SECOND_SESSION_B64 --repo octoleo/luagram`.
Removing a local file or GitHub secret alone leaves the device authorized.
