-- Interactive desktop test. See docs/tdlib.md for the local setup.
local td = require("luagram.tdlib")
local json = require("cjson.safe")

local function setting(name)
    local value = os.getenv(name)
    assert(value and value ~= "", "Missing " .. name)
    return value
end

local id = math.tointeger(setting("TELEGRAM_API_ID"))
assert(id and id > 0 and id <= 0x7fffffff, "Invalid TELEGRAM_API_ID")
local options = {
    parameters = {
        api_id = id,
        api_hash = setting("TELEGRAM_API_HASH"),
        database_directory = setting("LUAGRAM_TD_DATABASE"),
        database_encryption_key = setting("LUAGRAM_TD_DATABASE_KEY"),
    },
    prompt = function(field)
        -- field is a fixed label from the adapter. No user data goes into argv.
        local pipe = io.popen("systemd-ask-password 'Telegram " .. field .. "'")
        if not pipe then return nil end
        local answer = pipe:read("l")
        if pipe:close() then return answer end
    end,
}
local api = td.open()
local client = td.new(api, json)
local closing, success = false, false
local deadline = os.time() + 300
local function close()
    if not closing then
        closing = true
        deadline = os.time() + 15
        client:close()
    end
end
while true do
    if os.time() >= deadline then
        assert(not closing, "Timed out waiting for TDLib to close")
        close()
    end
    local event, reason = td.receive(api, json, 5)
    if event and event["@client_id"] == client.id then
        if event["@type"] == "updateAuthorizationState"
            and event.authorization_state["@type"] == "authorizationStateClosed" then
            break
        end
        if not closing then
            local status = client:authorize(event, options)
            if not status or event["@type"] == "error" then
                close()
            elseif status == "ready" then
                client:send({ ["@type"] = "getMe", ["@extra"] = "profile" })
            elseif event["@extra"] == "profile" then
                success = event["@type"] == "user"
                close()
            end
        end
    elseif reason ~= "timeout" then
        close()
    end
end
assert(success, "Sign-in or profile check failed")
print("TDLib account verified and client closed")
