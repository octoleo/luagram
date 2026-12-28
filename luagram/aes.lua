-- Portable AES-256-IGE for XTApp. All word operations also work on LUA_32BITS.
-- FIPS 197 sections 5.1 and 5.3.5. This is table based, not constant time.
-- Supply io.ige to use a platform implementation where available.
local pack, unpack = string.pack, string.unpack
local mask, block = 0xffffffff, ">I4I4I4I4"

local function word(a, b, c, d)
    return (a << 24) | (b << 16) | (c << 8) | d
end

local function xtime(b)
    return ((b << 1) ~ ((b >> 7) * 0x11b))
end

local function rotate(w)
    return ((w >> 8) | (w << 24)) & mask
end

-- FIPS 197 Table 4, in row order.
local box = [[
637c777bf26b6fc53001672bfed7ab76
ca82c97dfa5947f0add4a2af9ca472c0
b7fd9326363ff7cc34a5e5f171d83115
04c723c31896059a071280e2eb27b275
09832c1a1b6e5aa0523bd6b329e32f84
53d100ed20fcb15b6acbbe394a4c58cf
d0efaafb434d338545f9027f503c9fa8
51a3408f929d38f5bcb6da2110fff3d2
cd0c13ec5f974417c4a77e3d645d1973
60814fdc222a908846eeb814de5e0bdb
e0323a0a4906245cc2d3ac629195e479
e7c8376d8dd54ea96c56f4ea657aae08
ba78252e1ca6b4c6e8dd741f4bbd8b8a
703eb5664803f60e613557b986c11d9e
e1f8981169d98e949b1e87e9ce5528df
8ca1890dbfe6426841992d0fb054bb16
]]
local s, inv = {}, {}
local forward, reverse = {{}, {}, {}, {}}, {{}, {}, {}, {}}
local n = 0
for pair in box:gmatch("%x%x") do
    local b = tonumber(pair, 16)
    s[n], inv[b] = b, n
    -- Columns of MixColumns and InvMixColumns following byte substitution.
    local b2, n2 = xtime(b), xtime(n)
    local n4, n8 = xtime(n2), xtime(xtime(n2))
    local f = word(b2, b, b, b2 ~ b)
    local r = word(n8 ~ n4 ~ n2, n8 ~ n, n8 ~ n4 ~ n, n8 ~ n2 ~ n)
    for i = 1, 4 do
        forward[i][n], reverse[i][b] = f, r
        f, r = rotate(f), rotate(r)
    end
    n = n + 1
end

local function sub(x)
    return word(s[x >> 24], s[(x >> 16) & 255], s[(x >> 8) & 255], s[x & 255])
end

local function schedule(key, decrypt)
    local w = {}
    for i = 1, 8 do
        w[i] = unpack(">I4", key, 4*i-3)
    end
    local rc = 1
    for i = 9, 60 do
        local x = w[i-1]
        if i % 8 == 1 then
            x = sub(((x << 8) & mask) | (x >> 24)) ~ (rc << 24)
            rc = xtime(rc)
        elseif i % 8 == 5 then
            x = sub(x)
        end
        w[i] = w[i-8] ~ x
    end
    if decrypt then
        -- Equivalent inverse cipher. Reverse the keys and mix the middle 13.
        for i = 1, 25, 4 do
            for j = 0, 3 do
                local a, b = i+j, 58-i+j
                w[a], w[b] = w[b], w[a]
            end
        end
        for i = 5, 56 do
            local x = w[i]
            w[i] = reverse[1][s[x >> 24]] ~ reverse[2][s[(x >> 16) & 255]]
                 ~ reverse[3][s[(x >> 8) & 255]] ~ reverse[4][s[x & 255]]
        end
    end
    return w
end

local function last(t, a, b, c, d)
    return word(t[a >> 24], t[(b >> 16) & 255], t[(c >> 8) & 255], t[d & 255])
end

local function cipher(key, decrypt)
    local w = schedule(key, decrypt)
    local t = decrypt and inv or s
    local tables = decrypt and reverse or forward
    local t0, t1, t2, t3 = tables[1], tables[2], tables[3], tables[4]
    return function(a, b, c, d)
        a, b, c, d = a ~ w[1], b ~ w[2], c ~ w[3], d ~ w[4]
        for i = 5, 53, 4 do
            if decrypt then b, d = d, b end
            local x = t0[a >> 24] ~ t1[(b >> 16) & 255] ~ t2[(c >> 8) & 255] ~ t3[d & 255]
            local y = t0[b >> 24] ~ t1[(c >> 16) & 255] ~ t2[(d >> 8) & 255] ~ t3[a & 255]
            local z = t0[c >> 24] ~ t1[(d >> 16) & 255] ~ t2[(a >> 8) & 255] ~ t3[b & 255]
            local u = t0[d >> 24] ~ t1[(a >> 16) & 255] ~ t2[(b >> 8) & 255] ~ t3[c & 255]
            if decrypt then y, u = u, y end
            a, b, c, d = x ~ w[i], y ~ w[i+1], z ~ w[i+2], u ~ w[i+3]
        end
        if decrypt then b, d = d, b end
        local x, y = last(t, a,b,c,d), last(t, b,c,d,a)
        local z, u = last(t, c,d,a,b), last(t, d,a,b,c)
        if decrypt then y, u = u, y end
        return x ~ w[57], y ~ w[58], z ~ w[59], u ~ w[60]
    end
end

local function ige(data, key, iv, decrypt)
    assert(#key == 32 and #iv == 32 and #data % 16 == 0, "invalid AES-256-IGE dimensions")
    local transform = cipher(key, decrypt)
    -- Each block is XORed with the previous output before AES and with
    -- the previous input afterwards. Decryption swaps the two IV halves.
    local a,b,c,d = unpack(block, iv, decrypt and 17 or 1)
    local e,f,g,h = unpack(block, iv, decrypt and 1 or 17)
    local pieces, buffer = {}, {}
    for pos = 1, #data, 16 do
        local x,y,z,u = unpack(block, data, pos)
        local v,w,j,k = transform(x ~ a, y ~ b, z ~ c, u ~ d)
        a,b,c,d = v ~ e, w ~ f, j ~ g, k ~ h
        e,f,g,h = x,y,z,u
        buffer[#buffer+1] = pack(block, a,b,c,d)
        if #buffer == 64 then
            pieces[#pieces+1] = table.concat(buffer)
            buffer = {}
        end
    end
    pieces[#pieces+1] = table.concat(buffer)
    return table.concat(pieces)
end

return { ige = ige }
