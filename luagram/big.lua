-- Fixed-width arithmetic for Telegram's published group and production key.
-- Inputs and outputs are unsigned, big-endian bytes. No floating point or
-- 64-bit integer dependency. This is not a general-purpose crypto interface.
-- https://core.telegram.org/mtproto/auth_key (steps 4, 6 and 7)
local M = {}
local function unhex(s)
    return (s:gsub("..", function(pair) return string.char(tonumber(pair, 16)) end))
end

M.prime = unhex(
    "c71caeb9c6b1c9048e6c522f70f13f73980d40238e3e21c14934d037563d930f" ..
    "48198a0aa7c14058229493d22530f4dbfa336f6e0ac925139543aed44cce7c37" ..
    "20fd51f69458705ac68cd4fe6b6b13abdc9746512969328454f18faf8c595f64" ..
    "2477fe96bb2a941d5bcd1d4ac8cc49880708fa9b378e3c4f3a9060bee67cf9a4" ..
    "a4a695811051907e162753b56b0f6b410dba74d8a84b2a14b3144e0ef1284754" ..
    "fd17ed950d5965b4b9dd46582db1178d169c6bc465b0d6ff9ca3928fef5b9ae4" ..
    "e418fc15e83ebea0f87fa9ff5eed70050ded2849f47bf959d956850ce929851f" ..
    "0d8115f635b105ee2e4e15d04b2454bf6f4fadf034b10403119cd8e3b92fcc5b")
local modulus = unhex(
    "e8bb3305c0b52c6cf2afdf7637313489e63e05268e5badb601af417786472e5f" ..
    "93b85438968e20e6729a301c0afc121bf7151f834436f7fda680847a66bf64ac" ..
    "cec78ee21c0b316f0edafe2f41908da7bd1f4a5107638eeb67040ace472a14f9" ..
    "0d9f7c2b7def99688ba3073adb5750bb02964902a359fe745d8170e36876d4fd" ..
    "8a5d41b2a76cbff9a13267eb9580b2d06d10357448d20d9da2191cb5d8c93982" ..
    "961cdfdeda629e37f1fb09a0722027696032fe61ed663db7a37f6f263d370f69" ..
    "db53a0dc0a1748bdaaff6209d5645485e6e001d1953255757e4b8e42813347b1" ..
    "1da6ab500fd0ace7e6dfa3736199ccaf9397ed0745a427dcfa6cd67bcb1acff3")
M.fingerprint = "\x85\xfd\x64\xde\x85\x1d\x9d\xd0"

