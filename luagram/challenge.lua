-- Telegram's public req_pq_multi proof of work (MTProto auth_key, step 3).
-- Only the short, odd challenge in a production resPQ is accepted. The
-- response is verified independently by the exchange before use. This does
-- not operate on the 2048-bit public key. Stop work on malformed responses.
local mask = 0xffff
local function words(bytes)
    local a, b, c, d = string.unpack(">I2I2I2I2", bytes)
    return {d, c, b, a}
end

local function compare(a, b)
    for i = 4, 1, -1 do
        if a[i] ~= b[i] then return a[i] - b[i] end
    end
    return 0
end

local function minus(a, b)
    local t, borrow = {}, 0
    for i = 1, 4 do
        local v = a[i] - b[i] - borrow
        t[i], borrow = v & mask, (v >> 16) & 1
    end
    return t
end

local function gcd(a, b)
    -- Binary GCD. b starts odd. a and b are never modified in place.
    while true do
        if a[1] | a[2] | a[3] | a[4] == 0 then return b end
        while a[1] & 1 == 0 do
            a = {a[1] >> 1 | (a[2] & 1) << 15, a[2] >> 1 | (a[3] & 1) << 15,
                 a[3] >> 1 | (a[4] & 1) << 15, a[4] >> 1}
        end
        if compare(a, b) < 0 then a, b = b, a end
        a = minus(a, b)
    end
end

local function solve(pq, step)
    assert(type(pq) == "string" and #pq == 8 and pq:byte(1) > 0
        and pq:byte(1) < 128 and pq:byte(8) & 1 == 1, "invalid Telegram challenge")
    local m = words(pq)
    local inv = 1
    for _ = 1, 4 do inv = inv * (2 - ((m[1]*inv) & mask)) & mask end
    inv = -inv & mask

    local function add(a, b)
        local r, c = {}, 0
        for j = 1, 4 do
            local v = a[j] + b[j] + c
            r[j], c = v & mask, v >> 16
        end
        if compare(r, m) >= 0 then return minus(r, m) end
        return r
    end
    -- Four 16-bit words for the challenge, in Montgomery form. Separate
    -- carries keep each multiply-add within an unsigned 32-bit Lua word.
    local function mul(a, b)
        local t = {0,0,0,0}
        for i = 1, 4 do
            local c = 0
            for j = 1, 4 do
                local v = t[j] + a[j]*b[i] + c
                t[j], c = v & mask, (v >> 16) & mask
            end
            local u, high = (t[1]*inv) & mask, c
            c = ((t[1] + m[1]*u) >> 16) & mask
            for j = 2, 4 do
                local v = t[j] + m[j]*u + c
                t[j-1], c = v & mask, (v >> 16) & mask
            end
            t[4] = c + high
        end
        if compare(t, m) >= 0 then return minus(t, m) end
        return t
    end
    local one = {1,0,0,0}
    for _ = 1, 64 do one = add(one, one) end

    -- Standard bounded rho walk for the protocol's small public puzzle.
    -- Check progress in batches and give the host a cancellation point.
    local constant = one
    for _ = 1, 3 do
        local x, span = add(one, one), 1
        while span <= 131072 do
            local y = x
            for i = 1, span, 32 do
                local d = one
                for _ = 1, math.min(span, 32) do
                    x = add(mul(x, x), constant)
                    local delta = compare(x,y) >= 0 and minus(x,y) or minus(y,x)
                    d = mul(d, delta)
                end
                local divisor = gcd(d, m)
                if divisor[1] ~= 1 or divisor[2] | divisor[3] | divisor[4] ~= 0 then
                    if compare(divisor, m) == 0 then break end
                    local f = divisor[2]*65536 + divisor[1]
                    assert(divisor[4] == 0 and divisor[3] == 0 and f > 1 and f <= 0x7fffffff)
                    -- Both components in the production challenge fit in
                    -- 32 bits. Long division avoids a 64-bit dividend.
                    local q, rem = 0, 0
                    for pos = 63, 0, -1 do
                        rem = (rem << 1) | (m[pos//16+1] >> (pos%16) & 1)
                        q = q << 1
                        if rem < 0 or rem >= f then rem, q = rem - f, q | 1 end
                    end
                    assert(rem == 0 and q > 1 and q <= 0x7fffffff)
                    local function component(v)
                        return (string.pack(">I4",v):gsub("^%z+", ""))
                    end
                    return component(math.min(f,q)), component(math.max(f,q))
                end
                if step and i % 256 == 1 then step() end
            end
            span, y = span*2, nil
        end
        constant = add(constant, one)
    end
    error("Telegram challenge limit exceeded")
end

return solve
