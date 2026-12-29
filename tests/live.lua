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
local list, payload, writes, revoked, edits, deletes, scenario, downloads, stale
local function page(items)
    return { _ = "messages.messages", messages = items, users = { user }, chats = {}, topics = {} }
end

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
        if q.max_id > 0 then
            local key = q.max_id - 1
            assert(q.min_id == key - 1 and q.offset_id == key + 1 and q.limit == 1)
            if scenario == "still_visible" then return page({message(key, "still present")}) end
            assert(list[key]._ == "messageEmpty")
            return page({})
        end
        return page(list)
    elseif q._ == "messages.getMessages" then
        assert(#q.id == 1 and q.id[1]._ == "inputMessageID")
        local item = assert(list[q.id[1].id])
        if stale and stale.id == item.id then
            local old = stale
            stale = nil
            return page({old})
        end
        if item._ == "messageEmpty" and scenario == "absent" then return page({}) end
        if item._ == "messageEmpty" and (scenario == "zero" or scenario == "still_visible") then
            return page({{ _ = "messageEmpty", id = 0 }})
        end
        return page({item})
    elseif q._ == "messages.editMessage" then
        assert(q.id == 2 and q.peer._ == "inputPeerSelf" and q.message:match(" edited$"))
        edits = edits + 1
        if scenario ~= "no_edit" then list[q.id].message = q.message end
        return { _ = "updatesTooLong" }
    elseif q._ == "messages.deleteMessages" then
        assert(#q.id == 1 and not q.revoke)
        local key = q.id[1]
        assert(key > 1 and list[key].peer_id.user_id == id and list[key].message:match("^LuaGram CI "))
        deletes = deletes + 1
        if scenario == "delayed" then stale = list[key] end
        if scenario ~= "no_delete" or key ~= 4 then list[key] = { _ = "messageEmpty", id = key } end
        return { _ = "messages.affectedMessages", pts = 20, pts_count = 1 }
    elseif q._ == "updates.getDifference" then
        return { _ = "updates.differenceEmpty", seq = 1, date = 500 }
    elseif q._ == "upload.saveFilePart" then
        assert(q.file_part * 32768 == #(payload or ""))
        payload = (payload or "") .. q.bytes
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
        if scenario == "wrong_peer" then item.peer_id.user_id = tl.long("12") end
        if scenario == "user_edit" and writes == 2 then list[2].message = "changed elsewhere" end
        if scenario == "no_receipt" then return { _ = "updatesTooLong" } end
        if scenario and writes == 1 then
            return { _ = "updates", users = {}, chats = {}, date = 501, seq = 5, updates = {
                { _ = "updateMessageID", id = 1, random_id = tl.long("12") },
                { _ = "updateMessageID", id = item.id, random_id = q.random_id },
            } }
        end
        return { _ = "updateShortSentMessage", id = item.id, pts = 8, pts_count = 1, date = 501 }
    elseif q._ == "upload.getFile" then
        local offset = tonumber(tl.decimal(q.offset))
        assert(offset == downloads * 32768 and q.limit == 32768)
        downloads = downloads + 1
        local chunk = payload:sub(offset + 1, offset + q.limit)
        if scenario == "corrupt" and offset > 0 then chunk = ("!"):rep(#chunk) end
        return { _ = "upload.file", bytes = chunk, type = { _ = "storage.fileUnknown" }, mtime = 0 }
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
    local result = respond(q)
    if scenario == "lost_send" and q._ == "messages.sendMessage" then
        return callback(nil, "timeout")
    end
    if scenario == "invalid_id" and q._ == "messages.getMessages" and result.messages[1]._ == "messageEmpty" then
        return callback(nil, "MSG_ID_INVALID", 400)
    end
    callback(tl.encode(result, q))
end
local mtproto = require("luagram.mtproto")
package.loaded["luagram.linux"] = { new = function() return adapter end }
package.loaded["luagram.mtproto"] = { new = function() return transport end }
local function run(mode, fault)
    list, payload, writes, revoked = { message(1, "LuaGram CI existing original") }, nil, 0, false
    edits, deletes, scenario, downloads, stale = 0, 0, fault, 0, nil
    local output, errors, status = {}, "", 0
    local env = setmetatable({
        arg = { mode }, print = function(line) output[#output + 1] = line end,
        io = { read = function(n) return input:sub(1, n) end,
            stderr = { write = function(_, ...) errors = errors .. table.concat({...}) end } },
        os = { exit = function(code) status = code end },
    }, { __index = _G })
    assert(loadfile("examples/live.lua", "t", env))()
    assert(list[1].message == "LuaGram CI existing original")
    assert(not errors:find("existing") and not table.concat(output):find("existing"))
    return status, output, errors
end

for _, mode in ipairs({ "check", "portable", "saved", "media", "logout" }) do
    local status, output = run(mode)
    assert(status == 0 and #output > 0 and revoked == (mode == "logout") and (payload ~= nil) == (mode == "media"))
    assert(writes == ({ check = 0, portable = 0, saved = 2, media = 1, logout = 0 })[mode])
    assert(edits == 0 and deletes == 0)
end

for _, scenario_name in ipairs({ "success", "absent", "no_receipt" }) do
    local status, output, errors = run("lifecycle", scenario_name)
    assert(status == 0 and #output == 6 and errors == "", errors)
    assert(not revoked and writes == 3 and edits == 1 and deletes == 3)
    assert(#payload == 32768 + 257 and downloads == 2)
    for i = 2, 4 do assert(list[i]._ == "messageEmpty") end
end

-- Timeouts, incorrect replies and concurrent edits must never broaden cleanup.
for _, variant in ipairs({"invalid_id", "zero", "delayed"}) do
    local code, lines = run("lifecycle", variant)
    assert(code == 0 and deletes == 3 and lines[#lines]:find("verified cleanup"))
end

local function fails(fault, stage, sends, removals)
    local status, output, errors = run("lifecycle", fault)
    assert(status == 1 and errors:find("FAIL  Saved Messages " .. stage), fault)
    assert(not revoked and writes == sends and deletes == removals, fault)
    assert(not table.concat(output):find("verified cleanup"))
end
fails("no_edit", "edit", 2, 2)
fails("lost_send", "send", 1, 1)
fails("wrong_peer", "send", 1, 0)
fails("user_edit", "edit", 2, 1)
assert(edits == 0 and list[2].message == "changed elsewhere")
fails("corrupt", "download", 3, 3)
fails("still_visible", "history", 3, 3)
fails("no_delete", "cleanup", 3, 3)
assert(list[2]._ == "messageEmpty" and list[3]._ == "messageEmpty" and list[4]._ == "message")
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
