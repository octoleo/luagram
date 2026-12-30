-- Telegram's single-block PBKDF2-HMAC-SHA512 (RFC 8018 §5.2, FIPS 180-4 §6.4).
-- Only loaded when the platform lacks a native PBKDF2 implementation. Preserve
-- 64-bit SHA words as adjacent high/low uint32s, even on LUA_32BITS hosts.
local mask = 0xffffffff
local iv = {
    0x6a09e667, 0xf3bcc908, 0xbb67ae85, 0x84caa73b,
    0x3c6ef372, 0xfe94f82b, 0xa54ff53a, 0x5f1d36f1,
    0x510e527f, 0xade682d1, 0x9b05688c, 0x2b3e6c1f,
    0x1f83d9ab, 0xfb41bd6b, 0x5be0cd19, 0x137e2179,
}
local k = {
    0x428a2f98, 0xd728ae22, 0x71374491, 0x23ef65cd, 0xb5c0fbcf, 0xec4d3b2f, 0xe9b5dba5, 0x8189dbbc,
    0x3956c25b, 0xf348b538, 0x59f111f1, 0xb605d019, 0x923f82a4, 0xaf194f9b, 0xab1c5ed5, 0xda6d8118,
    0xd807aa98, 0xa3030242, 0x12835b01, 0x45706fbe, 0x243185be, 0x4ee4b28c, 0x550c7dc3, 0xd5ffb4e2,
    0x72be5d74, 0xf27b896f, 0x80deb1fe, 0x3b1696b1, 0x9bdc06a7, 0x25c71235, 0xc19bf174, 0xcf692694,
    0xe49b69c1, 0x9ef14ad2, 0xefbe4786, 0x384f25e3, 0x0fc19dc6, 0x8b8cd5b5, 0x240ca1cc, 0x77ac9c65,
    0x2de92c6f, 0x592b0275, 0x4a7484aa, 0x6ea6e483, 0x5cb0a9dc, 0xbd41fbd4, 0x76f988da, 0x831153b5,
    0x983e5152, 0xee66dfab, 0xa831c66d, 0x2db43210, 0xb00327c8, 0x98fb213f, 0xbf597fc7, 0xbeef0ee4,
    0xc6e00bf3, 0x3da88fc2, 0xd5a79147, 0x930aa725, 0x06ca6351, 0xe003826f, 0x14292967, 0x0a0e6e70,
    0x27b70a85, 0x46d22ffc, 0x2e1b2138, 0x5c26c926, 0x4d2c6dfc, 0x5ac42aed, 0x53380d13, 0x9d95b3df,
    0x650a7354, 0x8baf63de, 0x766a0abb, 0x3c77b2a8, 0x81c2c92e, 0x47edaee6, 0x92722c85, 0x1482353b,
    0xa2bfe8a1, 0x4cf10364, 0xa81a664b, 0xbc423001, 0xc24b8b70, 0xd0f89791, 0xc76c51a3, 0x0654be30,
    0xd192e819, 0xd6ef5218, 0xd6990624, 0x5565a910, 0xf40e3585, 0x5771202a, 0x106aa070, 0x32bbd1b8,
    0x19a4c116, 0xb8d2d0c8, 0x1e376c08, 0x5141ab53, 0x2748774c, 0xdf8eeb99, 0x34b0bcb5, 0xe19b48a8,
    0x391c0cb3, 0xc5c95a63, 0x4ed8aa4a, 0xe3418acb, 0x5b9cca4f, 0x7763e373, 0x682e6ff3, 0xd6b2b8a3,
    0x748f82ee, 0x5defb2fc, 0x78a5636f, 0x43172f60, 0x84c87814, 0xa1f0ab72, 0x8cc70208, 0x1a6439ec,
    0x90befffa, 0x23631e28, 0xa4506ceb, 0xde82bde9, 0xbef9a3f7, 0xb2c67915, 0xc67178f2, 0xe372532b,
    0xca273ece, 0xea26619c, 0xd186b8c7, 0x21c0c207, 0xeada7dd6, 0xcde0eb1e, 0xf57d4f7f, 0xee6ed178,
    0x06f067aa, 0x72176fba, 0x0a637dc5, 0xa2c898a6, 0x113f9804, 0xbef90dae, 0x1b710b35, 0x131c471b,
    0x28db77f5, 0x23047d84, 0x32caab7b, 0x40c72493, 0x3c9ebe0a, 0x15c9bebc, 0x431d67c4, 0x9c100d4c,
    0x4cc5d4be, 0xcb3e42b6, 0x597f299c, 0xfc657e2a, 0x5fcb6fab, 0x3ad6faec, 0x6c44198c, 0x4a475817,
}

-- Compute carry with bit operations so the password-derived words never
-- determine a branch. For long sums, accumulate the low word in two halves.
local function add(x, xl, y, yl)
    local lo = (xl + yl) & mask
    local carry = ((xl & yl) | ((xl | yl) & ~lo)) >> 31
    return (x + y + carry) & mask, lo
end

local function sum4(a, al, b, bl, c, cl, d, dl)
    local bottom = (al & 65535) + (bl & 65535) + (cl & 65535) + (dl & 65535)
    local top = (al >> 16) + (bl >> 16) + (cl >> 16) + (dl >> 16) + (bottom >> 16)
    return (a + b + c + d + (top >> 16)) & mask, (al + bl + cl + dl) & mask
