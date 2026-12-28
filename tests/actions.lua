local t = require("tests.support")()
local user = { kind = "user", id = "12", hash = "99" }
local channel = { kind = "channel", id = "12", hash = "-44" }
local item = { id = 1, peer = user }
local changed = { _ = "updatesTooLong" }
local affected = { _ = "messages.affectedMessages", pts = 1, pts_count = 1 }
local actions = t.client:actions()
actions:edit(item, "Edited", t:expect("messages.editMessage", changed))
assert(t:ok() and t.query.message == "Edited")
actions:react(item, "👍", t:expect("messages.sendReaction", changed))
assert(t:ok() and t.query.reaction[1].emoticon == "👍")
actions:react(item, nil, t:expect("messages.sendReaction", changed))
assert(t:ok() and t.query.reaction == nil)
actions:forward(item, channel, {}, t:expect("messages.forwardMessages", changed))
assert(t:ok() and #t.query.random_id == 1 and t.query.id[1] == 1)
item.protected = true
local calls = t.calls
actions:forward(item, channel, {}, t:expect("messages.forwardMessages", changed))
assert(t.error == "protected_message" and t.calls == calls)
actions:delete(item, "self", t:expect("messages.deleteMessages", affected))
assert(t:ok() and not t.query.revoke)
item.peer = channel
actions:delete(item, "self", t:expect("channels.deleteMessages", affected))
assert(t.error == "unsupported_scope")
actions:delete(item, "everyone", t:expect("channels.deleteMessages", affected))
assert(t:ok() and t.query.channel._ == "inputChannel")
print("Edit, reaction, forwarding and deletion scope checks passed")
