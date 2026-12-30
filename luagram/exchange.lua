-- MTProto 2.0 permanent key creation, production data centers only.
-- https://core.telegram.org/mtproto/auth_key
-- This establishes transport security. No account is signed in by this module.
local aes = require("luagram.aes")
local big = require("luagram.big")
local session = require("luagram.session")
local pack, unpack = string.pack, string.unpack
local zero = ("\0"):rep(8)
local M = {}

local REQ_PQ, RES_PQ, VECTOR = 0xbe7e8ef1, 0x05162463, 0x1cb5c415
local PQ_INNER, REQ_DH, DH_OK = 0xa9f55f95, 0xd712e4be, 0xd0e8075c
local SERVER_DH, CLIENT_DH, SET_DH = 0xb5890dba, 0x6643b654, 0xf5045f1f
local confirmation = {[0x3bcbf734] = 1, [0x46dc1fb9] = 2, [0xa69dae02] = 3}

local function fixed(value, n)
    assert(type(value) == "string" and #value == n, "invalid exchange input")
    return value
end

local function random(io, n)
    if n == 0 then return "" end
    local value = fixed(io.random(n), n)
    assert(n < 16 or value ~= ("\0"):rep(n), "random source failed")
    return value
end

local function sha1(io, value)
    return fixed(io.sha1(value), 20)
end

local function ige(io, data, key, iv, decrypt)
    return fixed((io.ige or aes.ige)(data, key, iv, decrypt), #data)
end

local function xor(a, b)
    local bytes = {}
    for i = 1, #a do bytes[i] = string.char(a:byte(i) ~ b:byte(i)) end
    return table.concat(bytes)
end

local function same(a, b)
    if #a ~= #b then return false end
    local delta = 0
    for i = 1, #a do delta = delta | (a:byte(i) ~ b:byte(i)) end
    return delta == 0
end

-- The key-creation constructors are separate from the versioned API schema.
local function bytes(s)
    local prefix = #s < 254 and string.char(#s) or pack("<BI3", 254, #s)
    return prefix .. s .. ("\0"):rep(-(#prefix + #s) % 4)
end

local function read(data, pos, limit)
    local n
    n, pos = unpack("B", data, pos)
    if n == 254 then
        n, pos = unpack("<I3", data, pos)
        assert(n >= 254, "noncanonical TL size")
    else
        assert(n ~= 255, "invalid TL size")
    end
    local last = pos + n - 1
    local padding = -last % 4
    assert(n > 0 and n <= limit and last + padding <= #data, "invalid TL size")
    assert(data:sub(last+1, last+padding) == zero:sub(1, padding), "invalid TL padding")
    return data:sub(pos, last), last + padding + 1
end

local function now(io)
    local t = io.now()
    assert(math.type(t) == "integer" and t > 0 and t <= 0x7fffffff, "invalid clock")
    return t
end

local function fresh(io, timestamp)
    assert(timestamp > 0, "invalid time")
    local age = now(io) - timestamp
    assert(age >= -30 and age <= 300, "exchange outside clock window")
end

local function plaintext(io, send)
    local second, fraction, previous = 0, 0, nil
    return function(body)
        local t = now(io)
        if t > second then
            second = t
            fraction = (unpack("<I4", random(io, 4)) & 0x3ffffffc) | 4
        else
            assert(t == second, "clock moved backwards")
            fraction = fraction + 4
        end
        local data = send(zero .. pack("<I4i4i4", fraction, second, #body) .. body)
        assert(type(data) == "string" and #data >= 56 and #data <= 1024
            and #data % 4 == 0 and data:sub(1,8) == zero
            and data:byte(9) % 4 == 1 and unpack("<i4", data, 17) == #data - 20,
            "invalid plain envelope")
        fresh(io, unpack("<i4", data, 13))
        -- Unsigned TL long, compared bytewise on both 32- and 64-bit hosts.
        if previous then
            local i = 16
            while i >= 9 and previous:byte(i) == data:byte(i) do i = i - 1 end
            assert(i >= 9 and previous:byte(i) < data:byte(i), "replayed message")
        end
        previous = data
        return data:sub(21)
    end
end

local function challenge(call, nonce)
    local data = call(pack("<I4", REQ_PQ) .. nonce)
    assert(unpack("<I4", data) == RES_PQ and data:sub(5,20) == nonce, "invalid resPQ")
    local pq, pos = read(data, 37, 8)
    assert(pq:byte(1) ~= 0 and pq:byte(-1) % 2 == 1, "invalid challenge")
    local vector, count, first = unpack("<I4i4", data, pos)
    assert(vector == VECTOR and count >= 1 and count <= 64 and #data-first+1 == 8*count,
        "invalid fingerprint vector")
    for i = first, #data, 8 do
        if data:sub(i, i+7) == big.fingerprint then return data:sub(21,36), pq end
    end
    error("unrecognized Telegram production key")
end

-- Validate the host's response to the public proof-of-work challenge.
-- Use byte products so that no 64-bit Lua integer is required.
local function proof(io, pq)
    local p, q = io.pq(pq, io.step)
    local function check(v)
        assert(type(v) == "string" and #v > 0 and #v <= 8 and v:byte(1) ~= 0
            and v:byte(-1) % 2 == 1 and v ~= "\1", "invalid proof")
    end
    check(p)
    check(q)
    local ordered = #p < #q
    if #p == #q then
        for i = 1, #p do
            if p:byte(i) ~= q:byte(i) then
                ordered = p:byte(i) < q:byte(i)
                break
            end
        end
    end
    assert(ordered and #p + #q <= #pq + 1, "invalid proof")
    local digits = {}
    for i = #p, 1, -1 do
        local carry = 0
        for j = #q, 1, -1 do
            local n = (digits[i+j] or 0) + p:byte(i) * q:byte(j) + carry
            digits[i+j], carry = n % 256, n // 256
        end
        digits[i] = carry
    end
    assert(string.char(table.unpack(digits, digits[1] == 0 and 2 or 1)) == pq, "invalid proof")
    return bytes(p) .. bytes(q)
end

-- RSA_PAD per section 4.1. Only the ephemeral AES key is resampled when
-- the padded block does not fit Telegram's pinned RSA modulus.
local function rsa_pad(io, data)
    assert(#data <= 144)
    local padded = data .. random(io, 192 - #data)
    for _ = 1, 16 do
        local key = random(io, 32)
        local digest = fixed(io.sha256(key .. padded), 32)
        local encrypted = ige(io, padded:reverse() .. digest, key, zero:rep(4), false)
        local masked = xor(key, fixed(io.sha256(encrypted), 32))
        local block = big.rsa(masked .. encrypted, io.step)
        if block then return fixed(block, 256) end
    end
    error("RSA padding failed")
end

-- Only 0, 4, 8 or 12 bytes of padding are possible for word-aligned TL.
-- Check the SHA-1 binding before parsing the decrypted fields.
local function unpad(io, plain)
    local digest, result = plain:sub(1,20)
    for n = 0, 12, 4 do
        local body = plain:sub(21, #plain - n)
        if same(sha1(io, body), digest) then result = body end
    end
    return assert(result, "invalid server DH answer")
end

local function parameters(io, call, pair, secret, pq, dc)
    local factors = proof(io, pq)
    local inner = pack("<I4", PQ_INNER) .. bytes(pq) .. factors .. pair .. secret .. pack("<i4", dc)
    local data = call(pack("<I4", REQ_DH) .. pair .. factors .. big.fingerprint .. bytes(rsa_pad(io, inner)))
    assert(unpack("<I4", data) == DH_OK and data:sub(5,36) == pair, "invalid DH response")
    local encrypted, pos = read(data, 37, 640)
    assert(pos == #data+1 and #encrypted % 16 == 0 and #encrypted >= 64, "invalid DH response")

    local server = pair:sub(17)
    local middle = sha1(io, server .. secret)
    local key = sha1(io, secret .. server) .. middle:sub(1,12)
    local iv = middle:sub(13) .. sha1(io, secret .. secret) .. secret:sub(1,4)
    local answer = unpad(io, ige(io, encrypted, key, iv, true))
    assert(unpack("<I4", answer) == SERVER_DH and answer:sub(5,36) == pair, "invalid DH answer")
    local g = unpack("<i4", answer, 37)
    local prime, off = read(answer, 41, 256)
    local ga, last = read(answer, off, 256)
    assert(last + 3 == #answer, "invalid DH length")
    local server_time = unpack("<i4", answer, last)
    fresh(io, server_time)
    -- Only a time inside the authenticated DH answer may adjust the QR
    -- clock. Keep this correction transient and specific to this session.
    local offset = server_time - now(io)
    local group = big.group(prime, g, io.step)
    ga = ("\0"):rep(256 - #ga) .. ga
    assert(group:valid(ga), "invalid server DH value")
    return group, big.num(g), ga, key, iv, offset
end

local function confirm(io, call, pair, secret, group, g, ga, key, iv, offset)
    local retry, previous = zero
    for _ = 1, 3 do
        local b = random(io, 256)
        assert(b ~= previous, "random source repeated")
        local gb = group:pow(g, b, io.step)
        assert(group:valid(gb), "invalid client DH value")
        local auth = fixed(group:pow(ga, b, io.step), 256)
        local digest = sha1(io, auth)
        assert(digest:sub(13) ~= zero, "invalid key identifier")
        local aux = digest:sub(1,8)
        local inner = pack("<I4", CLIENT_DH) .. pair .. retry .. bytes(gb)
        local padded = sha1(io, inner) .. inner .. random(io, -(20 + #inner) % 16)
        local reply = call(pack("<I4", SET_DH) .. pair .. bytes(ige(io, padded, key, iv, false)))
        local kind = confirmation[unpack("<I4", reply)]
        assert(kind and #reply == 52 and reply:sub(5,36) == pair, "invalid DH confirmation")
        local hash = sha1(io, secret .. string.char(kind) .. aux):sub(5)
        assert(same(hash, reply:sub(37)), "invalid DH confirmation")
        if kind == 1 then return auth, offset end
        if kind == 3 then error("DH rejected") end
        retry, previous = aux, b
    end
    error("DH retry limit")
end

-- send(packet) returns the complete unencrypted MTProto reply. A caller
-- can yield here or in io.step. On any failure discard this entire run.
function M.run(io, dc, api_id, send)
    assert(math.type(dc) == "integer" and dc >= 1 and dc <= 5, "invalid data center")
    assert(api_id == nil or (math.type(api_id) == "integer" and api_id > 0 and api_id <= 0x7fffffff),
        "invalid API ID")
    local call = plaintext(io, send)
    local nonce = random(io, 16)
    local server, pq = challenge(call, nonce)
    local pair, secret = nonce .. server, random(io, 32)
    local auth, offset = confirm(io, call, pair, secret, parameters(io, call, pair, secret, pq, dc))
    local result = {
        dc = dc, api_id = api_id, test = false, auth_key = auth,
        time_offset = offset,
        salt = xor(secret:sub(1,8), server:sub(1,8)),
    }
    -- A connectivity diagnostic can verify the handshake without an API
    -- registration. Such a result cannot be encoded as a client session.
    if api_id == nil then return result end
    return session.validate(result)
end

return M
