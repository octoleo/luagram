-- Independent Telegram SRP-6a vector, calculated with Python's hashlib
-- and server-side S = (A * v^u)^b mod p. Neither a session nor a network
-- is required. A 255-byte server challenge tests left padding, an all-ones
-- private exponent forces the extra carry in a + u*x, and a 112-byte salt
-- exercises SHA-512's extra padding block.
local big = require("luagram.big")
local srp = require("luagram.srp")
local tl = require("luagram.tl")
local function hex(s)
    return (s:gsub("%s", ""):gsub("..", function(p) return string.char(tonumber(p, 16)) end))
end

local password = "Süß 🍃"
local salt1, salt2 = ("\0\xff"):rep(56), "0123456789abcdef"
local g, p = big.num(3), big.prime
-- Server exponent b = int.from_bytes(sha256("server-29"), "big").
local A = hex([[
    2a1e067731394cbf35176cefbc9f9b631ee5cb66f3bca2b1c85c4bf23b9a7000
    a97eae2b0d6a0462039cf48e0e22b88fee0443abe66da6d6c1fa61cd9fa8d921
    725525c1f7385be1cd34c00100af45b289d75eb54ab1241ee7936bda8eed6544
    b5979a60906df642867b16dd36dcbcb163e1bacdc39277ef72078e99b0e5ddf6
    7d2ced61f13e87f6bc63334a0b631998bcd8c1a026d4a756b97e1642eb800ea2
    2a9a113b11488ffc6b985f4b23ed65c44f6d163d37dc45f714f25932acb63a14
    90f4e7bf2748d7dc22cef3c2266cda6272a335a8b2f44fa9e50fa150638a3db4
    e70a0a2e5364ce2f3cc4fe7ca513a4a3fd4cd923df51f114db12393064af64ca
]])
local B = hex([[
    007172064433a49df47ee24ed1ec32b7ef39b54b011af11c55087b807ecbb1d8
    312863e4cd4c40afe2b4a817334bce44eb42d8bd6cbdfc6df9b0fa79881c12d9
    9d07a093a884d72f3e491baeaa840360b2297d66cc4680057218e3da6744797a
    ff14cbdcda951015b41335824ebfe0d3c1b09229731abc62bd60a727557b30a6
    91c2446cb2bf2efc7b5dd5ea80d428492209f8c043310c0636bb00825e022ed2
    16f59cb20f3d3fa7c5aa2f310b1f0ce55c28f5aa2d8330f80078c8d5a20a9e85
    60b12fdd39d19d6d6e9b587f9452694aac9e947fca1b47b00c58df08b23872f4
    4a9234ffd523afacce6f0854449625fbb1a40e33fc6131f26306c35b40848860
]])
local shared = hex([[
    a67d61743c6810272a091e8c79059e40a0d44452c6fba9110160c9f66c768329
    f3dd0cb68d40308b344578208a86d1c4346c59230d9079519ed8dc90f8e33ffb
    40c64343d00bbb8498a55978a249c8b7a01db728480d88b9613eb0df10d375b6
    c54030735d823dd2eb3263617352d4ef8b475f5694a5db403c52b9fe29d01f1b
    3c1a9a6d87137beef7c47df2165adee798c77663f7aa20ea07c84fe1df3ba0aa
    2c5870029453326e54333dc08fa5d54094a319557d814404121fd180b736fd9e
    6d3da09a7ec5f194ba2efb6fe30969be2a19b0ff5e3d788e2651dd7980b38b26
    9bbc8a30e1ab32f78c8d922d3024057277e065989aee53e3fbeb1779fc78331e
]])
local ph0 = hex("0e79f8f98494341aaa40bd1b2af2b263f046a6e965ddc632fc097a1059318218")
local ph1 = hex("9f7f5cfc1590306886dc978731acb27850423e9b6855a81a0fca8180268e4a36")
local dk = hex([[
    27844f2a90f0819f696b28e1404d2e3b3721918a1b553a79d710a2369c8f9fe2
    d0520c21081b225fb4527e1f33f601f905f416a8de3c7b1a01f8f0a274019cf4
]])
local prefix = hex("3af957d1fa37576aac7211c9f884a4095ff0ddf73b5580d4369ebbda83a5ccb2")
local M1 = hex("d849d29d088bce0daeef93e91187b1b5539b430e7ca634838fdd82ddaec5d4ff")

