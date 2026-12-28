-- Keep the Telegram-provided text, buttons, disclosure and timing metadata.
-- The UI must never report a view/click merely because it fetched a message.
local peers = require("luagram.peers")
local Sponsors = {}
Sponsors.__index = Sponsors

function Sponsors:list(peer, callback)
    return self.client:request({ _ = "messages.getSponsoredMessages", peer = peers.input(peer) }, callback)
end

function Sponsors:view(item, callback)
    return self.client:request({ _ = "messages.viewSponsoredMessage", random_id = item.random_id }, callback)
end

function Sponsors:click(item, callback)
    return self.client:request({ _ = "messages.clickSponsoredMessage", random_id = item.random_id }, callback)
end

function Sponsors:report(item, option, callback)
    return self.client:request({ _ = "messages.reportSponsoredMessage",
        random_id = item.random_id, option = option or "" }, callback)
end

function Sponsors.new(client)
    return setmetatable({ client = client }, Sponsors)
end

return Sponsors
