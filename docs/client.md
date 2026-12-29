# Portable client API

A LuaGram client owns one Telegram data-center connection at a time.
Create one client per active session. The application owns persistence,
the event loop and all user interaction.

## Start a session

```lua
local LuaGram = require("luagram")
local sessions = require("luagram.session")

local function connect(adapter, decrypted_session, enqueue)
    local session, reason = sessions.decode(decrypted_session)
    if not session then return nil, reason end
    return LuaGram.new(adapter, session, {
        device = "LuaGram desktop",
        lang = "en",
        on_update = enqueue,
    })
end

return connect
```

The adapter implements [these functions](transport.md). A session table
holds `api_id` as a positive integer, `dc` from 1 through 5, `auth_key` as
256 raw bytes, optional `salt` as 8 bytes and optional `test` as a boolean.
Keep separate keys for separate data centers, devices and networks.
`session.encode(table)` and `session.decode(bytes)` serialize the binary
interchange format. Treat both forms as full account credentials. Always
authenticate and encrypt stored bytes. `adapter.salt(raw)` may persist a
new salt alongside the matching key.

Optional settings include `device`, `system`, `version`, `lang`, `on_update`
and a transport override for tests. The first request automatically adds
the Telegram API layer and connection metadata. Give applications their
own API ID, recognizable device name and accurate version.

## Call conventions

A completion function takes `result, error, code`. Check `result == nil`
for failure, since `false` is a valid Telegram response. RPC failures
carry the server error name and code. Network errors have a local name
such as `timeout`. Invalid caller inputs can raise a Lua error immediately.
Callbacks may complete before the method returns. Issue the next request
after completion. Concurrent calls return `transport_busy`.

```lua
local function first_messages(client, peer, done)
    client:history(peer, { limit = 10 }, function(page, err, code)
        if not page then return done(nil, err, code) end
        done(page.items, nil, nil, page.before)
    end)
end

return first_messages
```

## Chats and messages

- `client:dialogs({ limit = 15, folder = 0 }, done)` returns `items` and
  `next_page`. Set `folder = 1` for archived chats. Pass the previous
  `next_page` as `cursor`. Stop at a nil cursor. Each item contains `peer`,
  `unread`, `read_id`, `top_id`, `date` and optional `pts` and `pinned`.
- `client:history(peer, options, done)` returns newest first. Set `before`
  to the previous page's `before`, or use `after` for a minimum message ID.
  Supply `thread` to fetch replies, `search` for text search or both for
  a search within a topic. The default page size is 15, capped at 100.
  Shrink pages on limited hosts. Stop if the cursor no longer advances.
- `client:unread(done)` returns the account unread count without reading
  any conversation. `client:read(peer, last_seen, done)` marks a visible
  range. For one thread use `client:read_thread(peer, root, last_seen, done)`.
- `client:typing(peer, active, done, thread)` communicates typing or
  cancellation. The final argument is optional.
- `client:send(peer, text, options, done)` accepts UTF-8, optional
  `reply_to`, `thread`, `entities`, `silent`, `random_id` or `media`.
  Use the result as a Telegram Updates object. Keep the ID returned by
  `client:new_id()` per outgoing message so that a confirmed retry uses
  the same ID. A timeout alone does not establish non-delivery.

Use a returned peer as-is. Its `kind` is `user`, `chat` for a basic group,
or `channel` for a broadcast channel or supergroup. `id` and `hash` are
decimal strings. Message IDs are integers. A `min` entity alone does not
supply a reusable access hash. Get a full peer first. For Saved Messages
use `{ kind = "user", self = true }`. Never share access hashes across accounts.

A message has `peer`, `id`, `from` when available, `text`, `date`, `kind`,
`outgoing` and any available reply, edit, entity, action, reaction and
[media fields](media.md). Keep the original UTF-8 text and Telegram's
UTF-16 entity offsets. Expire messages according to their TTLs. If your app
cannot handle temporary content correctly, do not cache or display it.

### Channel comments

Broadcast posting requires Telegram permission. To comment as a reader,
call `client:discussion(channel, post_id, done)` first. The result holds
the linked group's `peer` and the forwarded root's `reply_to`. Present the
actual destination to the user. Only after confirmation send the comment
to that peer with `{ reply_to = root.reply_to }`. Do not guess a discussion
ID if the channel has no linked group. For a forum topic, pass `thread`
and the specific message's `reply_to`. LuaGram includes `top_msg_id` only
for a nested reply in a non-General forum topic.

