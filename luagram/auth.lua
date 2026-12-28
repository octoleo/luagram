-- User authorization is distinct from MTProto transport key establishment.
-- The API hash lives only in this foreground flow, never in session.encode().
local Auth = {}
Auth.__index = Auth
local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"

local function base64url(bytes)
    local out, bits, buf = {}, 0, 0
    for i = 1, #bytes do
        buf, bits = (buf << 8) | bytes:byte(i), bits + 8
        while bits >= 6 do
            bits = bits - 6
            local pos = ((buf >> bits) & 63) + 1
            out[#out + 1] = alphabet:sub(pos, pos)
        end
    end
    if bits > 0 then
        local pos = ((buf << (6 - bits)) & 63) + 1
        out[#out + 1] = alphabet:sub(pos, pos)
    end
    return table.concat(out)
end

local function login_token(value)
    if value._ == "auth.loginToken" then
        return { url = "tg://login?token=" .. base64url(value.token), expires = value.expires }
    end
    if value._ == "auth.loginTokenSuccess" then return { authorization = value.authorization } end
    if value._ == "auth.loginTokenMigrateTo" then return { dc = value.dc_id, token = value.token } end
    return nil, "unexpected_login_result"
end

function Auth:qr(callback)
    return self.client:request({ _ = "auth.exportLoginToken", api_id = self.client.api_id,
        api_hash = self.hash, except_ids = {} }, callback, login_token)
end

function Auth:import_qr(migration, callback)
    assert(migration.dc == self.client.dc, "wrong login DC")
    return self.client:request({ _ = "auth.importLoginToken", token = migration.token }, callback, login_token)
end

function Auth:code(phone, callback)
    assert(phone:match("^%+[1-9]%d+$") and #phone <= 16, "international phone number required")
    return self.client:request({ _ = "auth.sendCode", phone_number = phone, api_id = self.client.api_id,
        api_hash = self.hash, settings = { _ = "codeSettings" } }, callback)
end

function Auth:sign_in(phone, phone_code_hash, code, callback)
    assert(type(code) == "string" and #code > 0, "missing code")
    return self.client:request({ _ = "auth.signIn", phone_number = phone,
        phone_code_hash = phone_code_hash, phone_code = code }, callback)
end

-- Delegate SRP to an established host implementation. No password enters
-- this interface. The proof function gets fresh Telegram parameters.
function Auth:password(proof, callback)
    return self.client:request({ _ = "account.getPassword" }, function(params, err, code)
        if not params then return callback(nil, err, code) end
        local ok, check = pcall(proof, params)
        if not ok or type(check) ~= "table" or check._ ~= "inputCheckPasswordSRP" then
            return callback(nil, "srp_failed")
        end
        return self.client:request({ _ = "auth.checkPassword", password = check }, callback)
    end)
end

function Auth.new(client, hash)
    assert(type(hash) == "string" and #hash == 32 and hash:match("^%x+$"), "invalid Telegram API hash")
    return setmetatable({ client = client, hash = hash }, Auth)
end

return Auth
