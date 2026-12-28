-- Optional desktop backend. Requiring this Lua file never loads native code.
-- This uses TDLib's own database and sessions, separate from the Lua client.
local M = {}
local Client = {}
Client.__index = Client

function M.open(path)
    local open = require("luagram.tdjson")
    return open(path)
end

-- Supply an object with encode(value) and decode(json) for table-based calls.
-- Own a single receive loop for the entire process, even with many clients.
function M.new(api, codec)
    assert(type(codec.encode) == "function" and type(codec.decode) == "function", "JSON codec required")
    local client = setmetatable({ api = api, codec = codec, id = api.td_create_client_id() }, Client)
    client:send({ ["@type"] = "getOption", name = "version" })
    return client
end

function M.receive(api, codec, seconds)
    local raw = api.td_receive(seconds)
    if not raw then return nil, "timeout" end
    local ok, event = pcall(codec.decode, raw)
    if not ok or type(event) ~= "table" then return nil, "invalid_json" end
    return event
end

function Client:send(query)
    local ok, raw = pcall(self.codec.encode, query)
    assert(ok and type(raw) == "string", "TDLib JSON encoding failed")
    self.api.td_send(self.id, raw)
end

function Client:close()
    self:send({ ["@type"] = "close" })
end

-- Prompts belong to the host UI. Returning nil cancels a sensitive prompt.
local prompts = {
    authorizationStateWaitPhoneNumber = { "phone", "setAuthenticationPhoneNumber", "phone_number" },
    authorizationStateWaitCode = { "code", "checkAuthenticationCode", "code" },
    authorizationStateWaitPassword = { "password", "checkAuthenticationPassword", "password" },
    authorizationStateWaitEmailAddress = { "email", "setAuthenticationEmailAddress", "email_address" },
    authorizationStateWaitEmailCode = { "email_code", "checkAuthenticationEmailCode", "code" },
}

local function parameters(opts)
    local p = opts.parameters
    assert(type(p) == "table" and type(p.api_id) == "number" and p.api_id > 0 and
        type(p.api_hash) == "string" and #p.api_hash > 0, "Telegram app credentials required")
    assert(type(p.database_directory) == "string" and #p.database_directory > 0 and
        type(p.database_encryption_key) == "string" and #p.database_encryption_key > 0,
        "TDLib database directory and encryption key required")
    local q = { system_language_code = "en", device_model = "Desktop",
        system_version = "Linux", application_version = "LuaGram" }
    for k, v in pairs(p) do q[k] = v end
    q["@type"] = "setTdlibParameters"
    return q
end

-- Feed updates in receive order. The general send/receive API remains available
-- for additional Telegram states, retries and every other TDLib request.
function Client:authorize(event, opts)
    if event["@client_id"] ~= self.id then return "ignored" end
    if event["@type"] == "error" and event["@extra"] == "luagram.auth" then
        return nil, "authorization_error", event.code
    end
    if event["@type"] ~= "updateAuthorizationState" then return "ignored" end
    local state = event.authorization_state
    local kind = state["@type"]
    if kind == "authorizationStateReady" then return "ready" end
    if kind == "authorizationStateClosed" then return "closed" end
    if kind == "authorizationStateClosing" or kind == "authorizationStateLoggingOut" then
        return "closing"
    end

    local request
    if kind == "authorizationStateWaitTdlibParameters" then
        request = parameters(opts)
    elseif kind == "authorizationStateWaitPhoneNumber" and opts.show_qr then
        request = { ["@type"] = "requestQrCodeAuthentication" }
    elseif kind == "authorizationStateWaitOtherDeviceConfirmation" then
        if not opts.show_qr then return nil, "qr_display_required" end
        opts.show_qr(state.link)
        return "pending"
    elseif prompts[kind] then
        local name, method, field = table.unpack(prompts[kind])
        local value = opts.prompt and opts.prompt(name)
        if type(value) ~= "string" or #value == 0 then return nil, "cancelled" end
        if name == "email_code" then
            value = { ["@type"] = "emailAddressAuthenticationCode", code = value }
        end
        request = { ["@type"] = method, [field] = value }
    else
        return nil, "unsupported_authorization_state"
    end
    request["@extra"] = "luagram.auth"
    self:send(request)
    return "pending"
end

return M
