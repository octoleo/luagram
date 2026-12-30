# Encrypted Telegram transport

`luagram.mtproto` connects to Telegram over MTProto 2.0 on HTTPS. It needs an
existing authorization key for the selected data center. A new instance creates
a fresh 64-bit session identifier. Its replay window, content counter and
acknowledgements live only in that instance. The library handles cloud chats.
Use [native authorization](authorization.md) to create a new key. Telegram
Secret Chats remain outside this library.

## Host interface

`require("luagram.mtproto").endpoint(dc, test)` selects a fixed HTTPS URL for
the requested data center. The paths match Telegram's
[WebEndpoint implementation](https://github.com/TelegramMessenger/mtproto-engine/blob/21baadcd1cf22e088d8310c0d86767efb5abff77/crates/mtproto-engine/src/types.rs#L257).
Use `/apiw1` in production and `/apiw_test1` on the test network. A generic
`/api` request can receive HTTP 403 before any account is involved.
A rejected HTTPS request never triggers a replay against another route.

Construct the transport with `require("luagram.mtproto").new(io, session)`.
The session fields are `dc` (an integer from 1 to 5), `auth_key` (256 raw bytes),
optional `salt` (8 raw bytes) and an optional boolean `test` flag. A missing salt
starts at zero. The transport accepts salt corrections from Telegram and can
report them to the host for storage. Use the same test or production network on
which the key was issued. Keep the key and all session files private.

The adapter supplies plain functions. Byte arguments and results are Lua
strings, including embedded zeros.

| Function | Contract |
|---|---|
| `io.random(count)` | Return exactly `count` cryptographically random bytes. |
| `io.sha1(data)`, `io.sha256(data)` | Return the full binary digest. |
| `io.now()` | Return Unix time in integer seconds from a synchronized clock. |
| `io.post(url, data, done)` | Send a binary HTTPS POST with certificate and hostname verification. Do not follow redirects. Call `done(body)` or `done(nil, error)` once, including on timeout. |
| `io.gunzip(data, size)` | Decode gzip with CRC and size validation. Reject expansion above the requested size or the host limit. |
| `io.ige(data, key, iv, decrypt)` | Optional native AES-256-IGE using a 32-byte key and 32-byte IV. The portable implementation uses lookup tables and offers no constant-time guarantee. |
| `io.update(raw)` | Optional handler for unsolicited TL objects received during a request or poll. |
| `io.streaming()` | Optional function returning true for a persistent socket. Polls use a service ping on that route. |
| `io.receive(done)`, `io.queued()` | Optional socket reader and queue predicate. Drain a pending RPC result or unsolicited packet without sending another request. |
| `io.salt(raw)` | Optional handler for a changed server salt. |

The host owns state persistence. Handlers run while a request is in progress.
Queue work for the completion callback and keep event handlers brief.

## Requests and errors

`transport:call(payload, callback)` accepts a boxed Telegram API method encoded
as TL bytes. The callback receives `(result_bytes, nil)` or
`(nil, error, code)`. Telegram RPC errors retain the server's message and integer
code, for example `FLOOD_WAIT_9` and `420`. Overlapping requests return
`transport_busy`. Data-center migrations and flood waits are decisions for the
caller. An application should honor the full wait.

A single POST can deliver a container of updates before the RPC reply. The
transport issues at most four short `http_wait` requests for the outstanding
reply. The next frame includes pending acknowledgements. To receive updates or
flush acknowledgements independently, call `transport:poll(callback)`. One
successful poll completes with `true`, including an empty response container.
There is no background loop. The host controls wakeups and reconciles gaps
through Telegram's updates API.

The transport unwraps `msg_copy`, checks the original ID against its replay
window and acknowledges the wrapper and original. Server pings receive a
matching pong in the next frame. When the same packet also finishes the call,
the transport makes one additional short exchange to send the pong. Losing
that exchange does not invalidate a confirmed RPC result.

The transport retries at most twice following authenticated, matching
rejections for clock skew or an incorrect salt. Other rejection codes return
`bad_msg_N`. A timeout or lost connection can leave delivery uncertain.
Reconcile before retrying a send and retain its original Telegram
`random_id`. The transport never resends a write just because a response
was lost. After ambiguous delivery or an unrecoverable protocol rejection,
the next operation gets a fresh session identifier and sequence space. The
client uses `transport.needs_init` to wrap the next RPC in `initConnection`.
This retains the existing authorization key without copying the previous
request into the new session.

## Reader limits and checks

The RPC body limit is 48 KiB, leaving room for MTProto framing, padding and
acknowledgements within a 64 KiB POST. Responses and cumulative gzip expansion
each have a 128 KiB limit. Prefer short history pages. A container may hold
up to 1,024 objects. Nested simple containers are rejected.

The transport checks the authorization key identifier, full plaintext message
key including padding, session, salt, body lengths, padding, server message ID
parity and time window. It retains 256 recent IDs to suppress replay. Invalid
packets report `invalid_mtproto_packet` without exposing their contents.

Run `lua tests/mtproto.lua` from the repository root. The suite checks FIPS 197
AES-256, an independent OpenSSL IGE request/response fixture, transport
transitions and malformed packets without contacting Telegram. The same
fixture can check an adapter with `dofile("tests/mtproto.lua")(io)`. Test
vectors use synthetic keys. These checks do not establish real-device
performance or constitute an independent security review.

## References

- [Telegram MTProto 2.0](https://core.telegram.org/mtproto/description)
- [Telegram client security checks](https://core.telegram.org/mtproto/security_guidelines)
- [Service messages](https://core.telegram.org/mtproto/service_messages)
- [Rejections and acknowledgements](https://core.telegram.org/mtproto/service_messages_about_messages)
- [HTTPS transport](https://core.telegram.org/mtproto/transports)
- [NIST FIPS 197](https://csrc.nist.gov/pubs/fips/197/final)
