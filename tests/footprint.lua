-- Measure Lua-managed memory in a fresh interpreter. Excludes native heaps,
-- host graphics, networking buffers, GC high-water marks and Lua source files.
local function heap()
    collectgarbage("collect")
    return math.floor(collectgarbage("count") + 0.5)
end
local base = heap()
local Client = require("luagram")
local tl = require("luagram.tl")
local adapter = {
    random = function(n) return string.rep("r", n) end,
    sha1 = function() return string.rep("m", 20) end,
}
local client = Client.new(adapter, { api_id = 7, dc = 2, auth_key = ("k"):rep(256) })
assert(client and not package.loaded["luagram.schema_extra"] and not package.loaded["luagram.media"])
local core = heap()
local function page()
    local list = {}
    for i = 1, 20 do
        list[i] = { _ = "message", peer_id = { _ = "peerUser", user_id = tl.long("123456789") },
            date = 100, id = i, message = tostring(i) .. ("hello world "):rep(16) }
    end
    local bytes = tl.encode({ _ = "messages.messages", messages = list, users = {}, chats = {}, topics = {} })
    return require("luagram.messages").page(tl.decode(bytes, "messages.getHistory"))
end
local history = page()
local loaded = heap()
assert(#history.items == 20)
print(("Lua heap above baseline (KiB), core %d, with 20 text messages %d"):format(core - base, loaded - base))
