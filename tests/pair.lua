-- Exercise both clients and the real TL codec together. Only the Linux adapter
-- and MTProto I/O are replaced. The two histories deliberately use disjoint IDs.
local tl = require("luagram.tl")
local session = require("luagram.session")
local function key(c, dc)
    return session.encode { dc = dc or 2, api_id = 41, auth_key = c:rep(256), salt = c:rep(8) }
end
local first, second = key("a"), key("b")
local prefix = string.pack("<I2", #first) .. first
local state = { _ = "updates.state", pts = 7, qts = 0, seq = 1, unread_count = 0, date = 501 }
local affected = { _ = "messages.affectedMessages", pts = 8, pts_count = 1 }
local a, b, fault, sent, deleted, typing, payload, chunks, difference

local function account(id, base, hash)
    return { id = tl.long(id), hash = tl.long(hash), base = base, items = {}, read = 0 }
end
local function message(side, i, text, out)
    return { _ = "message", peer_id = { _ = "peerUser", user_id = side.other.id },
        id = side.base + i, message = text, date = 501, out = out }
end
local function dialogs(side, single)
    local unread = (fault == "unread" and side == b) and 1 or 0
    if sent == 1 and side == b then unread = fault == "race" and 2 or 1 end
    if fault == "already_read" then unread = 0 end
    local d = { _ = "dialog", peer = side.items[0].peer_id, top_message = side.base + sent,
        read_inbox_max_id = 0, read_outbox_max_id = side.read, unread_count = unread,
        unread_mentions_count = 0, unread_reactions_count = 0, unread_poll_votes_count = 0,
        notify_settings = { _ = "peerNotifySettings" } }
    return { _ = single and "messages.peerDialogs" or "messages.dialogs", dialogs = { d },
        messages = { side.items[sent] }, chats = {}, state = single and state or nil,
        users = {{ _ = "user", id = side.other.id, access_hash = side.hash }} }
end

local function deliver(side, q)
    sent = sent + 1
    assert(q.silent and q.message:match("^LuaGram pair %x+ "))
    assert(side == (sent == 2 and b or a))
    for _, viewer in ipairs({side, side.other}) do
        local item = message(viewer, sent, q.message, side == viewer)
        if q.reply_to then
            assert(q.reply_to.reply_to_msg_id == b.base + 1)
            item.reply_to = { _ = "messageReplyHeader", reply_to_msg_id = viewer.base + 1 }
            if fault == "wrong_parent" and viewer == a then item.reply_to.reply_to_msg_id = b.base + 1 end
        elseif q.media then
            assert(q.media.file.parts == 2)
            item.media = { _ = "messageMediaDocument", document = {
                _ = "document", id = fault == "mismatch" and viewer.id or a.id,
                access_hash = viewer.hash, file_reference = "ref", date = 501,
                mime_type = "application/octet-stream", size = tl.long(tostring(#payload)),
                dc_id = fault == "migrate" and 4 or 2, attributes = {},
            } }
        end
        if fault == "wrong_peer" and viewer == side then item.peer_id.user_id = tl.long("333") end
        viewer.items[sent] = item
    end
    local id = side.base + sent
    if sent == 2 then
        return { _ = "updates", users = {}, chats = {}, date = 501, seq = 5, updates = {
            { _ = "updateMessageID", id = id, random_id = q.random_id },
        } }
    end
    return { _ = "updateShortSentMessage", id = id, pts = 8, pts_count = 1, date = 501 }
end

local function respond(side, q)
    local method = q._
    if q.peer then
        assert(q.peer._ == "inputPeerUser" and q.peer.user_id == side.other.id and q.peer.access_hash == side.hash)
    end
    if method == "users.getUsers" then
        assert(q.id[1]._ == "inputUserSelf")
        return {{ _ = "user", id = fault == "same" and a.id or side.id, self = true }}
    elseif method == "messages.getDialogs" then
        return dialogs(side, false)
    elseif method == "messages.getPeerDialogs" then
        assert(q.peers[1].peer.user_id == side.other.id)
        return dialogs(side, true)
    elseif method == "messages.setTyping" then
        typing = typing + 1
        assert(side == a and q.action._ == (typing == 1 and "sendMessageTypingAction" or "sendMessageCancelAction"))
        return true
    elseif method == "updates.getState" then
        assert(side == b and sent == 0)
        return state
    elseif method == "updates.getDifference" then
        assert(side == b and q.pts == 7)
        difference = difference + 1
        if fault == "no_difference" or difference == 1 then
            return { _ = "updates.differenceEmpty", date = 501, seq = 1 }
        end
        return { _ = "updates.difference", new_messages = { b.items[1] }, new_encrypted_messages = {},
            other_updates = {}, chats = {}, users = {}, state = state }
    elseif method == "messages.sendMessage" or method == "messages.sendMedia" then
        return deliver(side, q)
    elseif method == "messages.getHistory" then
        local items = {}
        for n = sent, 0, -1 do
            local item = side.items[n]
            if item and (q.max_id == 0 or (item.id > q.min_id and item.id < q.max_id)) then
                items[#items+1] = item
            end
        end
        return { _ = "messages.messages", messages = items, users = {}, chats = {}, topics = {} }
    elseif method == "messages.readHistory" then
        assert(side == b and q.max_id == b.base + 1 and fault ~= "race")
        if fault ~= "no_read" then a.read = a.base + 1 end
        return affected
    elseif method == "messages.editMessage" then
        assert(side == a and q.id == a.base + 1 and q.message:match(" edited$"))
        a.items[1].message, b.items[1].message = q.message, q.message
        return { _ = "updatesTooLong" }
    elseif method == "messages.sendReaction" then
        assert(side == b and q.msg_id == b.base + 1 and q.reaction[1].emoticon == "👍")
        if fault ~= "no_reaction" then
            a.items[1].reactions = { _ = "messageReactions", results = {
                { _ = "reactionCount", reaction = q.reaction[1], count = 1 },
            } }
        end
        return { _ = "updatesTooLong" }
    elseif method == "upload.saveFilePart" then
        assert(side == a and q.file_part * 32768 == #payload)
        payload = payload .. q.bytes
        return true
    elseif method == "upload.getFile" then
        assert(side == (fault == "cross_dc" and a or b) and q.location.access_hash == side.hash)
        local offset = tonumber(tl.decimal(q.offset))
        assert(offset == chunks * 32768 and q.limit == 32768)
        chunks = chunks + 1
        local bytes = payload:sub(offset + 1, offset + q.limit)
        if fault == "corrupt" and chunks == 2 then bytes = ("!"):rep(#bytes) end
        return { _ = "upload.file", bytes = bytes, type = { _ = "storage.fileUnknown" }, mtime = 0 }
    elseif method == "messages.deleteMessages" then
        local n = q.id[1] - side.base
        assert(q.revoke and #q.id == 1 and n > 0 and side.items[n].out and side.items[n].message:match("^LuaGram pair "))
        deleted = deleted + 1
        side.items[n] = nil
        if fault ~= "still_visible" or n ~= 3 then side.other.items[n] = nil end
        return affected
    end
    error("unexpected method " .. method)
end

package.loaded["luagram.linux"] = { new = function()
    return { random = function(n) return ("r"):rep(n) end,
        md5_new = function() return function() return ("m"):rep(16) end end }
end }
package.loaded["luagram.mtproto"] = { new = function(_, auth)
    local side = auth.auth_key:sub(1, 1) == "a" and a or b
    return { call = function(_, body, callback)
        local q = tl.decode(body)
        if q._ == "invokeWithLayer" then q = q.query.query end
        local result = respond(side, q)
        if fault == "lost_send" and q._ == "messages.sendMessage" then return callback(nil, "timeout") end
        callback(tl.encode(result, q))
    end }
end }

local pair = require("examples.pair")
local function run(scenario, stage, sends, removals, input)
    fault, sent, deleted, typing, chunks, difference, payload = scenario, 0, 0, 0, 0, 0, ""
    a, b = account("12345678901", 10, "77"), account("12345678902", 100, "88")
    a.other, b.other = b, a
    for _, side in ipairs({a, b}) do side.items[0] = message(side, 0, "LuaGram pair old unrelated", false) end
    local lines, failed, reason = {}, nil, nil
    local ok = pair.run(input or prefix .. second, fault == "roles" and "33" or nil, nil,
        function(line) lines[#lines+1] = line end,
        function(where, err) failed, reason = failed or where, reason or err end)
    local diagnostic = scenario .. " " .. tostring(failed) .. " " .. tostring(reason)
    assert(failed == stage and ok == (stage == nil), diagnostic)
    assert(sent == sends and deleted == removals and typing == (sends > 0 and 2 or 0), diagnostic)
    assert(a.items[0].message == "LuaGram pair old unrelated" and b.items[0].message == a.items[0].message)
    if ok then
        assert(#lines == 6 and chunks == 2 and difference == 2)
        assert((lines[5]:find("sender-side", 1, true) ~= nil) == (scenario == "cross_dc"))
        for i = 1, 3 do assert(not a.items[i] and not b.items[i]) end
    else
        assert(not table.concat(lines):find("deletion verified"))
    end
end

run("valid", nil, 3, 3)
run("cross_dc", nil, 3, 3, prefix .. key("b", 5))
run("truncated", "input", 0, 0, prefix)
run("duplicate", "input", 0, 0, prefix .. first)
run("oversize", "input", 0, 0, prefix .. second .. "!")
run("same", "identity", 0, 0)
run("unread", "peers", 0, 0)
run("roles", "roles", 0, 0)
run("wrong_peer", "delivery", 1, 0)
run("lost_send", "delivery", 1, 1)
run("no_difference", "sync", 1, 1)
run("race", "read", 1, 1)
run("already_read", "read", 1, 1)
run("no_read", "read", 1, 1)
run("wrong_parent", "reply", 2, 2)
run("no_reaction", "reaction", 2, 2)
run("migrate", "download", 3, 3)
run("mismatch", "download", 3, 3)
run("corrupt", "download", 3, 3)
run("still_visible", "cleanup", 3, 3)
print("Two-account delivery, media, synchronization and guarded cleanup checks passed")
