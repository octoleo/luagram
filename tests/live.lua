-- Run every live-check mode with real session serialization and TL, replacing
-- only the I/O boundary. Assert that default checks cannot send any RPC writes.
local tl = require("luagram.tl")
local id = tl.long("9876543210")
local user = { _ = "user", id = id, self = true, first_name = "Example" }
local function message(n, text)
    return { _ = "message", id = n, peer_id = { _ = "peerUser", user_id = id }, date = 500, message = text }
end
local s = { dc = 2, api_id = 43, auth_key = ("x"):rep(256) }
local input = require("luagram.session").encode(s)
local adapter = {
    md5_new = function() return function() return ("m"):rep(16) end end,
    random = function(n) return ("r"):rep(n) end,
}
local list, payload, writes, revoked
local function respond(q)
    if q._ == "users.getUsers" then
        assert(#q.id == 1 and q.id[1]._ == "inputUserSelf")
        return { user }
    end
    if q._ == "updates.getState" then
        return { _ = "updates.state", pts = 7, seq = 1, qts = 0, unread_count = 0, date = 500 }
    elseif q._ == "messages.getDialogs" then
        return { _ = "messages.dialogs", dialogs = {}, messages = {}, users = {}, chats = {} }
    elseif q._ == "messages.getHistory" then
        assert(q.peer._ == "inputPeerSelf")
        return { _ = "messages.messages", messages = list, users = { user }, chats = {}, topics = {} }
    elseif q._ == "updates.getDifference" then
        return { _ = "updates.differenceEmpty", seq = 1, date = 500 }
    elseif q._ == "upload.saveFilePart" then
        payload = q.bytes
        return true
    elseif q._ == "messages.sendMedia" or q._ == "messages.sendMessage" then
        assert(q.peer._ == "inputPeerSelf")
        writes = writes + 1
        local item = message(#list + 1, q.message)
        if q.reply_to then
            item.reply_to = { _ = "messageReplyHeader", reply_to_msg_id = q.reply_to.reply_to_msg_id }
        end
        if q.media then
            item.media = { _ = "messageMediaDocument", document = {
                _ = "document", id = id, access_hash = id, file_reference = "ref", date = 501,
                mime_type = "text/plain", size = tl.long(tostring(#payload)), dc_id = 2, attributes = {},
            } }
        end
        list[#list + 1] = item
        return { _ = "updateShortSentMessage", id = item.id, pts = 8, pts_count = 1, date = 501 }
    elseif q._ == "upload.getFile" then
        return { _ = "upload.file", bytes = payload, type = { _ = "storage.fileUnknown" }, mtime = 0 }
    elseif q._ == "auth.logOut" then
        revoked = true
        return { _ = "auth.loggedOut" }
    end
    error("unexpected live method " .. q._)
end

local transport = {}
function transport:call(body, callback)
    local q = tl.decode(body)
    if q._ == "invokeWithLayer" then q = q.query.query end
    callback(tl.encode(respond(q), q))
end
local mtproto = require("luagram.mtproto")
package.loaded["luagram.linux"] = { new = function() return adapter end }
package.loaded["luagram.mtproto"] = { new = function() return transport end }
for _, mode in ipairs({ "check", "portable", "saved", "media", "logout" }) do
    list, payload, writes, revoked = { message(1, "existing") }, nil, 0, false
    local printed = false
    local env = setmetatable({
        arg = { mode }, print = function() printed = true end,
        io = { read = function(n) return input:sub(1, n) end, stderr = io.stderr },
        os = { exit = function() error("live example exited") end },
    }, { __index = _G })
    assert(loadfile("examples/live.lua", "t", env))()
    assert(printed and revoked == (mode == "logout") and (payload ~= nil) == (mode == "media"))
    assert(writes == ({ check = 0, portable = 0, saved = 2, media = 1, logout = 0 })[mode])
end
print("Live runner offline checks passed")

-- The public diagnostic never reads a session. A 200 with the wrong reply
-- or a stale nonce is a failure, just like a transport rejection.
local function network(scenario, expected)
    local calls, log, status = 0, "", 0
    local host = { random = adapter.random, now = function() return 1700000000 end }
    function host.post(url, body, done)
        calls = calls + 1
        assert(url == "https://vesta.web.telegram.org/apiw1")
        assert(#body == 40 and body:sub(1,8) == ("\0"):rep(8))
        local low, high, size, tag, nonce = string.unpack("<I4I4I4I4c16", body, 9)
        assert(low % 4 == 0 and high == host.now() and size == 20 and tag == 0xbe7e8ef1)
        if scenario == "http_403" then return done(nil, scenario) end
        if scenario == "short" then return done("short") end
        if scenario == "stale" then nonce = ("s"):rep(16) end
        local header = string.pack("<I4I4", 36, scenario == "wrong" and 0 or 0x05162463)
        done(("\0"):rep(16) .. header .. nonce .. ("x"):rep(16))
    end
    local env = setmetatable({
        arg = { "4" },
        require = function(name)
            if name == "luagram.linux" then return { new = function() return host end } end
            if name == "luagram.mtproto" then return mtproto end
            return require(name)
        end,
        print = function(value) log = value end,
        os = { exit = function(code) status = code end },
    }, { __index = _G })
    assert(loadfile("tools/https.lua", "t", env))()
    assert(calls == 1 and status == (scenario == "ok" and 0 or 1))
    assert(log:find(expected, 1, true))
end
network("ok", "PASS")
network("http_403", "http_403")
network("short", "invalid_response")
network("stale", "invalid_response")
network("wrong", "invalid_response")
print("Telegram HTTPS diagnostic offline checks passed")
