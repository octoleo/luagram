# Contributing to LuaGram

A new feature should work independently of any particular UI. A desktop
application may need streaming files while a small device only needs an
unread count. Keep the cost of a feature close to the code that uses it.

## Find the right module

- `luagram/client.lua` defines the public request lifecycle. It accepts host
  services and a session. New optional features belong in focused modules
  loaded by a method, like `client:media()`.
- `tl.lua` translates between Lua tables and Telegram wire types. Change
  `tools/schema.lua` and regenerate descriptors instead of editing generated
  blocks. See [the schema guide](docs/schema.md).
- `mtproto.lua` handles encrypted messages, acknowledgements and bounded
  recovery. `aes.lua` supplies the portable fallback. The adapter owns
  randomness, hashes, time and I/O.
- `peers.lua` resolves typed IDs. `messages.lua` projects Telegram replies
  into UI-independent records. `actions.lua`, `auth.lua`, `sync.lua`,
  `sponsors.lua` and `media.lua` build service-specific queries.
- `linux.lua` and `native/linux.c` implement the synchronous Linux adapter.
  `tdlib.lua` and `native/tdjson.c` expose a separate native client.
- `xtapp.lua`, `standby.lua` and `icons.lua` contain reader-specific behavior.
  The portable modules must be usable without those files.

## Make a change

Start from a clean branch. Include a small reproducer or failing test in
the relevant suite. `tests/support.lua` supplies a fake transport that
round-trips real TL bytes, validates initial connection metadata and can
defer completion. Use real reply constructors so field and type errors surface.

Use four-space indentation for handwritten Lua and C. Keep Lua compatible
with versions 5.3 through 5.5. Avoid filesystem, package loader, operating
system and debug-library calls in the portable client. Treat binary data
as byte strings, preserve long IDs exactly and bound memory before allocating
from a remote length. Check both synchronous and asynchronous completions.

Return failed requests via `callback(nil, reason, code)`. Reserve assertions
for programming errors. Keep errors free of account data. Propagate flood
waits and uncertain delivery without blindly replaying writes. Add tests for
the success path, limits, malformed input and a realistic failure or retry.

## Verify

```bash
make test LUA=lua5.4
make check
git diff --check
```

`make test` runs portable tests in fresh interpreters. `make check` also
builds the Linux and TDLib bindings and runs native fixture tests. Install
the [Ubuntu build prerequisites](README.md) first. When switching Lua ABIs,
run `make clean` and set both `LUA` and `LUA_PKG`. The optional
`make test-tdlib` uses an actual installed TDLib and `lua-cjson`, and never
needs a Telegram account.

GitHub Actions checks Lua 5.3, 5.4 and 5.5 with 32-bit numeric types. It
also rebuilds the schema, imports the portable rock outside the checkout,
loads a checksum-pinned TDLib for a version and shutdown test, and exercises
GnuPG and the login helper with throwaway data. The Docker workflow exercises
the session handoff with a synthetic login and no container network access.
Contributors need no credentials. Maintainers can enable [live checks](docs/live.md)
for trusted changes with a dedicated CI login stored in Actions secrets.
The second container writes only to Saved Messages. An optional third
container checks [messaging between dedicated users](docs/two-accounts.md).
Keep edits and deletions
limited to messages created by the current run. Test cleanup after failures
and preserve unrelated messages. Keep credentials out of fixtures and builds.

List new portable modules in the [rockspec](octoleo-luagram-scm-1.rockspec).
Both [package builds](docs/packaging.md) use that list and verify the
installed modules outside the checkout.

To run the Docker checks locally with Docker and `python3-cryptography` installed,
run these commands from the checkout.

```bash
/usr/bin/python3 -I tests/ci_session.py
docker build -f Dockerfile.live -t luagram-live:ci .
/usr/bin/python3 -I tools/ci_session.py selftest
```

Before requesting review, describe the observable change, relevant Telegram
layer or host API, tests run and anything still unverified. Update the
matching example or guide in the same PR. Never include keys, session files,
QR tokens, real message bodies or identifying test data in issues or fixtures.

### Release qualification

For a change to the transport, verify restart, account differences, Saved
Messages writes, media integrity and cleanup using the live guide. For reader
changes, also verify physical wake, network loss, recovery, power use,
the opt-out path and memory peaks on each supported model. Record only
sanitized outcomes and the exact tested commit. A green offline suite
does not qualify a client for production accounts.
