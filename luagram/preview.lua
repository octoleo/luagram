-- Telegram photoStrippedSize v1 uses baseline JPEG, 4:2:0, quality 20.
-- Generate the standard 623-byte JFIF prefix with ImageMagick and libjpeg:
-- magick -size 1x1 xc:red -sampling-factor 2x2 -quality 20 \
--   -define jpeg:optimize-coding=false jpg:- | head -c623 | od -An -tx1 -v
local prefix = ([[
ffd8ffe000104a46494600010100000100010000ffdb004300281c1e231e19282321232d2b28303c64413c37373c7b58
5d4964918099968f808c8aa0b4e6c3a0aadaad8a8cc8ffcbdaeef5ffffff9bc1fffffffaffe6fdfff8ffdb0043012b2d
2d3c353c76414176f8a58ca5f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8f8
f8f8f8f8f8f8f8f8f8f8f8f8f8f8ffc00011080001000103012200021101031101ffc4001f0000010501010101010100
000000000000000102030405060708090a0bffc400b5100002010303020403050504040000017d010203000411051221
31410613516107227114328191a1082342b1c11552d1f02433627282090a161718191a25262728292a3435363738393a
434445464748494a535455565758595a636465666768696a737475767778797a838485868788898a9293949596979899
9aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4c5c6c7c8c9cad2d3d4d5d6d7d8d9dae1e2e3e4e5e6e7e8e9eaf1
f2f3f4f5f6f7f8f9faffc4001f0100030101010101010101010000000000000102030405060708090a0bffc400b51100
020102040403040705040400010277000102031104052131061241510761711322328108144291a1b1c109233352f015
6272d10a162434e125f11718191a262728292a35363738393a434445464748494a535455565758595a63646566676869
6a737475767778797a82838485868788898a92939495969798999aa2a3a4a5a6a7a8a9aab2b3b4b5b6b7b8b9bac2c3c4
c5c6c7c8c9cad2d3d4d5d6d7d8d9dae2e3e4e5e6e7e8e9eaf2f3f4f5f6f7f8f9faffda000c03010002110311003f00
]]):gsub("%s", ""):gsub("..", function(v) return string.char(tonumber(v, 16)) end)

local function expand(bytes)
    if #bytes < 4 or #bytes > 16384 or bytes:byte(1) ~= 1 then return end
    local height, width = bytes:byte(2, 3)
    if width == 0 or height == 0 then return end
    return prefix:sub(1, 164) .. string.char(height, 0, width)
        .. prefix:sub(168) .. bytes:sub(4) .. "\xff\xd9"
end

-- An explicit user request can use the embedded preview even when offline.
-- Do not reveal a spoiler or disappearing image with an automatic preview.
local function decode(io, item, width, height)
    if not io.image then return nil, "image_unavailable" end
    local media = item.media
    if not media or media.spoiler or media.ttl_seconds then return nil, "preview_unavailable" end
    local sizes = media.photo and media.photo.sizes or media.document and media.document.thumbs
    local stripped
    for _, size in ipairs(sizes or {}) do
        if size._ == "photoCachedSize" then return io.image(size.bytes, width, height) end
        if size._ == "photoStrippedSize" then stripped = expand(size.bytes) end
    end
    if stripped then return io.image(stripped, width, height) end
    return nil, "preview_unavailable"
end

return { decode = decode }
