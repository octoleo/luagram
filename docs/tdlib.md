# Optional native TDLib backend

On Linux you can use Telegram's own [TDLib](https://core.telegram.org/tdlib)
from Lua for the full JSON API. TDLib owns the connection, authorization,
updates and encrypted database on that machine. This is a standalone desktop
client option. It has no server or bridge to the reader. TDLib databases and
LuaGram binary sessions are independent. Leave native files out of XTApp
packages. Importing `luagram.tdlib` alone loads no C code.

## Build

Install a current [TDLib build](https://tdlib.github.io/td/build.html) with
the shared `libtdjson.so` library. From the repository root on Ubuntu run

```bash
sudo apt install build-essential pkg-config lua5.4 liblua5.4-dev lua-cjson
cc -std=c11 -fPIC -shared -Wall -Wextra -Werror $(pkg-config --cflags lua5.4) \
  native/tdjson.c -o luagram/tdjson.so -ldl
```

Build against the same Lua version and numeric ABI as the interpreter.
`require("luagram.tdlib").open()` uses the system loader's `libtdjson.so`.
For a private installation pass its trusted absolute path to `open`.
Open once per process. The module keeps the library loaded for TDLib worker
threads and sets TDLib's process-wide log verbosity to zero.

## Raw interface

The four modern [TDLib JSON calls](https://github.com/tdlib/td/blob/master/td/telegram/td_json_client.h)
are available directly on the table returned by `open`.

* `td_create_client_id()` returns a fresh client ID. Send the first request
  to start receiving updates.
* `td_send(id, json)` submits one JSON request. Use a distinct `@extra`
  value to associate a reply with a request.
* `td_receive(seconds)` returns a copied JSON string or nil on timeout.
  Use one receive loop for all clients, preserve order and route events by
  `@client_id`. Never call receive concurrently.
* `td_execute(json)` returns a copied response or nil. Only use it for
  functions marked synchronous by TDLib.

The binding rejects empty strings and embedded NUL bytes. Supply valid JSON
from a trusted codec. TDLib encodes int64 as strings and int53 as JSON
numbers. Use standard desktop Lua with double precision and a JSON codec
that preserves large integer values. Check round trips before sending IDs.

## Sign in and close without sending a message

The optional table API accepts a codec with `encode(value)` and `decode(text)`.
The [login example](../examples/td-login.lua) requests only the signed-in
user's profile, prints no personal data and drains the closing updates.
Supply your own positive
`TELEGRAM_API_ID`, `TELEGRAM_API_HASH` and `LUAGRAM_TD_DATABASE` (an existing,
private directory with mode 0700). The encrypted database also needs
`LUAGRAM_TD_DATABASE_KEY`, a stable **base64-encoded** secret. Generate it
once with `openssl rand -base64 32`, save it in a secret manager and reuse it
for this database. Keep these settings local. Never commit them or print
authentication updates. For the interactive prompts the example uses
Ubuntu's `systemd-ask-password`. After exporting those variables, run this
from the repository root.

```bash
lua5.4 examples/td-login.lua
```

Phone numbers include the international prefix. Codes stay strings to keep
leading zeros. The helper covers phone, login code, email, email code and
two-step password challenges for existing accounts. For QR login provide
`options.show_qr(link)` to display and replace the short-lived QR image in a
private local UI. Keep that link out of logs and external QR generators.
Unsupported authorization states, denied requests and cancelled prompts
return a failure to the caller. Use the raw API for additional TDLib flows.
Closing a client retains its TDLib authorization. Send `logOut` to revoke it.

## Offline checks

The suite checks state transitions with a codec double. A temporary shared
library exercises the C interface without Telegram or an account.

```bash
cc -std=c11 -fPIC -shared -Wall -Wextra -Werror tests/tdjson_fixture.c -o tests/tdjson_fixture.so
LUAGRAM_TEST_TDJSON=1 lua5.4 tests/tdlib.lua
```

The fixture validates symbol lookup, lifetime of response strings, timeouts
and invalid arguments.

## Check an installed TDLib without an account

With the binding built, `lua-cjson` installed and a trusted `libtdjson.so` on
the system library path, run the [optional smoke test](../tests/tdlib_real.lua).

```bash
lua5.4 tests/tdlib_real.lua
```

For a private installation set `LUAGRAM_TDJSON` to the library's absolute
path for this test. It calls `getOption` for the version synchronously and
asynchronously, then sends `close` and waits for `authorizationStateClosed`.
It needs no daemon, database, API credentials or Telegram login. It fails if
the dependency is missing. Run the login example separately to verify a real
account. The upstream [TDLib API schema](https://github.com/tdlib/td/blob/master/td/generate/scheme/td_api.tl)
documents these methods and authorization states.
