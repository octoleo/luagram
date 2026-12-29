# LuaGram

LuaGram lets a Lua application use a Telegram account directly. Read a chat,
send a reply, synchronize changes or transfer a file without running a relay.
This independent project uses the [Telegram API](https://core.telegram.org/api).
It is not affiliated with Telegram.

**[LuaGram 0.1.0](https://github.com/octoleo/luagram/releases/tag/v0.1.0)**
is the first release. The offline tests exercise the wire protocol, the API
schema and the native bindings. Live tests cover Saved Messages and private
chats between two dedicated accounts. Reader hardware still needs separate
testing.

## Choose a client

**Portable MTProto** works with Lua 5.3–5.5, including 32-bit builds. The host
supplies HTTPS, random bytes, hashes, time and gzip. LuaGram handles encryption,
packet validation, requests, updates and Telegram's binary types. Start with
[the Linux test](docs/live.md) or the [host interface](docs/transport.md).
A new installation needs a dedicated Telegram authorization key. The Linux
test helper creates it locally with Telethon, then exits. There is no persistent
Python service. The portable library cannot yet negotiate that initial key
on its own.

**Native TDLib** uses Telegram's C++ library through a small Lua binding to
`libtdjson`. On supported desktop hosts this gives you TDLib's login state
machine, database, file handling and complete JSON interface. Start with the
[desktop guide](docs/tdlib.md). The two clients maintain independent sessions.

## Try it without an account

In a checkout with Lua 5.4 installed, run the portable tests and inspect
a real encoded Telegram request.

```bash
make test
lua5.4 -e 'local tl = require("luagram.tl")
local bytes = tl.encode({ _ = "updates.getState" })
print("Telegram layer", tl.layer, tl.decode(bytes)._, #bytes)'
```

## Install the portable library

The package name is **luagram**. The default LuaRocks index lists
[another project](https://luarocks.org/modules/hereadvertise/luagram)
under the same name. Install the release directly or follow the
[publisher-specific instructions](docs/packaging.md#install-from-luarocks).

```bash
luarocks --lua-version=5.4 install --local https://github.com/octoleo/luagram/releases/download/v0.1.0/luagram-0.1.0-1.all.rock
eval "$(luarocks --lua-version=5.4 path)"
lua5.4 -e 'assert(require("luagram").new)'
```

To install the current checkout, run
`luarocks --lua-version=5.4 make --local luagram-scm-1.rockspec`.
The [packaging guide](docs/packaging.md) covers ready-to-install LuaRocks
and Debian artifacts, GitHub releases and the VDM APT repository. All use
`require("luagram")`. The native adapters are separate builds.

For the Linux adapters on Ubuntu, install the build dependencies and run
the native tests too.

```bash
sudo apt update
sudo apt install build-essential pkg-config lua5.4 liblua5.4-dev libssl-dev libcurl4-openssl-dev zlib1g-dev
make check
```

## Test against Telegram

[Sign in once on your own machine](docs/live.md) with a dedicated test
account. Run `tools/live check` to verify direct access. Maintainers can run
`tools/live github` to provision three Actions secrets and enable the
[Docker workflow](.github/workflows/telegram.yml). Each trusted PR update
and push to `main` then restores the same login in two fresh containers and
checks identity, dialogs, history and synchronization. The second container
also sends a text, a reply and a document to **Saved Messages**, verifies an
edit and a byte-for-byte download, then deletes the three test messages and
checks that they are gone. Use a separate authorization for local tests.

The optional [two-account tests](docs/two-accounts.md) exercise delivery,
read receipts, replies, edits, reactions, file transfer and removal on
both sides of a dedicated private chat. Private supergroup and broadcast
channel membership checks are read-only.

## Use the portable library

Pass an adapter and a session from your application's secure store. This
function retrieves the first page of chats with their unread counts.

```lua
local LuaGram = require("luagram")

local function inbox(adapter, session, done)
    local client = LuaGram.new(adapter, session)
    client:dialogs({ limit = 10 }, function(page, err, code)
        if not page then return done(nil, err, code) end
        return done(page.items)
    end)
end

return inbox
```

The same client supports history, search, replies, forum topics, comments,
typing and read receipts, editing, forwarding, reactions, message deletion
and sponsored messages. Synchronization and media are optional modules.
For less common operations, `client:request` accepts Telegram method tables.
The pinned layer 237 schema covers 913 methods and 1,792 named constructors.
Those counts describe encoding and decoding coverage. They do not imply
end-to-end tests of every Telegram feature.

## Resource use

In one Linux run with Lua 5.5 compiled with `LUA_32BITS`, the portable client
used about 320 KiB above the interpreter baseline after garbage collection.
Holding a synthetic page of 20 text messages brought the increase to about
359 KiB. Reproduce with `lua tests/footprint.lua`. These are retained Lua
heap measurements. Startup peaks, large replies, graphics and host buffers
need separate measurements on the target hardware.

## Guides

- [Client API and synchronization](docs/client.md)
- [Images, streaming uploads and downloads](docs/media.md)
- [Binary codec and updating the schema](docs/schema.md)
- [MTProto transport, limits and adapter contract](docs/transport.md)
- [Local login, Docker checks in GitHub Actions and session revocation](docs/live.md)
- [Native TDLib integration](docs/tdlib.md)
- [XTApp integration, standby and icons](docs/xtapp.md)
- [Contributing and running the checks](CONTRIBUTING.md)

The portable path handles cloud chats. Secret Chats, calls, automatic
cross-DC key negotiation and CDN downloads are outside the current portable
implementation. A host application must implement Telegram's display,
privacy and interaction requirements, including
[sponsored messages](https://core.telegram.org/api/sponsored-messages) for
channel clients. Review the [Telegram API terms](https://core.telegram.org/api/terms)
before distribution.

Licensed under [Apache-2.0](LICENSE). Telegram and third-party dependencies
retain their own terms and licenses.
