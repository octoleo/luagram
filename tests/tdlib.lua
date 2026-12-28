local td = require("luagram.tdlib")
assert(not package.loaded["luagram.tdjson"])

-- The host supplies a JSON codec. These doubles inspect every outgoing table
-- and route fake update objects without requiring a JSON dependency in CI.
local sent, event = {}, nil
local codec = {
    encode = function(query) sent[#sent + 1] = query return "{}" end,
    decode = function(raw) assert(raw == "{}") return event end,
}
local api = {
    td_create_client_id = function() return 7 end,
    td_send = function(id, raw) assert(id == 7 and raw == "{}") end,
    td_receive = function() if event then return "{}" end end,
}
local client = td.new(api, codec)
assert(client.id == 7 and sent[1]["@type"] == "getOption")
assert(select(2, td.receive(api, codec, 1)) == "timeout")
local opts = {
    parameters = {
        api_id = 42, api_hash = "test", database_directory = "fixture",
        database_encryption_key = "dGVzdA==",
    },
    prompt = function(name) return "test_" .. name end,
}
local function step(kind, options)
    event = { ["@type"] = "updateAuthorizationState", ["@client_id"] = 7,
        authorization_state = { ["@type"] = "authorizationState" .. kind, link = "fixture" } }
    return client:authorize(assert(td.receive(api, codec, 1)), options or opts)
end
local function sent_type() return sent[#sent]["@type"] end
assert(client:authorize({ ["@client_id"] = 8 }, opts) == "ignored")
assert(not pcall(step, "WaitTdlibParameters", {}))
assert(step("WaitTdlibParameters") == "pending" and sent_type() == "setTdlibParameters")
assert(sent[#sent].api_id == 42 and sent[#sent]["@extra"] == "luagram.auth")
assert(step("WaitPhoneNumber") == "pending" and sent_type() == "setAuthenticationPhoneNumber")
assert(sent[#sent].phone_number == "test_phone")
assert(step("WaitEmailAddress") == "pending" and sent_type() == "setAuthenticationEmailAddress")
assert(step("WaitEmailCode") == "pending" and sent_type() == "checkAuthenticationEmailCode")
assert(sent[#sent].code.code == "test_email_code")
assert(step("WaitCode") == "pending" and sent_type() == "checkAuthenticationCode")
assert(step("WaitPassword") == "pending" and sent[#sent].password == "test_password")
assert(step("Ready") == "ready")
client:close()
assert(sent_type() == "close" and step("Closing") == "closing" and step("Closed") == "closed")
assert(select(2, step("WaitCode", {})) == "cancelled")
assert(select(2, step("WaitRegistration")) == "unsupported_authorization_state")
local shown
opts.show_qr = function(uri) shown = uri end
assert(step("WaitPhoneNumber") == "pending" and sent_type() == "requestQrCodeAuthentication")
assert(step("WaitOtherDeviceConfirmation") == "pending" and shown == "fixture")
local _, reason, code = client:authorize({
    ["@type"] = "error", ["@extra"] = "luagram.auth", ["@client_id"] = 7, code = 401,
    message = "sensitive server detail",
}, opts)
assert(reason == "authorization_error" and code == 401)
api.td_receive = function() return "not json" end
assert(select(2, td.receive(api, codec, 0)) == "invalid_json")
assert(not package.loaded["luagram.tdjson"])

if os.getenv("LUAGRAM_TEST_TDJSON") == "1" then
    local root = assert(os.getenv("PWD"))
    assert(not pcall(td.open, "relative.so"))
    assert(not pcall(td.open, root .. "/missing.so"))
    assert(not pcall(td.open, root .. "/luagram/tdjson.so"))
    local native = td.open(root .. "/tests/tdjson_fixture.so")
    assert(native.td_create_client_id() == 7 and native.td_receive(0) == nil)
    native.td_send(7, '{"@type":"getMe"}')
    local reply = native.td_receive(0.25)
    assert(native.td_execute('{"@type":"getLogVerbosityLevel"}') == '{"@type":"ok"}')
    assert(reply == '{"@type":"user","@client_id":7}') -- storage copied
    assert(native.td_receive(0.25) == nil)
    assert(not pcall(native.td_send, 0, "{}"))
    assert(not pcall(native.td_send, 1, 12))
    assert(not pcall(native.td_execute, "{}\0{}"))
    assert(not pcall(native.td_send, 1, ""))
    assert(not pcall(native.td_receive, -1))
    assert(not pcall(native.td_receive, math.huge))
    assert(not pcall(native.td_receive, 0 / 0))
    print("TDLib native ABI fixture passed")
end
print("TDLib authorization checks passed")
