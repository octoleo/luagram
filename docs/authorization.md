# Fresh authorization on a Lua host

The portable checkout can create a production MTProto key, request a QR
token and complete Telegram two-step verification. LuaRocks release 0.1.0
predates these additions. Applications should load these modules only while
signing in. See the [host interface](transport.md) for the adapter requirements.

## Check the host without an account

```lua
local adapter = require("luagram.linux").new()
local authorize = require("luagram.authorize")
authorize.check(adapter, 2, function(ok, err)
    assert(ok, err)
    print("Fresh key and authenticated Telegram pong verified")
end)
```

The check starts a fresh production key exchange, verifies the final
confirmation, then sends an encrypted ping. It requires no app credentials.
The key is discarded and cannot be used to log in. Use this check sparingly.
Do not use it for polling or health checks at every launch.

## Connect an application

The publisher supplies a registered API ID and hash. Each installation must
create its own key. Never share a test session between installations.
`authorize.create(adapter, dc, api_id, done)` returns a cancelable job. It
calls `done(session)` or `done(nil, error)`. A session here is an **unauthorized
transport key**, with no user attached. Keep it in memory until sign-in
succeeds. A fresh example of the first request is below.

```lua
local authorize = require("luagram.authorize")
local client = require("luagram.client")

local function request_code(adapter, registration, on_update, on_result)
    return authorize.create(adapter, 2, registration.api_id, function(session, err)
        if not session then return on_result(nil, err) end
        adapter.salt = function(salt) session.salt = salt end
        local c = client.new(adapter, session, {on_update = on_update})
        local auth = c:auth(registration.api_hash)
        auth:qr(function(result, reason)
            on_result(result, reason, c, auth, session)
        end)
    end)
end
return request_code
```

Follow [Telegram QR login](https://core.telegram.org/api/qr-login).

1. Render the returned URL locally, never on a third-party website. Remove
   it on cancellation or expiry. Use the server time correction in
   `session.time_offset` when comparing the expiry to local Unix time.
2. Handle `updateLoginToken` and renew the token on expiry. Serialize
   `client:poll` and all RPCs. Export again after approval.
3. When Telegram returns a migration token, establish a fresh key on the
   indicated DC with the same app ID and import the token there. Discard
   the old connection. Handle a password challenge on the current DC.
4. Validate the returned user and persist only the authorized session,
   under an independent host-protected key. A saved session should be
   restored with [the session codec](client.md), without a new exchange.

## Two-step verification

Only ask for a password after Telegram responds with `SESSION_PASSWORD_NEEDED`.
Fetch fresh `account.getPassword` parameters for every attempt.
`authorize.proof(adapter, params, password, done)` runs the
[Telegram SRP calculation](https://core.telegram.org/api/srp). On success,
send the returned proof using
`client:request({ _ = "auth.checkPassword", password = proof }, done)`.
Only the proof enters the request. Handle `PASSWORD_HASH_INVALID` and
`SRP_ID_INVALID` with fresh parameters. Never log the password, token,
session, proof, application credentials or server payload.

## Runtime and limits

Both public jobs may call their completion synchronously. On an event
loop supply `millis()` and `after(ms, resume)` to yield during arithmetic.
The timer must invoke its callback asynchronously and return a handle with
`cancel()`. Calling `job:cancel()` stops further callbacks. Close the
dedicated adapter to release any pending stream or request. Linux uses
OpenSSL for PBKDF2. The reader performs all 100,000 rounds in portable Lua.
Expect noticeable delays on low-power hardware. Measure on each target.

The exchange follows the [MTProto specification](https://core.telegram.org/mtproto/auth_key)
and [security checks](https://core.telegram.org/mtproto/security_guidelines).
It pins Telegram's production RSA fingerprint `d09d1d85de64fd85`, requires
the published safe prime, checks generator and public-value bounds, and
validates nonces, clock window, integrity and final confirmation. It accepts
the production 8-byte challenge and bounds work and retries. Unexpected
groups, other server keys and test DCs fail closed. Review this pinned data
when Telegram rotates keys. This implementation has not had an independent
security audit. Portable Lua provides no guaranteed constant-time execution
or secure memory erasure.

## Verification

`make check` runs a fixed transcript with independent expected wire bytes,
negative tests, a full server-derived SRP vector and native adapter checks.
The opt-in Telegram workflow supplies just the app registration on stdin
to a separate container for the QR test. The test accepts a fresh token
only and never displays or saves it. Existing live messaging tests use
their independent, previously authorized sessions. A real phone scan and
password entry remain interactive checks.
