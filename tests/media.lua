local t = require("tests.support")()
local media = t.client:media()
local tl = require("luagram.tl")
local photo = {
    _ = "photo", id = tl.long("43"), access_hash = tl.long("34"), file_reference = "ref", dc_id = 2,
    sizes = {
        { _ = "photoStrippedSize", bytes = "\1\12\20abc" },
        { _ = "photoSize", type = "s", size = 18 },
        { _ = "photoSizeProgressive", type = "x", sizes = { 16, 32769 } },
    },
}
local item = { media = { _ = "messageMediaPhoto", photo = photo } }
t.io.image = function(bytes, w, h)
    assert(bytes:sub(1, 2) == "\xff\xd8" and bytes:sub(-5) == "abc\xff\xd9")
    assert(bytes:byte(165) == 12 and bytes:byte(167) == 20)
    return { width = w, height = h }
end
assert(media:preview(item, 48, 64).width == 48)
item.media.spoiler = true
assert(not media:preview(item))
item.media.spoiler = nil
local function reply(query)
    local data = query.location.thumb_size == "s" and ("s"):rep(18)
        or (tl.decimal(query.offset) == "0" and ("a"):rep(32768) or "b")
    return { _ = "upload.file", bytes = data, type = { _ = "storage.fileUnknown" }, mtime = 0 }
end
local bytes = ""
local function sink(chunk, start)
    assert(start == #bytes)
    bytes = bytes .. chunk
    return true
end
media:download(item, {}, sink, t:expect("upload.getFile", reply))
assert(t:ok() == 32769 and #bytes == 32769 and bytes:sub(-1) == "b")
bytes = ""
t.defer = true
media:download(item, { thumb = "s" }, sink, t:expect("upload.getFile", reply))
assert(not t.done)
t.pending()
assert(t:ok() == 18 and #bytes == 18)
t.defer = false
media:download(item, { max_bytes = 17 }, sink, t:expect("upload.getFile", reply))
assert(t.error == "size_limit")
item.protected = true
media:download(item, {}, sink, t:expect("upload.getFile", reply))
assert(t.error == "protected_media")
item.protected = nil
photo.dc_id = 3
media:download(item, {}, sink, t:expect("upload.getFile", reply))
assert(t.error == "FILE_MIGRATE_3")
photo.dc_id = 2
media:download(item, { offset = 32768 }, function() return false end, t:expect("upload.getFile", reply))
assert(t.error == "sink_stopped")
local doc = { media = { document = {
    id = photo.id, access_hash = photo.access_hash, file_reference = "b", size = tl.long("1"), dc_id = 2,
} } }
media:download(doc, {}, sink, t:expect("upload.getFile", reply))
assert(t.error == "invalid_chunk" and t.query.location._ == "inputDocumentFileLocation")
local small = { size = 32769, name = "test.txt" }
local function source(_, n) return ("x"):rep(n) end
media:upload(small, source, t:expect("upload.saveFilePart", true))
assert(t.error == "md5_required")
t.io.md5_new = function()
    local count = 0
    return function(data)
        if data then count = count + #data return end
        assert(count == 32769)
        return ("\xab"):rep(16)
    end
end
media:upload(small, source, t:expect("upload.saveFilePart", true))
local file = t:ok()
assert(file.md5_checksum == ("ab"):rep(16) and file.parts == 2 and t.query.file_part == 1)
assert(media:attachment(file, { photo = true })._ == "inputMediaUploadedPhoto")
local uploaded = media:attachment(file, { mime_type = "text/plain" })
t.client:send({ kind = "user", self = true }, "", { media = uploaded },
    t:expect("messages.sendMedia", { _ = "updatesTooLong" }))
assert(t:ok() and t.query.media.attributes[1].file_name == "test.txt")
media:upload(small, function() end, t:expect("upload.saveFilePart", true))
assert(t.error == "invalid_source")
media:upload(small, source, t:expect("upload.saveFilePart", false))
assert(t.error == "upload_refused")
media:upload({ size = 200000000, name = "large" }, source, t:expect("upload.saveBigFilePart", true))
assert(t.error == "too_many_parts")
media:upload({ size = 10485761, name = "video.mp4" }, source, t:expect("upload.saveBigFilePart", true))
assert(t:ok()._ == "inputFileBig" and t.query.file_total_parts == 321)
print("Media stream and preview checks passed")