end

local function sum5(a, al, b, bl, c, cl, d, dl, e, el)
    local bottom = (al & 65535) + (bl & 65535) + (cl & 65535) + (dl & 65535) + (el & 65535)
    local top = (al >> 16) + (bl >> 16) + (cl >> 16) + (dl >> 16) + (el >> 16) + (bottom >> 16)
    return (a + b + c + d + e + (top >> 16)) & mask, (al + bl + cl + dl + el) & mask
end

-- Compute (ROTR n1 xor ROTR n2 xor ROTR n3) in halves. A rotate
-- past bit 32 swaps the inputs. See FIPS 180-4 §4.1.3.
local function sigma0(x, y)
    return ((x >> 28) ~ (y << 4) ~ (y >> 2) ~ (x << 30) ~ (y >> 7) ~ (x << 25)) & mask
end
local function sigma1(x, y)
    return ((x >> 14) ~ (y << 18) ~ (x >> 18) ~ (y << 14) ~ (y >> 9) ~ (x << 23)) & mask
end

-- Reuse the message schedule for each call. Only its first 16 entries
-- are replaced with the digest. The padding stays in place for U2..Uc.
local function compress(state, w)
    for i = 33, 159, 2 do
        local x, y, u, v = w[i-30], w[i-29], w[i-4], w[i-3]
        local s0 = ((x >> 1) ~ (y << 31) ~ (x >> 8) ~ (y << 24) ~ (x >> 7)) & mask
        local s0l = ((y >> 1) ~ (x << 31) ~ (y >> 8) ~ (x << 24) ~ (y >> 7) ~ (x << 25)) & mask
        local s1 = ((u >> 19) ~ (v << 13) ~ (v >> 29) ~ (u << 3) ~ (u >> 6)) & mask
        local s1l = ((v >> 19) ~ (u << 13) ~ (u >> 29) ~ (v << 3) ~ (v >> 6) ~ (u << 26)) & mask
        w[i], w[i+1] = sum4(w[i-32], w[i-31], s0, s0l, w[i-14], w[i-13], s1, s1l)
    end

    local a, al, b, bl, c, cl, d, dl, e, el, f, fl, g, gl, h, hl = table.unpack(state, 1, 16)
    for i = 1, 159, 2 do
        local t, tl = sum5(h, hl, sigma1(e, el), sigma1(el, e),
            g ~ (e & (f ~ g)), gl ~ (el & (fl ~ gl)), k[i], k[i+1], w[i], w[i+1])
        local u, ul = add(sigma0(a, al), sigma0(al, a),
            (a & b) ~ (c & (a ~ b)), (al & bl) ~ (cl & (al ~ bl)))
        h, hl, g, gl, f, fl = g, gl, f, fl, e, el
        e, el = add(d, dl, t, tl)
        d, dl, c, cl, b, bl = c, cl, b, bl, a, al
        a, al = add(t, tl, u, ul)
    end
    w[1], w[2] = add(state[1], state[2], a, al)
    w[3], w[4] = add(state[3], state[4], b, bl)
    w[5], w[6] = add(state[5], state[6], c, cl)
    w[7], w[8] = add(state[7], state[8], d, dl)
    w[9], w[10] = add(state[9], state[10], e, el)
    w[11], w[12] = add(state[11], state[12], f, fl)
    w[13], w[14] = add(state[13], state[14], g, gl)
    w[15], w[16] = add(state[15], state[16], h, hl)
end

local function prefix(key, pad, w)
    for i = 1, 32 do
        local word = i <= 8 and string.unpack(">I4", key, 4 * i - 3) or 0
        w[i] = word ~ pad
    end
    compress(iv, w)
    return table.move(w, 1, 16, 1, {})
end

local function derive(ph1, salt, step)
    assert(#ph1 == 32 and #salt > 0 and #salt <= 256, "invalid SRP KDF parameters")
    local w = {}
    local inner = prefix(ph1, 0x36363636, w)
    local outer = prefix(ph1, 0x5c5c5c5c, w)

    -- First inner hash includes INT_32_BE(1) and the previous 128-byte pad.
    local data = salt .. "\0\0\0\1"
    data = data .. "\128" .. ("\0"):rep((111 - #data) % 128 + 12)
        .. string.pack(">I4", (128 + #data) * 8)
    local state = inner
    for pos = 1, #data, 128 do
        for i = 1, 32 do w[i] = string.unpack(">I4", data, pos + 4 * (i-1)) end
        compress(state, w)
        if pos + 128 <= #data then state = table.move(w, 1, 16, 1, {}) end
    end

    -- Each subsequent SHA-512 input is a 128-byte pad followed by a digest.
    w[17], w[32] = 0x80000000, (128 + 64) * 8
    for i = 18, 31 do w[i] = 0 end
    compress(outer, w)
    local result = table.move(w, 1, 16, 1, {})
    for i = 2, 100000 do
        compress(inner, w)
        compress(outer, w)
        for j = 1, 16 do result[j] = result[j] ~ w[j] end
        if step and i % 16 == 0 then step() end
    end
    return string.pack(">" .. ("I4"):rep(16), table.unpack(result))
end

return {derive = derive}
