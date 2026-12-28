-- Optional local smoke test. Never configure a database or attempt sign-in.
-- Run in a separate process so this test owns the entire receive queue.
local td = require("luagram.tdlib")
local json = require("cjson.safe")
local api = td.open(os.getenv("LUAGRAM_TDJSON"))

local version = assert(json.decode(assert(api.td_execute('{"@type":"getOption","name":"version"}'))))
assert(version["@type"] == "optionValueString" and type(version.value) == "string"
    and version.value:match("^%d+%.%d+%.%d+"), "unexpected TDLib version response")

-- The constructor sends getOption asynchronously to start this client.
local client = td.new(api, json)
local function await(match)
    local deadline = os.time() + 10
    repeat
        local event, reason = td.receive(api, json, 0.25)
        if event then
            assert(event["@client_id"] == client.id, "unexpected TDLib client")
            if match(event) then return true end
        elseif reason ~= "timeout" then
            return false
        end
    until os.time() >= deadline
    return false
end

local got_version = await(function(event)
    return event["@type"] == "optionValueString" and event.value == version.value
end)
client:close()
local closed = await(function(event)
    return event["@type"] == "updateAuthorizationState"
        and event.authorization_state["@type"] == "authorizationStateClosed"
end)
assert(closed, "TDLib did not close cleanly")
assert(got_version, "TDLib async version check failed")
print("TDLib " .. version.value .. " version and close checks passed")
