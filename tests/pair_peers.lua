-- Fixtures cross the real TL codec. No Telegram account is required.
local pair = require("examples.pair_peers")
local tl = require("luagram.tl")
local fixture = require("tests.support")

local sessions = {}
local function session(respond)
    local t = fixture()
    sessions[t.client] = { t = t, respond = respond }
    return t.client
end

local function call(client, method, query)
    local s = sessions[client]
    local rpc = method == "dialogs" and "messages.getDialogs" or query._
    client[method](client, query, s.t:expect(rpc, s.respond))
    return s.t:ok()
end

local function rejects(reason, fn, ...)
    local ok, err = pcall(fn, ...)
    assert(not ok and err == reason, tostring(err))
end

local function dialogs(entities, more)
    local page = { _ = more and "messages.dialogsSlice" or "messages.dialogs",
        count = more and 100 or nil, dialogs = {}, messages = {}, chats = {}, users = {} }
    for i, entity in ipairs(entities) do
        local user = entity._ == "user"
        local list = user and page.users or page.chats
        list[#list+1] = entity
        local peer = user and { _ = "peerUser", user_id = entity.id }
            or { _ = "peerChannel", channel_id = entity.id }
        page.dialogs[i] = { _ = "dialog", peer = peer, top_message = i,
            read_inbox_max_id = 0, read_outbox_max_id = 0, unread_count = 0,
            unread_mentions_count = 0, unread_reactions_count = 0, unread_poll_votes_count = 0,
            notify_settings = { _ = "peerNotifySettings" } }
        page.messages[i] = { _ = "message", peer_id = peer, date = 200, id = i, message = "fixture" }
    end
    return page
end

local group_id, channel_id = "4294967315", "8589934603"
local function channel(id, hash)
    return { _ = "channel", id = tl.long(id), title = "test", date = 1,
        photo = { _ = "chatPhotoEmpty" }, access_hash = tl.long(hash),
        broadcast = id == channel_id, megagroup = id == group_id }
end

-- A collision with a channel ID and a min user cannot satisfy a user lookup.
local other = { _ = "user", id = tl.long(group_id), self = true, access_hash = tl.long("111") }
local full = { _ = "user", id = other.id, access_hash = tl.long("-7123494521") }
local minimal = { _ = "user", id = other.id, min = true, access_hash = tl.long("222") }
local archived = session(function(q)
    assert(q._ == "messages.getDialogs" and q.limit == 12)
    if q.folder_id == 0 then return dialogs({minimal, channel(group_id, "333")}) end
    assert(q.folder_id == 1)
    return dialogs({full})
end)
local resolved = pair.resolve(archived, call, other)
assert(resolved.kind == "user" and resolved.id == group_id and resolved.hash == "-7123494521")

-- Bound pagination even if the server keeps offering more pages.
local pages = 0
local contacts = session(function(q)
    if q._ == "messages.getDialogs" then
        assert(q.folder_id == pages // 2 and q.offset_id == pages % 2)
        pages = pages + 1
        return dialogs({channel(group_id, "33")}, true)
    end
    assert(q._ == "contacts.getContacts" and q.hash == tl.long("0"))
    return { _ = "contacts.contacts", contacts = {}, saved_count = 0, users = { full } }
end)
assert(pair.resolve(contacts, call, other).hash == "-7123494521" and pages == 4)

other.username = "example"
local function username(target, entity)
    return session(function(q)
        if q._ == "messages.getDialogs" then return dialogs({}) end
        assert(q._ == "contacts.resolveUsername" and q.username == "example")
        return { _ = "contacts.resolvedPeer", peer = target, users = { entity }, chats = {} }
    end)
end
local correct = { _ = "peerUser", user_id = other.id }
assert(pair.resolve(username(correct, full), call, other).hash == "-7123494521")
for _, entity in ipairs({minimal, other, { _ = "user", id = other.id, deleted = true, access_hash = full.access_hash },
    { _ = "user", id = other.id, access_hash = tl.long("0") }}) do
    rejects("pair_peer_unavailable", pair.resolve, username(correct, entity), call, other)
end
for _, target in ipairs({{ _ = "peerChannel", channel_id = other.id },
    { _ = "peerUser", user_id = tl.long("9") }}) do
    rejects("pair_peer_unavailable", pair.resolve, username(target, full), call, other)
end

-- Each login receives a different access hash. Return the chats out of order.
local function account(admin, fault)
    local hash = admin and "101" or "202"
    local group, feed = channel(group_id, hash), channel(channel_id, hash)
    local rights = { _ = "chatAdminRights", post_messages = true }
    if admin then group.creator, feed.admin_rights = true, rights end
    if fault == "left" then group.left = true end
    if fault == "public" then feed.username = "public" end
    if fault == "alias" then feed.usernames = {{ _ = "username", username = "public", active = true }} end
    if fault == "type" then group.broadcast, group.megagroup = true, nil end
    if fault == "privilege" then group.admin_rights = rights end
    return session(function(q)
        if q._ == "messages.getDialogs" then return dialogs({group, feed}) end
        if q._ == "channels.getChannels" then
            assert(#q.id == 2 and q.id[1].channel_id == group.id and q.id[2].channel_id == feed.id)
            for _, ref in ipairs(q.id) do assert(ref.access_hash == tl.long(hash)) end
            return { _ = "messages.chats", chats = {feed, fault == "duplicate" and feed or group} }
        end
        assert(q._ == "channels.getParticipant" and q.participant._ == "inputPeerSelf")
        assert(q.channel.access_hash == tl.long(hash))
        local member = { _ = "channelParticipantSelf", user_id = tl.long("99"), inviter_id = other.id, date = 8 }
        if admin or fault == "role" then
            member = { _ = "channelParticipantCreator", user_id = other.id, admin_rights = rights }
            if q.channel.channel_id == feed.id then
                member._, member.promoted_by, member.date = "channelParticipantAdmin", tl.long("98"), 9
            end
        end
        return { _ = "channels.channelParticipant", participant = member, users = {}, chats = {} }
    end)
end
assert(pair.roles(account(true), account(false), call, group_id, channel_id))
for _, fault in ipairs({"left", "public", "alias", "type", "privilege", "role", "duplicate"}) do
    rejects("pair_role_mismatch", pair.roles, account(true), account(false, fault), call, group_id, channel_id)
end
for _, bad in ipairs({"0", "-100123", "123e4", "9223372036854775808", channel_id}) do
    rejects("pair_role_mismatch", pair.roles, nil, nil, call, bad, channel_id)
end
rejects("pair_role_mismatch", pair.roles, nil, nil, call, group_id, nil)
rejects("pair_role_mismatch", pair.roles, nil, nil, call, nil, channel_id)
print("Two-account identity, access hash isolation and private role checks passed")
