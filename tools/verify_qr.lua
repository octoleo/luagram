-- Opt-in Linux integration check. Only a fresh, unauthorised key and the
-- publisher registration are used. Discard the single-use token in memory.
-- stdin: decimal application ID and hexadecimal API hash on separate lines.
local stage = "registration"
local function verify()
    local id, hash = io.read("l", "l")
    assert(id and id:match("^[1-9]%d*$") and hash and #hash == 32 and hash:match("^%x+$"))
    local adapter = require("luagram.linux").new()
    local key
    stage = "key exchange"
    require("luagram.authorize").create(adapter, 2, tonumber(id), function(result) key = result end)
    assert(key and key.dc == 2 and not key.test and #key.auth_key == 256)
    stage = "QR export"
    local client = require("luagram").new(adapter, key, {device="LuaGram integration test"})
    local issued = false
    client:auth(hash):qr(function(token)
        issued = token and token.url and token.url:match("^tg://login%?token=[%w_%-]+$") ~= nil
            and token.expires > adapter.now() + key.time_offset
    end)
    assert(issued)
end
if not pcall(verify) then
    io.stderr:write("FAIL  Telegram ", stage, "\n")
    os.exit(1)
end
print("PASS  Fresh production key and unexpired Telegram QR token (discarded)")
