-- Application-facing façade. Transport, session ownership and UI are separate.
local tl = require("luagram.tl")
local peers = require("luagram.peers")
local messages = require("luagram.messages")
local Client = {}
-- Release packages stamp this default. Applications may specify their own version.
Client.VERSION = "scm"
Client.__index = Client
local zero = string.rep("\0", 8)

local function positive(n)
    assert(math.type(n) == "integer" and n > 0 and n <= 0x7fffffff, "expected a positive 32-bit integer")
    return n
end

local function page_size(n)
    return math.min(positive(n or 15), 100)
end

local function init(self, query)
    return {
        _ = "invokeWithLayer", layer = tl.layer, query = {
            _ = "initConnection", api_id = self.api_id, device_model = self.device,
            system_version = self.system, app_version = self.version,
            system_lang_code = self.lang, lang_pack = "", lang_code = self.lang, query = query,
        },
    }
end

-- Invalid caller input raises synchronously. Protocol/network failures reach
-- callback(nil, error, optional_rpc_code). A decoded Bool false is a success.
function Client:request(query, callback, project)
    assert(type(callback) == "function", "callback required")
    local payload = tl.encode(self.initialized and not self.transport.needs_init and query or init(self, query))
    return self.transport:call(payload, function(body, err, code)
        if not body then return callback(nil, err, code) end
        local valid, result = pcall(tl.decode, body, query)
        if not valid then return callback(nil, "invalid_tl_reply") end
        self.initialized = true
        if project then
            local ok, value, reason = pcall(project, result)
            if not ok then return callback(nil, "unexpected_reply") end
            return callback(value, reason)
        end
        return callback(result)
    end)
end

function Client:poll(callback)
    return self.transport:poll(callback)
end

function Client:unread(callback)
    return self:request({ _ = "updates.getState" }, callback, function(state)
        return assert(state.unread_count)
    end)
end

function Client:dialogs(options, callback)
    local cursor = options.cursor
    return self:request({
        _ = "messages.getDialogs", folder_id = options.folder, limit = page_size(options.limit),
        offset_date = cursor and cursor.date or 0, offset_id = cursor and cursor.id or 0,
        offset_peer = cursor and cursor.peer and peers.input(cursor.peer) or { _ = "inputPeerEmpty" },
        exclude_pinned = cursor ~= nil, hash = zero,
    }, callback, messages.dialogs)
end

-- Same cursor shape for history, a thread, and text search. Use one at a time.
function Client:history(peer, options, callback)
    local q = {
        _ = "messages.getHistory", peer = peers.input(peer), offset_id = options.before or 0,
        offset_date = 0, add_offset = 0, min_id = options.after or 0, max_id = 0,
        limit = page_size(options.limit), hash = zero,
    }
    if options.search then
        q._, q.q, q.filter = "messages.search", options.search, { _ = "inputMessagesFilterEmpty" }
        q.offset_date, q.min_date, q.max_date, q.top_msg_id = nil, 0, 0, options.thread
    elseif options.thread then
        q._, q.msg_id = "messages.getReplies", positive(options.thread)
    end
    return self:request(q, callback, function(result) return messages.page(result, peer) end)
end

-- Resolve a channel post to its forwarded root in the linked discussion.
-- The caller chooses whether to send, and can show the target first.
function Client:discussion(peer, post, callback)
    return self:request({
        _ = "messages.getDiscussionMessage", peer = peers.input(peer), msg_id = positive(post),
    }, callback, function(result)
        local index = peers.index(result)
        local root = result.messages[#result.messages]
        local target = root and peers.resolve(index, root.peer_id)
        if not target or target.kind ~= "channel" or target.broadcast
            or target.id == peer.id or not target.hash then
            return nil, "discussion_unavailable"
        end
        return { peer = target, reply_to = root.id }
    end)
end

function Client:new_id()
    return tl.decimal(messages.random_id(self.io))
end

-- Passing the same random_id makes a user-confirmed retry idempotent.
function Client:send(peer, text, options, callback)
    assert(type(text) == "string" and utf8.len(text), "invalid UTF-8")
    assert(text:find("%S") or options.media, "empty message")
    local q = {
        _ = options.media and "messages.sendMedia" or "messages.sendMessage",
        peer = peers.input(peer), message = text, media = options.media, entities = options.entities,
        random_id = messages.random_id(self.io, options.random_id), silent = options.silent,
    }
    if options.reply_to or options.thread then
        q.reply_to = { _ = "inputReplyToMessage", reply_to_msg_id = positive(options.reply_to or options.thread),
            top_msg_id = peer.forum and options.thread and options.thread ~= 1
                and options.reply_to and options.reply_to ~= options.thread and positive(options.thread) or nil }
    end
    return self:request(q, callback)
end

function Client:typing(peer, active, callback, thread)
    return self:request({ _ = "messages.setTyping", peer = peers.input(peer), top_msg_id = thread,
        action = { _ = active and "sendMessageTypingAction" or "sendMessageCancelAction" } }, callback)
end

-- Call only after the user actually sees the messages through this ID.
function Client:read(peer, last_seen, callback)
    local q = { max_id = positive(last_seen) }
    if peer.kind == "channel" then
        q._, q.channel = "channels.readHistory", peers.channel(peer)
    else
        q._, q.peer = "messages.readHistory", peers.input(peer)
    end
    return self:request(q, callback)
end

function Client:read_thread(peer, thread, last_seen, callback)
    return self:request({ _ = "messages.readDiscussion", peer = peers.input(peer),
        msg_id = positive(thread), read_max_id = positive(last_seen) }, callback)
end

function Client:logout(callback)
    return self:request({ _ = "auth.logOut" }, callback)
end

function Client:actions()
    return require("luagram.actions").new(self)
end

function Client:sync()
    return require("luagram.sync").new(self)
end

function Client:media()
    return require("luagram.media").new(self)
end

function Client:auth(api_hash)
    return require("luagram.auth").new(self, api_hash)
end

function Client:sponsors()
    return require("luagram.sponsors").new(self)
end

function Client.new(io, session, options)
    options = options or {}
    require("luagram.session").validate(session)
    local host = setmetatable({}, { __index = io })
    if options.on_update then
        host.update = function(bytes)
            local valid, update = pcall(tl.decode, bytes)
            if valid then return options.on_update(update) end
            return options.on_update(nil, "unrecognized_update")
        end
    end
    local transport = options.transport or require("luagram.mtproto").new(host, session)
    return setmetatable({
        transport = transport, api_id = session.api_id, dc = session.dc, test = session.test or false,
        io = io, device = options.device or "LuaGram", system = options.system or _VERSION,
        version = options.version or Client.VERSION, lang = options.lang or "en",
    }, Client)
end

return Client
