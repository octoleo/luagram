-- Peer IDs and access hashes are signed decimal strings outside the TL layer.
-- A channel and a user can share the same integer. Always retain their kind.
local tl = require("luagram.tl")
local M = {}
local kinds = { peerUser = "user", peerChat = "chat", peerChannel = "channel" }

function M.key(p)
    return p.kind .. ":" .. p.id
end

function M.reference(raw)
    if not raw then return end
    local kind = kinds[raw._]
    if kind then return { kind = kind, id = tl.decimal(raw[kind .. "_id"]) } end
end

local function from_entity(entity)
    local kind = entity._:match("^([a-z]+)")
    local name = entity.title or ((entity.first_name or "") .. " " .. (entity.last_name or "")):match("^%s*(.-)%s*$")
    local p = {
        kind = kind, id = tl.decimal(entity.id), username = entity.username,
        title = name ~= "" and name or entity.username, self = entity.self,
        broadcast = entity.broadcast, forum = entity.forum, protected = entity.noforwards, minimal = entity.min,
        unavailable = entity.deleted or entity.deactivated or entity._:find("Forbidden") ~= nil,
    }
    -- "min" access hashes are only for the originating message context.
    if entity.access_hash and not entity.min then p.hash = tl.decimal(entity.access_hash) end
    return p
end

function M.index(result)
    local index = {}
    for _, list in ipairs({ result.users or {}, result.chats or {} }) do
        for _, entity in ipairs(list) do
            local p = from_entity(entity)
            index[M.key(p)] = p
        end
    end
    return index
end

function M.resolve(index, raw, fallback)
    local ref = M.reference(raw)
    if not ref then return fallback end
    local key = M.key(ref)
    if fallback and fallback.id and M.key(fallback) == key then
        local fresh = index[key]
        if not fresh then return fallback end
        if fresh.minimal then
            fresh.hash = fallback.hash
            fresh.protected = fresh.protected or fallback.protected
        end
        return fresh
    end
    return index[key] or ref
end

function M.input(p)
    assert(type(p) == "table" and not p.unavailable, "peer unavailable")
    if p.kind == "user" and p.self then return { _ = "inputPeerSelf" } end
    local id = tl.long(p.id)
    if p.kind == "chat" then return { _ = "inputPeerChat", chat_id = id } end
    assert(p.kind == "user" or p.kind == "channel", "invalid peer kind")
    local hash = tl.long(assert(p.hash, "missing full peer access hash"))
    if p.kind == "user" then
        return { _ = "inputPeerUser", user_id = id, access_hash = hash }
    end
    return { _ = "inputPeerChannel", channel_id = id, access_hash = hash }
end

function M.channel(p)
    local input = M.input(p)
    assert(input._ == "inputPeerChannel", "channel required")
    input._ = "inputChannel"
    return input
end

-- Telegram only offers portable message URLs for channels and supergroups.
-- Never invent a message URL for a private conversation or basic group.
function M.link(p, id)
    if not p or p.protected or math.type(id) ~= "integer" or id < 1 then return end
    local name = p.username
    if type(name) ~= "string" or not name:match("^[A-Za-z0-9_]+$") then name = nil end
    if p.kind == "channel" and p.id:match("^[1-9]%d*$") then
        return "https://t.me/" .. (name or ("c/" .. p.id)) .. "/" .. id, "message"
    end
    if p.kind == "user" and name then return "https://t.me/" .. name, "chat" end
end

return M
