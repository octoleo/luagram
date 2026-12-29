-- Read-only peer discovery for two dedicated Telegram test sessions.
-- Access hashes belong to the session that resolved them. Only an exact
-- match on peer kind and ID may be used by the separate messaging tests.
local peers = require("luagram.peers")
local tl = require("luagram.tl")
local M = {}

local function usable(peer)
    return peer and peer.hash and peer.hash ~= "0" and not peer.self
        and not peer.minimal and not peer.unavailable
end

-- Keep requests and reply sizes small, even when an account has many chats.
-- Telegram uses folder 0 for the main list and folder 1 for the archive.
local function recent(client, call, kind, ids)
    local found = {}
    for folder = 0, 1 do
        local cursor
        for _ = 1, 2 do
            local page = call(client, "dialogs", { folder = folder, limit = 12, cursor = cursor })
            for _, item in ipairs(page.items) do
                local peer = item.peer
                if peer.kind == kind and ids[peer.id] and usable(peer) then
                    found[peer.id] = peer
                    ids[peer.id] = nil
                    if not next(ids) then return found end
                end
            end
            cursor = page.next_page
            if not cursor then break end
        end
    end
    return found
end

function M.resolve(client, call, other)
    local id = tl.decimal(other.id)
    local peer = recent(client, call, "user", { [id] = true })[id]
    if peer then return peer end

    local result
    if other.username and other.username ~= "" then
        result = call(client, "request", { _ = "contacts.resolveUsername", username = other.username })
        -- A username can change owners. Verify the resolved target even when
        -- the response happens to contain the expected user elsewhere.
        if result.peer._ ~= "peerUser" or result.peer.user_id ~= other.id then
            error("pair_peer_unavailable", 0)
        end
    else
        result = call(client, "request", { _ = "contacts.getContacts", hash = tl.long("0") })
    end
    peer = peers.index(result)["user:" .. id]
    if not usable(peer) then error("pair_peer_unavailable", 0) end
    return peer
end

local function require_role(ok)
    if not ok then error("pair_role_mismatch", 0) end
end

local function check_space(client, call, channel, group, admin)
    require_role(channel._ == "channel" and not channel.left and not channel.min)
    require_role(not channel.username and not channel.has_geo and not channel.gigagroup and not channel.monoforum)
    for _, alias in ipairs(channel.usernames or {}) do require_role(not alias.active) end
    if group then
        require_role(channel.megagroup and not channel.broadcast)
    else
        require_role(channel.broadcast and not channel.megagroup)
    end
    local privileged = channel.creator or channel.admin_rights ~= nil
    require_role(privileged == admin and not channel.banned_rights)

    -- Verify the signed-in user's active membership, without fetching the
    -- member list, inviting anyone, creating a chat or changing permissions.
    local result = call(client, "request", {
        _ = "channels.getParticipant",
        channel = { _ = "inputChannel", channel_id = channel.id, access_hash = channel.access_hash },
        participant = { _ = "inputPeerSelf" },
    })
    local role = result.participant._
    if admin then
        require_role(role == "channelParticipantCreator" or role == "channelParticipantAdmin")
    else
        require_role(role == "channelParticipant" or role == "channelParticipantSelf")
    end
end

local function check_account(client, call, group_id, channel_id, admin)
    local ids = { [group_id] = true, [channel_id] = true }
    local found = recent(client, call, "channel", ids)
    require_role(not next(ids))
    local result = call(client, "request", {
        _ = "channels.getChannels",
        id = { peers.channel(found[group_id]), peers.channel(found[channel_id]) },
    })
    -- Never infer type or role from the order of chats returned by Telegram.
    local expected = { [group_id] = true, [channel_id] = true }
    for _, channel in ipairs(result.chats) do
        local id = tl.decimal(channel.id)
        require_role(expected[id] and channel.access_hash)
        check_space(client, call, channel, id == group_id, admin)
        expected[id] = nil
    end
    require_role(not next(expected))
end

local function valid_id(id)
    return type(id) == "string" and id:match("^[1-9]%d*$") and pcall(tl.long, id)
end

function M.roles(a, b, call, group_id, channel_id)
    require_role(group_id ~= channel_id and valid_id(group_id) and valid_id(channel_id))
    check_account(a, call, group_id, channel_id, true)
    check_account(b, call, group_id, channel_id, false)
    return true
end

return M
