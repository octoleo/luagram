-- Optional message actions. The host must obtain the user's intent before
-- calling these methods. Keep Telegram's permission and edit errors intact.
local peers = require("luagram.peers")
local messages = require("luagram.messages")
local Actions = {}
Actions.__index = Actions

local function id(item)
    assert(math.type(item.id) == "integer" and item.id > 0, "invalid message ID")
    return item.id
end

function Actions:edit(item, text, callback)
    assert(type(text) == "string" and utf8.len(text) and text:find("%S"), "invalid text")
    return self.client:request({ _ = "messages.editMessage", peer = peers.input(item.peer),
        id = id(item), message = text }, callback)
end

-- Pass nil to remove the user's reactions, or a list of Telegram Reaction
-- objects to replace them. A single emoji string covers the common case.
function Actions:react(item, reactions, callback)
    if type(reactions) == "string" then
        reactions = { { _ = "reactionEmoji", emoticon = reactions } }
    end
    return self.client:request({ _ = "messages.sendReaction", peer = peers.input(item.peer),
        msg_id = id(item), reaction = reactions }, callback)
end

function Actions:forward(item, destination, options, callback)
    if item.protected or item.peer.protected then return callback(nil, "protected_message") end
    return self.client:request({
        _ = "messages.forwardMessages", from_peer = peers.input(item.peer), id = { id(item) },
        to_peer = peers.input(destination), top_msg_id = options.thread, silent = options.silent,
        random_id = { messages.random_id(self.client.io, options.random_id) },
    }, callback)
end

-- A channel deletion always applies to all users. Never promote a local
-- deletion to a global one, even if the account is a channel administrator.
function Actions:delete(item, scope, callback)
    assert(scope == "self" or scope == "everyone", "choose a deletion scope")
    if item.peer.kind == "channel" then
        if scope ~= "everyone" then return callback(nil, "unsupported_scope") end
        return self.client:request({ _ = "channels.deleteMessages",
            channel = peers.channel(item.peer), id = { id(item) } }, callback)
    end
    return self.client:request({ _ = "messages.deleteMessages", revoke = scope == "everyone",
        id = { id(item) } }, callback)
end

function Actions.new(client)
    return setmetatable({ client = client }, Actions)
end

return Actions
