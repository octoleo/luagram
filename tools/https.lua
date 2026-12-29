-- A public MTProto round trip. No login, account credentials or key creation.
-- Only check framing, the response constructor and the echoed random nonce.
local host = require("luagram.linux").new()
local mtproto = require("luagram.mtproto")

local function check(url)
    local nonce = host.random(16)
    local fraction = (string.unpack("<I4", host.random(4)) & 0x7ffffffc) | 4
    local request = string.rep("\0", 8) ..
        string.pack("<I4I4I4I4", fraction, host.now(), 20, 0xbe7e8ef1) .. nonce
    local ok, reason
    host.post(url, request, function(data, err)
        if not data then
            reason = err
            return
        end
        if #data >= 56 and data:sub(1, 8) == string.rep("\0", 8) then
            local size, tag = string.unpack("<I4I4", data, 17)
            ok = size >= 36 and size <= #data - 20 and tag == 0x05162463
                and data:sub(25, 40) == nonce
        end
        reason = "invalid_response"
    end)
    print((ok and "PASS  " or "FAIL  ") .. url .. " " .. (ok and "MTProto response" or reason))
    return ok
end

local dc = arg[1] or "2"
if not dc:match("^[1-5]$") then
    io.stderr:write("Expected one Telegram data center number from 1 through 5.\n")
    os.exit(2)
end
local url = mtproto.endpoint(tonumber(dc))
if arg[2] == "compare" then check((url:gsub("apiw1$", "api"))) end
if not check(url) then os.exit(1) end