local bytes, width, mask, n = 256, 15, 0x7fff, 137
local function digits(s)
    local t, bits, acc = {}, 0, 0
    for i = #s, 1, -1 do
        acc, bits = acc | (s:byte(i) << bits), bits + 8
        if bits >= width then
            t[#t+1], acc, bits = acc & mask, acc >> width, bits - width
        end
    end
    if bits > 0 then t[#t+1] = acc end
    return t
end

local function encode(t)
    local out, acc, bits = {}, 0, 0
    for i = 1, n do
        acc, bits = acc | (t[i] << bits), bits + width
        while bits >= 8 do
            out[#out+1], acc, bits = string.char(acc & 255), acc >> 8, bits - 8
        end
    end
    assert(acc == 0)
    return table.concat(out):reverse()
end

local function subtract(a, b)
    local r, borrow = {}, 0
    for i = 1, n do
        local x = a[i] - b[i] - borrow
        r[i], borrow = x & mask, (x >> width) & 1
    end
    return r, borrow
end

local function less(a, b)
    local _, borrow = subtract(a, b)
    return borrow == 1
end

local function reduce(a, p)
    local r, borrow = subtract(a, p)
    local keep = -borrow
    for i = 1, n do r[i] = r[i] ~ ((a[i] ~ r[i]) & keep) end
    return r
end

-- Coarsely integrated Montgomery multiplication. The accumulator holds
-- at most two 15-bit products, one limb and the previous carry, < 2^31.
-- R = 2^2055, so the unreduced result (< 2p) still fits n limbs.
local function product(ctx, a, b)
    local p, inverse, t = ctx.p, ctx.inverse, {}
    for i = 1, n do t[i] = 0 end
    for i = 1, n do
        local bi = b[i]
        local u = (((t[1] + a[1]*bi) & mask) * inverse) & mask
        local carry = (t[1] + a[1]*bi + p[1]*u) >> width
        for j = 2, n do
            local v = t[j] + a[j]*bi + p[j]*u + carry
            t[j-1], carry = v & mask, v >> width
        end
        t[n] = carry
    end
    return reduce(t, p)
end

function M.num(v)
    assert(math.type(v) == "integer" and v >= 0 and v <= 0x7fffffff)
    return ("\0"):rep(bytes-4) .. string.pack(">I4", v)
end

local one = digits(M.num(1))
local Group = {}
Group.__index = Group

local function new(p, step)
    local m = digits(p)
    local inv = 1
    for _ = 1, 4 do inv = (inv * (2 - (m[1]*inv & mask))) & mask end
    local ctx = setmetatable({p=m, inverse=(-inv) & mask}, Group)
    -- Both moduli are public and fixed. Derive R and R² without trusting
    -- separately maintained constants.
    local r = one
    for k = 1, 2*n*width do
        if step and k % 64 == 0 then step() end
        local t, carry = {}, 0
        for i = 1, n do
            local v = r[i]*2 + carry
            t[i], carry = v & mask, v >> width
        end
        r = less(t, m) and t or subtract(t, m)
        if k == n*width then ctx.identity = r end
    end
    ctx.square = r
    return ctx
end

local function operand(ctx, a)
    assert(type(a) == "string" and #a == bytes)
    local t = digits(a)
    assert(less(t, ctx.p))
    return t
end

local function enter(ctx, a)
    return product(ctx, operand(ctx, a), ctx.square)
end

-- Fixed four-bit windows. Use the same multiplication count for all
-- private exponents of a given length. The Lua VM cannot guarantee
-- constant-time execution or secure erasure of immutable strings.
function Group:pow(base, exponent, step)
    assert(type(exponent) == "string" and #exponent > 0 and #exponent <= bytes + 1)
    local powers = {[0]=self.identity, [1]=enter(self, base)}
    for i = 2, 15 do powers[i] = product(self, powers[i-1], powers[1]) end
    local result = self.identity
    for i = 1, #exponent do
        local byte = exponent:byte(i)
        for shift = 4, 0, -4 do
            for _ = 1, 4 do result = product(self, result, result) end
            result = product(self, result, powers[(byte >> shift) & 15])
        end
        if step then step() end
    end
    return encode(product(self, result, one))
end

function Group:mul(a, b)
    return encode(product(self, enter(self, a), operand(self, b)))
end

function Group:sub(a, b)
    local diff, borrow = subtract(operand(self, a), operand(self, b))
    local carry = 0
    for i = 1, n do
        local v = diff[i] + (self.p[i] & -borrow) + carry
        diff[i], carry = v & mask, v >> width
    end
    return encode(diff)
end

local margin = digits(("\0"):rep(7) .. "\1" .. ("\0"):rep(248))
function Group:valid(value)
    if type(value) ~= "string" or #value ~= bytes then return false end
    local v = digits(value)
    return less(margin, v) and less(v, subtract(self.p, margin))
end

local dh
function M.group(p, g, step)
    -- For this exact safe prime, 3, 4 and 7 meet Telegram's residue rules.
    assert(p == M.prime and (g == 3 or g == 4 or g == 7), "invalid_group")
    dh = dh or new(p, step)
    return dh
end

local public
function M.rsa(data, step)
    assert(type(data) == "string" and #data == bytes)
    public = public or new(modulus, step)
    if not less(digits(data), public.p) then return nil end
    local base = enter(public, data)
    local value = base
    for i = 1, 16 do
        value = product(public, value, value)
        if step and i % 4 == 0 then step() end
    end
    return encode(product(public, value, digits(data))) -- e = 65537
end

-- SRP's a + u*x is an integer exponent. Keep the extra carry byte.
function M.addmul(a, u, x)
    assert(#a == bytes and #u == 32 and #x == 32)
    local t, out = {}, {}
    for i = 1, bytes do t[i] = a:byte(bytes+1-i) end
    for i = 1, 32 do
        for j = 1, 32 do
            t[i+j-1] = t[i+j-1] + u:byte(33-i)*x:byte(33-j)
        end
    end
    local carry = 0
    for i = 1, bytes do
        local v = t[i] + carry
        out[i], carry = string.char(v & 255), v >> 8
    end
    return string.char(carry) .. table.concat(out):reverse()
end

return M
