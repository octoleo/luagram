-- Telegram SRP-6a for account.getPassword. See https://core.telegram.org/api/srp.
-- The caller owns the password prompt. Only the TL proof leaves this module.
local big = require("luagram.big")
local algorithm = "passwordKdfAlgoSHA256SHA256PBKDF2HMACSHA512iter100000SHA256ModPow"
local M = {}

local function bytes(s, n)
    return type(s) == "string" and #s == n
end

local function salt(s)
    return type(s) == "string" and #s > 0 and #s <= 256
end

local function xor(left, right)
    local result = {}
    for i = 1, 32 do result[i] = left:byte(i) ~ right:byte(i) end
    return string.char(table.unpack(result))
end

-- Big-endian group elements are always padded to 2048 bits in the transcript.
local function pad(value)
    return ("\0"):rep(256 - #value) .. value
end

local function calculate(io, params, password)
    assert(params._ == "account.password" and params.has_password == true)
    assert(type(password) == "string" and #password > 0)
    local algo, B = params.current_algo, params.srp_B
    assert(algo._ == algorithm and salt(algo.salt1) and salt(algo.salt2))
    assert(bytes(params.srp_id, 8) and type(B) == "string" and #B > 0 and #B <= 256)
    local group = big.group(algo.p, algo.g, io.step)
    B = pad(B)
    assert(group:valid(B))

    local function hash(data)
        local output = io.sha256(data)
        assert(bytes(output, 32))
        return output
    end
    local function salted(data, s)
        return hash(s .. data .. s)
    end

    -- Generate a fresh secret for every proof, including password retries.
    local a = io.random(256)
    assert(bytes(a, 256) and a ~= big.num(0))
    local g = big.num(algo.g)
    local A = group:pow(g, a, io.step)
    assert(group:valid(A))
    local u = hash(A .. B)
    assert(u ~= ("\0"):rep(32))

    local s1, s2 = algo.salt1, algo.salt2
    local ph1 = salted(salted(password, s1), s2)
    local stretched
    if io.pbkdf2_sha512 then
        stretched = io.pbkdf2_sha512(ph1, s1, 100000)
    else
        stretched = require("luagram.kdf").derive(ph1, s1, io.step)
    end
    assert(bytes(stretched, 64))
    local x = salted(stretched, s2)
    local v = group:pow(g, x, io.step)
    local k = pad(hash(algo.p .. g))
    local t = group:sub(B, group:mul(k, v))
    assert(group:valid(t))
    local shared = group:pow(t, big.addmul(a, u, x), io.step)
    local proof = hash(xor(hash(algo.p), hash(g)) .. hash(s1) .. hash(s2) .. A .. B .. hash(shared))
    return { _ = "inputCheckPasswordSRP", srp_id = params.srp_id, A = A, M1 = proof }
end

function M.proof(io, params, password)
    -- Host primitives can raise arbitrary errors. Do not expose their inputs.
    local ok, proof = pcall(calculate, io, params, password)
    if not ok then return nil, "srp_failed" end
    return proof
end

return M
