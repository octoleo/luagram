-- Two dedicated production logins. Both clients are synchronous and stay
-- in this process. Each one resolves the other in its own Telegram namespace.
local Client = require("luagram.client")
local sessions = require("luagram.session")
local peers = require("luagram.peers")
local tl = require("luagram.tl")
local discovery = require("examples.pair_peers")

local function call(target, method, ...)
    local value, failure
    local args = table.pack(...)
    args[args.n + 1] = function(result, err) value, failure = result, err end
    target[method](target, table.unpack(args, 1, args.n + 1))
    if value == nil then error(failure or "request_failed", 0) end
    return value
end

local function decode(input)
    assert(type(input) == "string" and #input <= 550)
    local size = string.unpack("<I2", input)
    local a = assert(sessions.decode(input:sub(3, 2 + size)))
    local b = assert(sessions.decode(input:sub(3 + size)))
    assert(not a.test and not b.test and a.api_id == b.api_id and a.auth_key ~= b.auth_key)
    return a, b
end

local function participant(session)
    local client = Client.new(require("luagram.linux").new(), session, { device = "LuaGram Linux test" })
    local users = call(client, "request", { _ = "users.getUsers", id = {{ _ = "inputUserSelf" }} })
    local user = users[1]
    assert(#users == 1 and user._ == "user" and user.self and not user.bot and not user.deleted)
    return { client = client, user = user, actions = client:actions(), sync = client:sync() }
end

local function dialog(side)
    local result = call(side.client, "request", {
        _ = "messages.getPeerDialogs", peers = {{ _ = "inputDialogPeer", peer = peers.input(side.peer) }},
    })
    local d = result.dialogs[1]
    if #result.dialogs ~= 1 or d._ ~= "dialog" or d.peer._ ~= "peerUser"
        or tl.decimal(d.peer.user_id) ~= side.peer.id or d.top_message <= 0 then
        error("pair_not_mutual", 0)
    end
    return d
end

local function connect(side, other)
    side.peer = discovery.resolve(side.client, call, other.user)
    assert(side.peer.kind == "user" and not side.peer.self and side.peer.id == tl.decimal(other.user.id))
    local d = dialog(side)
    if d.unread_count ~= 0 or d.unread_mark then error("pair_unread", 0) end
end

-- Only repeat reads. Telegram may deliver the update before a readback or
-- publish the receipt slightly later. Never replay a send, edit or delete.
local function await(check, reason)
    for _ = 1, 4 do
        local result = check()
        if result then return result end
    end
    error(reason or "pair_delivery_timeout", 0)
end

local function matches(item, side, record)
    return item.peer.kind == "user" and item.peer.id == side.peer.id
        and item.outgoing == (record.sender == side)
        and (item.text == record.text or (record.edited and item.text == record.edited))
end

-- Private chats use account-local message IDs. Match by exact unique text in
-- each history, then pin both IDs. Never identify a target by position alone.
local function read(record, side, predicate)
    return await(function()
        local match
        for _, item in ipairs(call(side.client, "history", side.peer, { limit = 10 }).items) do
            if matches(item, side, record) then
                assert(not match and item.id > 0)
                match = item
            end
        end
        if not match then return end
        assert(not record[side] or record[side] == match.id)
        record[side], match.peer = match.id, side.peer
        if not predicate or predicate(match) then return match end
    end)
end

local function transmit(pending, sender, receiver, text, options)
    local record = { sender = sender, receiver = receiver, text = text }
    pending[#pending + 1] = record
    options.silent, options.random_id = true, sender.client:new_id()
    local result = call(sender.client, "send", sender.peer, text, options)
    if result._ == "updateShortSentMessage" then record[sender] = result.id end
    for _, update in ipairs(result.updates or {}) do
        if update._ == "updateMessageID" and update.random_id == tl.long(options.random_id) then
            record[sender] = update.id
        end
    end
    local sent = read(record, sender)
    local received = read(record, receiver)
    return record, sent, received
end

local function check_difference(receiver, cursor, record)
    await(function()
        local page = call(receiver.sync, "account", cursor)
        cursor = page.cursor
        for _, msg in ipairs(page.changes.new_messages or {}) do
            if msg._ == "message" and msg.id == record[receiver] and not msg.out
                and msg.peer_id._ == "peerUser" and tl.decimal(msg.peer_id.user_id) == receiver.peer.id
                and msg.message == record.text then return true end
        end
    end)
end

local function receipt(sender, receiver, record)
    local d = dialog(receiver)
    -- readHistory advances a cursor. Never consume earlier unrelated unread items.
    if d.top_message ~= record[receiver] or d.unread_count ~= 1 or d.unread_mark
        or d.read_inbox_max_id >= record[receiver] or dialog(sender).read_outbox_max_id >= record[sender] then
        error("pair_unread", 0)
    end
    call(receiver.client, "read", receiver.peer, record[receiver])
    await(function() return dialog(sender).read_outbox_max_id >= record[sender] end, "pair_read_timeout")
end

-- Telegram may keep a file in the sender's data center. Never copy an
-- access hash between accounts or imply the recipient fetched those bytes.
local function verify_file(a, b, sent, received, data)
    local source = assert(sent.media.document)
    local target = assert(received.media.document)
    assert(source._ == "document" and target._ == "document" and source.id == target.id
        and source.size == target.size and source.size == tl.long(tostring(#data)))
    local sender_only = a.client.dc ~= b.client.dc and target.dc_id == a.client.dc
    local client, item = b.client, received
    if sender_only then client, item = a.client, sent end
    local bytes = 0
    local size = call(client:media(), "download", item, { max_bytes = #data }, function(part, offset)
        if bytes ~= offset or part ~= data:sub(offset + 1, offset + #part) then return false end
        bytes = bytes + #part
        return true
    end)
    assert(bytes == #data and size == #data)
    if sender_only then return "PASS  Pair cross-DC file delivery and sender-side byte verification" end
    return "PASS  Pair file delivery and byte-for-byte download"
end

local function has_reaction(message)
    for _, entry in ipairs(message.reactions and message.reactions.results or {}) do
        if entry.reaction._ == "reactionEmoji" and entry.reaction.emoticon == "👍" and entry.count > 0 then
            return true
        end
    end
end

local function absent(side, id)
    assert(id > 0 and id < 0x7fffffff)
    await(function()
        local result = call(side.client, "request", {
            _ = "messages.getHistory", peer = peers.input(side.peer), limit = 1,
            offset_id = id + 1, offset_date = 0, add_offset = 0,
            min_id = id - 1, max_id = id + 1, hash = tl.long("0"),
        })
        return #result.messages == 0
    end)
end

local function remove(record)
    local sender, receiver = record.sender, record.receiver
    -- Even a lost send response can be reconciled by the unique tag. When
    -- recipient lookup fails, still remove a confirmed outgoing test item.
    if not record[receiver] then pcall(read, record, receiver) end
    local item = read(record, sender)
    assert(item.outgoing and item.peer.kind == "user" and item.peer.id == tl.decimal(receiver.user.id))
    assert(call(sender.actions, "delete", item, "everyone")._ == "messages.affectedMessages")
    absent(sender, record[sender])
    absent(receiver, record[receiver])
end

local function run(input, group_id, channel_id, report, fail)
    local stage, pending = "input", {}
    local function exercise()
        local first, second = decode(input)
        stage = "identity"
        local a, b = participant(first), participant(second)
        if a.user.id == b.user.id then error("pair_same_user", 0) end
        stage = "peers"
        connect(a, b)
        connect(b, a)
        report("PASS  Pair distinct users and verified peers")

        if group_id or channel_id then
            stage = "roles"
            discovery.roles(a.client, b.client, call, group_id, channel_id)
        end
        local token = a.client.io.random(16):gsub(".", function(c) return string.format("%02x", c:byte()) end)
        local tag = "LuaGram pair " .. token .. " "
        stage = "typing"
        assert(call(a.client, "typing", a.peer, true))
        assert(call(a.client, "typing", a.peer, false))
        report("PASS  Pair typing and cancellation")

        stage = "delivery"
        local cursor = call(b.sync, "state")
        local original, sent, incoming = transmit(pending, a, b, tag .. "original", {})
        stage = "sync"
        check_difference(b, cursor, original)
        stage = "read"
        receipt(a, b, original)
        report("PASS  Pair delivery, synchronization and read receipt")

        stage = "reply"
        local _, reply, back = transmit(pending, b, a, tag .. "reply", { reply_to = incoming.id })
        assert(reply.reply_to == incoming.id and back.reply_to == sent.id)
        stage = "edit"
        local target = read(original, a)
        original.edited = tag .. "edited"
        call(a.actions, "edit", target, original.edited)
        local edited = read(original, b, function(item) return item.text == original.edited end)
        stage = "reaction"
        call(b.actions, "react", edited, "👍")
        read(original, a, has_reaction)
        report("PASS  Pair reply, edit and reaction")

        stage = "upload"
        local media = a.client:media()
        local data = tag .. ("\0\128\255\1"):rep(8192)
        local file = call(media, "upload", { name = "luagram-" .. token .. ".bin", size = #data },
            function(offset, count) return data:sub(offset + 1, offset + count) end)
        assert(file.parts == 2)
        local _, uploaded, received = transmit(pending, a, b, tag .. "file", { media = media:attachment(file, {}) })
        stage = "download"
        report(verify_file(a, b, uploaded, received, data))
    end

    local ok, reason = pcall(exercise)
    if not ok then fail(stage, reason) end
    local clean = true
    for i = #pending, 1, -1 do
        local removed, err = pcall(remove, pending[i])
        if not removed then
            clean = false
            fail("cleanup", err)
        end
    end
    if not ok or not clean then return false end
    report("PASS  Pair deletion verified by both users")
    if group_id then report("PASS  Pair private group and channel roles") end
    return true
end

return { run = run }