-- Like the portable MTProto suite, accept only the exact known SHA inputs.
local digests = {
    [salt1 .. password .. salt1] = ph0,
    [salt2 .. ph0 .. salt2] = ph1,
    [salt2 .. dk .. salt2] = hex("0ca76988b916e5f9da256fc6363569bb4e3b618e9f8f0454e3d2dfbb7b562763"),
    [p .. g] = hex("b9a87477bf585b87c1af9ea7d4850ff0edaa72f82e7afec3218091a79a5068b9"),
    [A .. B] = hex("bcae2b3297d32cf6223b00f5109d0d6d422794d9e5b6eea027490e113290245e"),
    [p] = hex("02f85e7687fc6f33ba678226a963b3c8a191b47c890cf30debe17c1d623b5af1"),
    [g] = hex("380109a77dcb3859161593ef51e717c1fe61698bb25973d9dd7fc7c7e19e9643"),
    [salt1] = hex("4174e9a9a1fea388f29c64e545a854fb46db153606b55144941a52c54c3ff474"),
    [salt2] = hex("9f9f5111f7b27a781f1f1ddde5ebc2dd2b796bfc7365c9c28b548e564176929f"),
    [shared] = hex("c98f63efeee068e0d34fc960dd985504e70debe9a4e3a71ac8032bf10423330d"),
}
digests[prefix .. digests[salt1] .. digests[salt2] .. A .. B .. digests[shared]] = M1

local algo = { _ = "passwordKdfAlgoSHA256SHA256PBKDF2HMACSHA512iter100000SHA256ModPow",
    salt1 = salt1, salt2 = salt2, p = p, g = 3 }
local challenge = { _ = "account.password", has_password = true, current_algo = algo,
    srp_id = "\xff1234567", srp_B = B:sub(2), new_algo = { _ = "passwordKdfAlgoUnknown" },
    new_secure_algo = { _ = "securePasswordKdfAlgoUnknown" }, secure_random = "" }
local params = tl.decode(tl.encode(challenge))
local steps, requests = 0, 0
local adapter = {
    random = function(count)
        assert(count == 256)
        requests = requests + 1
        return ("\xff"):rep(count)
    end,
    sha256 = function(data) return assert(digests[data]) end,
    step = function() steps = steps + 1 end,
}

local function invalid()
    local value, err = srp.proof(adapter, params, password)
    assert(not value and err == "srp_failed")
end
for _, value in ipairs({"", "\1", big.num(0), p, p .. "x", ("\xff"):rep(256)}) do
    params.srp_B = value
    invalid()
end
params.srp_B = B:sub(2)
for _, pair in ipairs({
    {"_", "passwordKdfAlgoUnknown"}, {"p", p:sub(2)}, {"g", 1},
    {"salt1", ""}, {"salt2", ("s"):rep(257)},
}) do
    local name, value = pair[1], pair[2]
    params.current_algo[name] = value
    invalid()
    params.current_algo[name] = algo[name]
end
params.srp_id = "short"
invalid()
params.srp_id = challenge.srp_id
-- The pinned group may yield while initializing before rejecting B.
assert(requests == 0 and not package.loaded["luagram.kdf"])

local random = adapter.random
adapter.random = function() return big.num(0) end
invalid()
adapter.random = function() error(password) end
invalid()
adapter.random = random

local function verify(proof)
    local request = tl.decode(tl.encode({ _ = "auth.checkPassword", password = proof }))
    assert(request.password._ == "inputCheckPasswordSRP" and request.password.srp_id == challenge.srp_id)
    assert(request.password.A == A and request.password.M1 == M1)
end

local native = ...
if type(native) == "table" then
    adapter.sha256 = assert(native.sha256)
    adapter.pbkdf2_sha512 = assert(native.pbkdf2_sha512)
    verify(assert(srp.proof(adapter, params, password)))
    assert(not package.loaded["luagram.kdf"])
    print("Telegram SRP proof with OpenSSL passed")
    return
end

-- Cover the native dispatch path without requiring shared libraries.
local calls = 0
adapter.pbkdf2_sha512 = function(key, salt, rounds)
    assert(key == ph1 and salt == salt1 and rounds == 100000)
    calls = calls + 1
    return dk
end
verify(assert(srp.proof(adapter, params, password)))
assert(calls == 1 and requests == 1 and not package.loaded["luagram.kdf"])
adapter.pbkdf2_sha512 = function() return "truncated" end
invalid()
assert(not package.loaded["luagram.kdf"])

-- Exercise the reader's cooperative API. Cancellation must ignore even a
-- timer callback that has already left the host's queue.
local authorize = require("luagram.authorize")
local ticks, pending, cancelled, completed = 0, nil, false, false
adapter.pbkdf2_sha512 = nil
adapter.millis = function()
    ticks = ticks + 100
    return ticks
end
adapter.after = function(delay, resume)
    assert(delay > 0 and not pending)
    pending = resume
    return {cancel = function() cancelled = true end}
end
local function tick()
    local resume = pending
    pending = nil
    resume()
end
local job = authorize.proof(adapter, params, password, function() error("cancelled proof delivered") end)
assert(pending)
job:cancel()
tick()
assert(cancelled and not pending)

-- Run all 100,000 rounds with the reader's pure Lua fallback and test the
-- exact TL message at completion. No request can complete synchronously.
ticks = 0
authorize.proof(adapter, params, password, function(proof, err)
    assert(not completed and proof, err)
    verify(proof)
    completed = true
end)
assert(pending and not completed)
while pending do tick() end
assert(completed and ticks > 100000 and requests == 4)
print("Telegram SRP proof, portable PBKDF2 and parameter validation passed")
