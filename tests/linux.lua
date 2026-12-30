local io = require("luagram.linux").new()
local function hex(s)
    return (s:gsub("..", function(p) return string.char(tonumber(p, 16)) end))
end

-- Exercise the same independent wire fixture with real OpenSSL digests and AES.
dofile("tests/mtproto.lua")(io)
assert(math.type(io.now()) == "integer" and io.now() > 0)
assert(#io.random(1) == 1 and #io.random(1024) == 1024)
assert(not pcall(io.random, 0) and not pcall(io.random, 1025))

-- Repeat the full SRP vector using OpenSSL, including binary salts.
assert(loadfile("tests/srp.lua"))(io)
local ph1 = ("\0"):rep(32)
assert(not pcall(io.pbkdf2_sha512, "short", "salt", 100000))
assert(not pcall(io.pbkdf2_sha512, ph1, "", 100000))
assert(not pcall(io.pbkdf2_sha512, ph1, ("s"):rep(257), 100000))
assert(not pcall(io.pbkdf2_sha512, ph1, "salt", 99999))

local text = "LuaGram\0live test\n"
assert(io.sha1(text) == hex("2c241b5309e6ea8e134f96359be8f1a411f49818"))
assert(io.sha256(text) == hex("87f8e43cb0bb54933504b21a3417defdf889f687c61c0b248999db0a7a77171a"))
assert(io.md5(text) == hex("c8c3607ab95cb94be862c31a1f8549c8"))
local a, b = io.md5_new(), io.md5_new()
assert(a(text:sub(1,7)) and b("") and a(text:sub(8)))
assert(a(nil) == io.md5(text) and b() == io.md5(""))
assert(not pcall(a, "late") and not pcall(a))
a, b = nil, nil
collectgarbage("collect")

local portable = require("luagram.aes").ige
for _, n in ipairs({16, 32, 128, 4096, 131072}) do
    local key, iv = io.random(32), io.random(32)
    local data = io.random(math.min(n,1024)):rep(math.max(1, n//1024))
    local cipher = io.ige(data, key, iv, false)
    assert(cipher == portable(data,key,iv,false))
    assert(portable(cipher,key,iv,true) == data and io.ige(cipher,key,iv,true) == data)
end
assert(not pcall(io.ige,"short",io.random(32),io.random(32),true))

local gz = hex("1f8b0800000000000203f3294d742f4acc65c8c92c4b5528492d2ee10200c57aa28b12000000")
assert(io.gunzip(gz) == text and io.gunzip(gz,#text) == text)
assert(select(2,io.gunzip(gz,#text-1)) == "limit_exceeded")
assert(select(2,io.gunzip(gz,131073)) == "limit_exceeded")
assert(select(2,io.gunzip(gz:sub(1,-2))) == "invalid_gzip")
assert(select(2,io.gunzip(gz .. gz)) == "invalid_gzip")
assert(select(2,io.gunzip(gz:sub(1,-9) .. ("\0"):rep(8))) == "invalid_gzip")
local large = hex("1f8b0800000000000203edc13101000000c2a0da8bef630ca0")
    .. ("\0"):rep(127) .. hex("6ef8e1529601000200")
assert(select(2,io.gunzip(large)) == "limit_exceeded")

-- These all fail before libcurl can make a connection.
local function denied(url, body, err)
    local count = 0
    io.post(url, body, function(value, why)
        count = count + 1
        assert(not value and why == err, why)
    end)
    assert(count == 1)
end
local base = "https://venus.web.telegram.org/apiw1"
for _, bad in ipairs({
    "", "http://venus.web.telegram.org/api", base .. "\0tail", base .. "?x",
    "https://venus.web.telegram.org.example.com/api", "https://venus.web.telegram.org@evil.invalid/api",
    "https://127.0.0.1/api", base .. "/", base .. "1", base .. "_test", "file:///etc/hosts",
}) do
    denied(bad, text, "invalid_endpoint")
end
for _, name in ipairs({"pluto","venus","aurora","vesta","flora"}) do
    for _, path in ipairs({"apiw1", "apiw_test1", "api", "api_test"}) do
        local url = "https://" .. name .. ".web.telegram.org/" .. path
        denied(url, "", "invalid_body")
        denied(url, ("x"):rep(65537), "invalid_body")
    end
end
print("Linux adapter checks passed")
