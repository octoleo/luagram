local api = require("luagram.authorize")
local solve = require("luagram.challenge")
local big = require("luagram.big")

local function hex(s)
    return (s:gsub("..", function(pair) return string.char(tonumber(pair, 16)) end))
end
-- Public transcript published in https://core.telegram.org/mtproto/samples-auth_key
local ticks = 0
local p, q = solve(hex("2e9cdb98c80cda4b"), function() ticks = ticks + 1 end)
assert(p == hex("6a794259") and q == hex("7012c543") and ticks > 0)
assert(not pcall(solve, ("\255"):rep(8)) and not pcall(solve, ""))
assert(not pcall(solve, ("x"):rep(256)))
assert(not pcall(solve, hex("2e9cdb98c80cda4a")))
assert(not big.rsa(("\255"):rep(256)))
assert(not pcall(big.group, big.prime, 2))
local g = big.group(big.prime, 3)
assert(g:mul(big.num(3), big.num(5)) == big.num(15))
assert(g:sub(big.num(7), big.num(4)) == big.num(3))
assert(g:mul(g:sub(big.num(0), big.num(1)), g:sub(big.num(0), big.num(1))) == big.num(1))
assert(not g:valid(big.num(1)) and not g:valid(big.prime))
assert(not g:valid(("\0"):rep(7) .. "\1" .. ("\0"):rep(248)))
assert(#big.addmul(big.num(1), ("\0"):rep(32), ("\0"):rep(32)) == 257)

local calls, result, reason, pending = 0
local function done(value, err)
    calls, result, reason = calls + 1, value, err
end
local revoked = false
local host = {
    now = function() return 1700000000 end,
    random = function(n) return ("r"):rep(n) end,
    post = function(url, packet, deliver)
        assert(url == "https://venus.web.telegram.org/apiw1" and #packet == 40)
        pending = deliver
        return {cancel=function() revoked = true end}
    end,
}
local job = api.create(host, 2, 22, done)
assert(pending and calls == 0)
job:cancel()
pending("late")
assert(revoked and calls == 0)
api.check(host, 2, done)
pending(nil, "timeout")
pending("twice")
assert(calls == 1 and not result and reason == "timeout")
api.create(host, 2, 22, done)
pending("malformed data")
assert(calls == 2 and reason == "key_exchange_failed")
host.post = function(_, _, deliver) deliver(nil, "untrusted private error") end
api.check(host, 2, done)
assert(calls == 3 and reason == "transport_failed")
host.post = function() error("private data") end
api.check(host, 2, done)
assert(calls == 4 and reason == "key_exchange_failed")
assert(not pcall(api.create, host, 2, 0, done))
host.now = function() return nil end
api.create(host, 2, 22, done)
assert(calls == 5 and reason == "invalid_clock")
print("Production challenge, key checks, cancellation and error redaction passed")
