-- Fetch one bounded page per call. Never write a cursor before the caller
-- commits the corresponding changes. Account and channel pts are independent.
local peers = require("luagram.peers")
local Sync = {}
Sync.__index = Sync

function Sync:state(callback)
    return self.client:request({ _ = "updates.getState" }, callback)
end

local function account_page(previous, result)
    local tag = result._
    if tag == "updates.differenceTooLong" then return nil, "resync_required" end
    local next_state = result.state or result.intermediate_state
    if tag == "updates.differenceEmpty" then
        next_state = { pts = previous.pts, qts = previous.qts, date = result.date, seq = result.seq }
    end
    if not next_state or next_state.pts < previous.pts or next_state.qts < previous.qts then
        return nil, "invalid_cursor"
    end
    return { cursor = next_state, more = tag == "updates.differenceSlice", changes = result }
end

function Sync:account(cursor, callback)
    local query = { _ = "updates.getDifference", pts = cursor.pts, qts = cursor.qts,
        date = cursor.date, pts_limit = 20, qts_limit = 20, pts_total_limit = 1000 }
    return self.client:request(query, callback, function(result)
        return account_page(cursor, result)
    end)
end

function Sync:channel(peer, pts, callback)
    return self.client:request({
        _ = "updates.getChannelDifference", channel = peers.channel(peer),
        filter = { _ = "channelMessagesFilterEmpty" }, pts = pts, limit = 20,
    }, callback, function(result)
        if result._ == "updates.channelDifferenceTooLong" then return nil, "resync_required" end
        if not result.pts or result.pts < pts then return nil, "invalid_cursor" end
        return { cursor = result.pts, more = not result.final,
            retry_after = result.timeout, changes = result }
    end)
end

function Sync.new(client)
    return setmetatable({ client = client }, Sync)
end

return Sync
