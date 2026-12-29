-- Live integration test for one disposable exchange with the signed-in user.
-- Nothing in this module accepts a recipient, filename or message from the host.
local tl = require("luagram.tl")
local messages = require("luagram.messages")
local self = { kind = "user", self = true }

local function receipt(result, random_id)
    if result._ == "updateShortSentMessage" then return result.id end
    local expected = tl.long(random_id)
    for _, update in ipairs(result.updates or {}) do
        if update._ == "updateMessageID" and update.random_id == expected then
            return update.id
        end
    end
end

local function run(client, call, user_id, report, fail)
    local actions, media = client:actions(), client:media()
    local token = client.io.random(16):gsub(".", function(c) return string.format("%02x", c:byte()) end)
    local prefix = "LuaGram CI " .. token .. " "
    local pending = {}

    -- A mapping can arrive separately, or a response can be lost after
    -- delivery. Recover only an unambiguous exact match. Never repeat a send.
    local function locate(record)
        local found
        for _, item in ipairs(call(client, "history", self, { limit = 10 }).items) do
            if item.peer.kind == "user" and item.peer.id == tl.decimal(user_id) and item.text == record.text then
                assert(not found, "ambiguous test message")
                found = item.id
            end
        end
        return assert(found, "test message not found")
    end

    -- The non-channel delete RPC takes only numeric IDs. Recheck both peer
    -- and content on Telegram before each destructive action, even on error.
    local function read(record, deleted)
        if not record.id then record.id = locate(record) end
        local id = record.id
        assert(math.type(id) == "integer" and id > 0)
        local result = call(client, "request", {
            _ = "messages.getMessages", id = { { _ = "inputMessageID", id = id } },
        })
        local raw = result.messages[1]
        if deleted then
            assert(#result.messages == 0 or (#result.messages == 1 and raw._ == "messageEmpty" and raw.id == id))
            return
        end
        assert(#result.messages == 1 and raw._ == "message" and raw.id == id)
        assert(raw.peer_id._ == "peerUser" and raw.peer_id.user_id == user_id)
        assert(not raw.fwd_from and (not raw.from_id or
            (raw.from_id._ == "peerUser" and raw.from_id.user_id == user_id)))
        assert(raw.message == record.text or (record.edited and raw.message == record.edited))
        local item = messages.page(result, self).items[1]
        item.peer = self
        return item
    end

    local function send(label, options)
        local record = { text = prefix .. label }
        options.random_id = client:new_id()
        options.silent = true
        pending[#pending + 1] = record
        local result = call(client, "send", self, record.text, options)
        record.id = receipt(result, options.random_id)
        return record, read(record)
    end

    local stage = "send"
    local function exercise()
        local original, parent = send("original", {})
        assert(parent.kind == "text")
        report("PASS  Saved Messages send and readback")

        stage = "reply"
        local _, reply = send("reply", { reply_to = parent.id })
        assert(reply.reply_to == parent.id and reply.id ~= parent.id)
        report("PASS  Saved Messages reply and parent")

        stage = "edit"
        local target = read(original)
        original.edited = prefix .. "edited"
        call(actions, "edit", target, original.edited)
        assert(read(original).text == original.edited)
        report("PASS  Saved Messages edit and readback")

        stage = "upload"
        -- Cross the 32 KiB boundary, including NULs and non-UTF8 bytes.
        local pattern, length = token .. "\0\255\128", 32768 + 257
        local data = pattern:rep((length - 1) // #pattern + 1):sub(1, length)
        local name = "luagram-" .. token .. ".bin"
        local file = call(media, "upload", { name = name, size = #data },
            function(offset, count) return data:sub(offset + 1, offset + count) end)
        assert(file.parts == 2)
        local _, document = send("document", { media = media:attachment(file, {}) })
        assert(document.kind == "file" and document.media.document)

        stage = "download"
        local received, parts = 0, 0
        local size = call(media, "download", document, { max_bytes = #data }, function(bytes, offset)
            if offset ~= received or bytes ~= data:sub(offset + 1, offset + #bytes) then return false end
            received, parts = received + #bytes, parts + 1
            return true
        end)
        assert(received == #data and size == #data and parts == 2)
        report("PASS  Saved Messages upload and byte-for-byte download")
    end

    local ok = pcall(exercise)
    if not ok then fail("FAIL  Saved Messages " .. stage) end

    -- One failed lookup must not prevent cleanup of the other known items.
    local function remove(record)
        local item = read(record)
        local result = call(actions, "delete", item, "self")
        assert(result._ == "messages.affectedMessages")
        read(record, true)
    end
    local clean = true
    for i = #pending, 1, -1 do
        if not pcall(remove, pending[i]) then clean = false end
    end
    if not clean then fail("FAIL  Saved Messages cleanup") end
    assert(ok and clean)
    report("PASS  Saved Messages deletion and verified cleanup")
end

return run
