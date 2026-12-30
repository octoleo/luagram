local fixture = require("tests.support")
local tl = require("luagram.tl")
local peers = require("luagram.peers")
local session = require("luagram.session")
local t = fixture()
local c = t.client
assert(c.version == require("luagram").VERSION)
assert(require("luagram").new(t.io, t.session, { transport = c.transport, version = "my-app" }).version == "my-app")
local bytes = session.encode(t.session)
assert(#bytes == 266 and session.decode(bytes).test)
t.session.salt = "12345678"
assert(session.decode(session.encode(t.session)).salt == t.session.salt)
for _, bad in ipairs({ "", bytes:sub(2), bytes .. "x", bytes:sub(1, 8) .. "\6" .. bytes:sub(10),
    bytes:sub(1, 9) .. "\2" .. bytes:sub(11), "bad!" .. bytes:sub(5) }) do
    assert(select(2, session.decode(bad)) == "invalid_session")
end

local state = { _ = "updates.state", pts = 99, qts = 0, date = 1000, seq = 4, unread_count = 8 }
c:unread(t:expect("updates.getState", state))
assert(t:ok() == 8)
c.transport.needs_init = true
t.invalid = true
c:unread(t:expect("updates.getState"))
assert(t.error == "invalid_tl_reply")
t.invalid, t.failure = false, "FLOOD_WAIT_90"
local calls = t.calls
c:unread(t:expect("updates.getState"))
assert(t.error == t.failure and t.code == 400 and t.calls == calls + 1)
t.failure = nil

local id, hash = tl.long("4294967301"), tl.long("-9223372036854775807")
local pu, pc = { _ = "peerUser", user_id = id }, { _ = "peerChannel", channel_id = id }
local function dialog(peer, pinned)
    return { _ = "dialog", peer = peer, pinned = pinned, top_message = 10, read_inbox_max_id = 8,
        read_outbox_max_id = 0, unread_count = 2, unread_mentions_count = 0, unread_reactions_count = 0, unread_poll_votes_count = 0,
        notify_settings = { _ = "peerNotifySettings" } }
end
local user = { _ = "user", id = id, username = "someone", access_hash = hash, first_name = "Ada" }
local channel = { _ = "channel", id = id, title = "Feed", access_hash = hash, broadcast = true,
    photo = { _ = "chatPhotoEmpty" }, date = 1 }
local raw = { _ = "message", id = 10, peer_id = pc, from_id = pu, date = 55, message = "Hi ☀️",
    media = { _ = "messageMediaDocument", voice = true } }
local result = { _ = "messages.dialogsSlice", count = 20, dialogs = { dialog(pu, true), dialog(pc) },
    users = { user }, chats = { channel }, messages = { raw } }
c:dialogs({}, t:expect("messages.getDialogs", result))
local page = t:ok()
local u, p = page.items[1].peer, page.items[2].peer
assert(u.title == "Ada" and p.title == "Feed" and u.id == p.id and p.hash == "-9223372036854775807")
assert(page.next_page.date == 55)
result.dialogs = { dialog(pu, true) }
c:dialogs({ cursor = page.next_page }, t:expect("messages.getDialogs", result))
assert(t.query.offset_peer.channel_id == id and t.query.exclude_pinned)
c:dialogs({ cursor = t:ok().next_page }, t:expect("messages.getDialogs", result))
assert(t.query.offset_peer._ == "inputPeerEmpty" and t.query.exclude_pinned)
local history = { _ = "messages.messages", messages = { raw }, chats = { channel }, users = { user }, topics = {} }
c:history(p, {}, t:expect("messages.getHistory", history))
local msg = t:ok().items[1]
assert(msg.from.title == "Ada" and msg.text == "Hi ☀️" and msg.kind == "voice")
assert(msg.link == "https://t.me/c/4294967301/10" and msg.link_target == "message")
p.username = "public_feed"
assert(peers.link(p, 10) == "https://t.me/public_feed/10")
assert(select(2, peers.link(u, 10)) == "chat")
assert(not peers.link({ kind = "chat", id = "1" }, 10))
assert(not peers.link({ kind = "user", username = "invalid?x=2" }, 10))
channel.noforwards = true
c:history(p, {}, t:expect("messages.getHistory", history))
assert(t:ok().items[1].protected and not t.result.items[1].link)
channel.noforwards = nil
raw.noforwards = true
c:history(p, { before = 9, search = "Hi" }, t:expect("messages.search", history))
assert(not t:ok().items[1].link and t.query.offset_id == 9)
c:history(p, { thread = 3 }, t:expect("messages.getReplies", history))
assert(t:ok().before == 10 and t.query.msg_id == 3)

local sent = { _ = "updateShortSentMessage", id = 14, pts = 3, pts_count = 1, date = 56 }
local random_id = c:new_id()
c:send(u, "OK", { random_id = random_id, reply_to = 10 }, t:expect("messages.sendMessage", sent))
assert(t:ok().id == 14 and t.query.reply_to.reply_to_msg_id == 10 and t.query.random_id == tl.long(random_id))
assert(not pcall(c.send, c, p, " ", {}, function() end))
assert(not pcall(c.send, c, p, "\xff", {}, function() end))
assert(not pcall(peers.input, { kind = "channel", id = "1" }))
local group = { kind = "channel", id = "998", hash = "-123", forum = true }
for _, pair in ipairs({ {1, 2}, {3, 3}, {3, 7, 3} }) do
    c:send(group, "reply", { thread = pair[1], reply_to = pair[2] }, t:expect("messages.sendMessage", sent))
    assert(t.query.reply_to.top_msg_id == pair[3])
end
c:typing(u, true, t:expect("messages.setTyping", false))
assert(t:ok() == false)
c:read(p, 11, t:expect("channels.readHistory", true))
assert(t:ok() and t.query.max_id == 11)
c:read_thread(group, 4, 11, t:expect("messages.readDiscussion", true))
assert(t:ok() and t.query.msg_id == 4)
c:read(u, 10, t:expect("messages.readHistory", { _ = "messages.affectedMessages", pts = 12, pts_count = 1 }))
assert(t:ok().pts == 12)

local forward = { _ = "message", peer_id = { _ = "peerChannel", channel_id = tl.long("998") },
    id = 6, date = 50, message = "root" }
local linked = { _ = "channel", id = tl.long("998"), access_hash = tl.long("-123"), megagroup = true,
    date = 1, photo = { _ = "chatPhotoEmpty" }, title = "Discussion" }
local thread = { _ = "messages.discussionMessage", messages = { raw, forward }, unread_count = 0,
    chats = { linked, channel }, users = {} }
c:discussion(p, 10, t:expect("messages.getDiscussionMessage", thread))
assert(t:ok().peer.id == "998" and t.result.reply_to == 6)

local sync = c:sync()
sync:state(t:expect("updates.getState", state))
assert(t:ok().pts == 99)
sync:account(state, t:expect("updates.getDifference", { _ = "updates.differenceEmpty", seq = 5, date = 1001 }))
assert(t:ok().cursor.date == 1001 and state.date == 1000)
sync:account(state, t:expect("updates.getDifference", { _ = "updates.differenceSlice", new_messages = { raw },
    new_encrypted_messages = {}, other_updates = {}, chats = {}, users = {}, intermediate_state = state }))
assert(t:ok().more and t.result.changes.new_messages[1].id == 10)
sync:account(state, t:expect("updates.getDifference", { _ = "updates.differenceTooLong", pts = 8000 }))
assert(t.error == "resync_required")
sync:channel(p, 100, t:expect("updates.getChannelDifference", { _ = "updates.channelDifferenceEmpty",
    final = true, pts = 101, timeout = 30 }))
assert(not t:ok().more and t.result.cursor == 101)
sync:channel(p, 110, t:expect("updates.getChannelDifference", { _ = "updates.channelDifferenceEmpty", pts = 109 }))
assert(t.error == "invalid_cursor")

local sponsors = c:sponsors()
sponsors:list(p, t:expect("messages.getSponsoredMessages", { _ = "messages.sponsoredMessagesEmpty" }))
assert(t:ok()._ == "messages.sponsoredMessagesEmpty")
sponsors:view({ random_id = "ad" }, t:expect("messages.viewSponsoredMessage", true))
sponsors:click({ random_id = "ad" }, t:expect("messages.clickSponsoredMessage", true))
local auth = c:auth(("a"):rep(32))
auth:qr(t:expect("auth.exportLoginToken", { _ = "auth.loginToken", expires = 123, token = "\xfb\xff" }))
assert(t:ok().url == "tg://login?token=-_8")
auth:import_qr({ dc = 2, token = "one-use" }, t:expect("auth.importLoginToken",
    { _ = "auth.loginTokenSuccess", authorization = { _ = "auth.authorization", user = user } }))
assert(t:ok().authorization.user.id == id)
auth:code("+12025550123", t:expect("auth.sendCode", { _ = "auth.sentCode",
    type = { _ = "auth.sentCodeTypeApp", length = 5 }, phone_code_hash = "test" }))
assert(t:ok().phone_code_hash == "test")
auth:sign_in("+12025550123", "test", "00123", t:expect("auth.signIn", { _ = "auth.authorization", user = user }))
assert(t.query.phone_code == "00123" and t:ok().user.id == id)
c:logout(t:expect("auth.logOut", { _ = "auth.loggedOut" }))
assert(t:ok()._ == "auth.loggedOut")
print("Client, authorization, peers, sponsorship and sync passed")
