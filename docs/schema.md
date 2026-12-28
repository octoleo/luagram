# Telegram API schema and binary codec

LuaGram speaks [Telegram Type Language](https://core.telegram.org/mtproto/TL)
using [binary serialization](https://core.telegram.org/mtproto/serialize).
The generated descriptors record the public API declarations from
[Telegram Desktop at ee5819b, layer 237](https://github.com/telegramdesktop/tdesktop/blob/ee5819bf3913f9e61cb4135c07bb37f58798711e/Telegram/SourceFiles/mtproto/scheme/api.tl).
The declarations identify wire fields, constructors and methods. There is
no Telegram Desktop runtime dependency.

## Calling the API

Pass a table with the method name in `_` and Telegram's exact field names.
Nested objects follow the same rule. Use the client's `request` method to
send a query over an initialized transport.

```lua
local function get_self(client, callback)
    client:request({
        _ = "users.getUsers",
        id = {{ _ = "inputUserSelf" }},
    }, callback)
end
```

A successful callback receives the typed result. A boxed Telegram `Bool`
can return Lua `false` on success. Test for a nil result when handling errors.
Treat these method tables as privileged application code. Do not forward
untrusted input as an arbitrary method or query.

The codec covers all 913 methods and 1,792 named constructors in the pinned
API, plus the built-in vector. Serialization coverage does not establish live
operation, account permissions, device support, media playback or a complete
user interface. Telegram may reject an operation, request a login challenge
or require a different data center. Use [Telegram's API terms](https://core.telegram.org/api/terms)
when deciding what a client displays and what actions to expose.

## Working with bytes

- `tl.layer` provides the integer for `invokeWithLayer`.
- `tl.encode(object)` serializes a boxed query, constructor or boolean.
  `tl.decode(bytes)` reads a boxed object or vector of boxed objects.
- `tl.decode(bytes, request)` checks the result against the method's return
  type. Use this form for all RPC results. For ordinary methods the second
  argument can also be a method name. For generic wrappers such as
  `invokeWithLayer`, pass the complete request table including its query.
- `tl.encode(result, request)` builds a matching response for an offline test.
  A vector on the wire contains a constructor ID and count. The method
  tells the decoder whether to read each item as an object, int, long or string.
- A TL `long` is eight little-endian bytes. Convert signed decimal strings
  with `tl.long(text)` and get the decimal representation with
  `tl.decimal(bytes)`. Treat IDs and access hashes as strings through storage
  and any JSON interface. A TL `int256` is 32 raw bytes.
- Use Lua integers for `int`, strings for `string` and `bytes`, booleans for
  `Bool`, and dense one-based arrays for vectors. LuaGram writes the 8-byte
  wire format for `double`. Values can lose precision on a float32 host.
- Omit optional fields by leaving them nil. The encoder computes `flags`
  and `flags2` automatically. A `?true` field sets a flag bit. All payloads
  sharing a flag bit must be supplied together, including a false `Bool`.
- The codec raises a Lua error on malformed input. Per object, it allows up
  to 256 KiB of wire data, 32 levels of nesting, 4,096 items per vector and
  12,288 values overall. The transport or host may impose a lower ceiling.
  Prefer paginated requests.

```lua
local tl = require("luagram.tl")
local ids = {tl.long("9007199254740993"), tl.long("-1")}
local data = tl.encode(ids, "messages.receivedQueue")
local decoded = tl.decode(data, "messages.receivedQueue")
assert(tl.decimal(decoded[1]) == "9007199254740993")
```

## Memory and reproducibility

Bundle both `luagram/schema.lua` and `luagram/schema_extra.lua`. The first
contains every response constructor and the common reader methods. LuaGram
loads the second for other methods or an unknown constructor. Each module
holds 64 text blocks, selected by the high six bits of a constructor ID.
The codec caches 32 parsed descriptors and evicts them in insertion order.

To rebuild on Linux, use Lua 5.3 or later with Bash, curl and sha256sum.
The script downloads a pinned input and checks the digest before generation.
A local copy of that exact file works offline.

```bash
bash tools/schema.sh
lua tests/tl.lua
git diff --exit-code -- luagram/schema.lua luagram/schema_extra.lua
```

For an offline rebuild run `bash tools/schema.sh api.tl` with the
downloaded source path. Set `LUA` to the desired interpreter. To update the
layer, review the upstream declaration changes, pin the new commit and digest,
regenerate both files, then adjust fixtures, method counts and call sites.
The generated type tokens are defined in `tools/schema.lua`.

The tests use fixed byte fixtures and synthetic request and reply round trips
for the entire layer. Run them under both normal Lua and the 32-bit reader
configuration before testing a live session.