### Optional actions

`client:actions()` loads the action helpers on demand. Each method takes
a message returned by `history`.

- `actions:edit(item, text, done)` edits text or a caption.
- `actions:react(item, "👍", done)` sets one emoji. Pass a complete array
  of Telegram reactions to replace the selection or nil to remove it.
- `actions:forward(item, peer, options, done)` forwards one permitted
  message. Options include `thread`, `silent` and `random_id`.
- `actions:delete(item, scope, done)` requires an explicit `"self"` or
  `"everyone"`. The local scope is unavailable in channels and supergroups.

Only execute actions the user requested. Handle Telegram permission errors
without changing the recipient or scope.

## Synchronization

`client:poll(done)` performs one short HTTP wait and flushes pending
acknowledgements. `on_update(update, error)` receives unsolicited updates
during any request. It runs while the transport is busy. Queue work there
and return promptly. On an unknown update, schedule reconciliation.

Use `local sync = client:sync()` to manage gaps. Keep a durable cursor per
account and a separate `pts` per channel or supergroup.

1. On first use fetch `sync:state(done)` before reading dialogs and history.
   Use each channel dialog's `pts` as its starting point.
2. On reconnect, call `sync:account(cursor, done)` and
   `sync:channel(peer, channel_pts, done)` separately. Each fetch returns
   one page with `changes`, `cursor`, `more` and an optional `retry_after`.
3. Apply message additions, edits, deletions and other updates from the
   raw Telegram `changes` object. Commit the changes and their new cursor
   together. Retry the old cursor after a failed write. If `more` is true,
   continue with the new cursor. Observe server wait intervals.
4. Keep live updates queued while closing a gap. At the end, discard
   duplicates and check `pts`, `pts_count`, `qts` and `seq` as applicable
   before applying later updates. A simpler reader can treat incoming events
   as invalidations and refetch the active page. Bound the queue and
   reconcile overflow rather than losing updates silently.
5. On `resync_required`, rebuild from fresh state, dialogs and history.
   Refresh previously cached message IDs with `messages.getMessages` or
   `channels.getMessages`. Do not silently advance a stale cursor.

The library returns raw difference events. It does not store a second copy
of a user's history. See [Telegram's update rules](https://core.telegram.org/api/updates).

## Authorization

The app developer [registers the application](https://core.telegram.org/api/obtaining_api_id)
and supplies its API ID and hash. People using the installed app can sign
in with [Telegram's QR flow](https://core.telegram.org/api/qr-login) without
registering their own API application. Each device creates its own session.
A distributed app cannot guarantee secrecy of an embedded API hash. Keep the
app credentials out of public source and never ship a user's login or a CI key.

The [local login helper](live.md) provisions a fresh authorized session for
desktop tests. The portable API below is for a host that has already
established a **dedicated MTProto authorization key** on the correct DC.
Neither QR login nor a telephone code replaces that transport step.

Use `auth = client:auth(api_hash)` and discard this object after login.

- `auth:qr(done)` returns a short-lived `url` and `expires`. Render it
  locally. Reissue after `updateLoginToken` or expiry. A result containing
  `authorization` completes the flow. For `dc` and `token` switch to the
  indicated DC and call `auth:import_qr(result, done)` there.
- `auth:code(phone, done)` requests a login challenge. Honor its returned
  delivery method. For a code, call `auth:sign_in(phone, phone_code_hash,
  code, done)` with a string so leading zeros survive.
- `SESSION_PASSWORD_NEEDED` requires a host SRP provider.
  `auth:password(proof, done)` fetches fresh parameters and calls the
  supplied `proof(params)`, which must return Telegram's
  `inputCheckPasswordSRP`. Use an established implementation. The portable
  library does not collect or store a plaintext password.
- `client:logout(done)` revokes this session. Remove its local credentials
  and sensitive caches after confirmed revocation. Handle additional login
  challenges via the [typed API](schema.md) or [TDLib](tdlib.md).

## Channel display

`client:sponsors()` provides `list(peer, done)`, `view(item, done)`,
`click(item, done)` and `report(item, option, done)`. Preserve Telegram's
placement, timing, labels, disclosures, buttons and report options. Report
only real views and clicks. Honor the
[channel display rules](https://core.telegram.org/api/sponsored-messages)
and [API terms](https://core.telegram.org/api/terms). Fetching history alone
does not implement these UI obligations.
