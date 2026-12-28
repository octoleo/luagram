-- Dedicated session interchange between the login helper and the client.
-- This format is sensitive plaintext. Encryption belongs to the host's vault.
local M = {}
local magic = "LG01"

function M.validate(s)
    assert(type(s) == "table", "expected a session")
    assert(math.type(s.api_id) == "integer" and s.api_id > 0 and s.api_id <= 0x7fffffff,
        "invalid Telegram API ID")
    assert(math.type(s.dc) == "integer" and s.dc >= 1 and s.dc <= 5, "invalid data center")
    assert(s.test == nil or type(s.test) == "boolean", "invalid network")
    assert(type(s.auth_key) == "string" and #s.auth_key == 256, "invalid authorization key")
    assert(s.salt == nil or (type(s.salt) == "string" and #s.salt == 8), "invalid salt")
    return s
end

function M.encode(s)
    M.validate(s)
    return magic .. string.pack("<i4BB", s.api_id, s.dc, s.test and 1 or 0)
        .. s.auth_key .. (s.salt or "")
end

function M.decode(bytes)
    if type(bytes) ~= "string" or (#bytes ~= 266 and #bytes ~= 274)
        or bytes:sub(1, 4) ~= magic then
        return nil, "invalid_session"
    end
    local api_id, dc, test = string.unpack("<i4BB", bytes, 5)
    local s = { api_id = api_id, dc = dc, test = test == 1,
        auth_key = bytes:sub(11, 266), salt = #bytes == 274 and bytes:sub(267) or nil }
    if test > 1 or not pcall(M.validate, s) then return nil, "invalid_session" end
    return s
end

return M
