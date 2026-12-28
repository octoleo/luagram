-- Byte streams. The caller owns filenames, storage, cancellation and playback.
local tl = require("luagram.tl")
local Media = {}
Media.__index = Media
local chunk = 32768

-- Trampoline for either synchronous or asynchronous transports. A synchronous
-- sink may consume thousands of chunks without nesting thousands of callbacks.
local function transfer(step, done)
    local active, again, finished
    local function finish(...)
        if finished then return end
        finished = true
        return done(...)
    end
    local function resume()
        if finished then return end
        if active then again = true return end
        active = true
        repeat
            again = false
            step(resume, finish)
        until not again or finished
        active = false
    end
    resume()
end

function Media:preview(item, width, height)
    return require("luagram.preview").decode(self.client.io, item, width, height)
end

local function file_location(media, thumb)
    local file = media.photo or media.document
    if not file or not file.file_reference then return nil, "file_unavailable" end
    local size
    local selected = thumb
    if media.photo or thumb then
        for _, variant in ipairs(file.sizes or file.thumbs or {}) do
            local n = variant.size or (variant.sizes and variant.sizes[#variant.sizes])
            if n and ((thumb and variant.type == thumb) or (not thumb and n > (size or 0))) then
                size = n
                selected = variant.type
            end
        end
        if not size then return nil, "size_unavailable" end
    else
        size = math.tointeger(tonumber(tl.decimal(file.size)))
    end
    if not size or size <= 0 or size > 0x7fffffff then return nil, "unsupported_size" end
    return { _ = media.photo and "inputPhotoFileLocation" or "inputDocumentFileLocation",
        id = file.id, access_hash = file.access_hash, file_reference = file.file_reference,
        thumb_size = selected or "" }, size, file.dc_id
end

-- sink(bytes, offset) must acknowledge each successful write with true.
function Media:download(item, options, sink, done)
    local media = item.media or {}
    if item.protected or media.ttl_seconds then return done(nil, "protected_media") end
    local location, size, dc = file_location(media, options.thumb)
    if not location then return done(nil, size) end
    if size > (options.max_bytes or 16777216) then return done(nil, "size_limit") end
    if dc ~= self.client.dc then return done(nil, "FILE_MIGRATE_" .. dc) end
    local offset = options.offset or 0
    assert(math.type(offset) == "integer" and offset >= 0 and offset < size and offset % chunk == 0,
        "invalid resume offset")
    return transfer(function(next_part, finish)
        self.client:request({ _ = "upload.getFile", location = location,
            offset = tl.long(tostring(offset)), limit = chunk }, function(result, err, code)
            if not result then return finish(nil, err, code) end
            if result._ ~= "upload.file" then return finish(nil, "unsupported_file_redirect") end
            local data = result.bytes
            if #data ~= math.min(chunk, size - offset) then return finish(nil, "invalid_chunk") end
            if sink(data, offset) ~= true then return finish(nil, "sink_stopped") end
            offset = offset + #data
            if offset == size then return finish(size) end
            return next_part()
        end)
    end, done)
end

local function hex(bytes)
    return (bytes:gsub(".", function(c) return string.format("%02x", c:byte()) end))
end

-- source(offset, count) returns an exact chunk. Telegram still requires MD5
-- metadata for small inputFile values. It is never the transport authenticator.
function Media:upload(options, source, done)
    local size, name, io = options.size, options.name, self.client.io
    assert(math.type(size) == "integer" and size > 0 and size <= 0x7fffffff, "invalid file size")
    assert(type(name) == "string" and #name > 0 and not name:find("[/\\%c]"), "invalid name")
    local parts = (size - 1) // chunk + 1
    if parts > (options.max_parts or 4000) then return done(nil, "too_many_parts") end
    local big = size > 10485760
    local md5 = options.md5
    local digest
    if not big and not md5 and io.md5_new then digest = io.md5_new() end
    if not big and not digest and not (type(md5) == "string" and #md5 == 32 and md5:match("^%x+$")) then
        return done(nil, "md5_required")
    end
    local id, part = io.random(8), 0
    return transfer(function(next_part, finish)
        local offset = part * chunk
        local n = math.min(chunk, size - offset)
        local bytes = source(offset, n)
        if type(bytes) ~= "string" or #bytes ~= n then return finish(nil, "invalid_source") end
        if digest then digest(bytes) end
        self.client:request({
            _ = big and "upload.saveBigFilePart" or "upload.saveFilePart",
            file_id = id, file_part = part, file_total_parts = big and parts or nil, bytes = bytes,
        }, function(ok, err, code)
            if not ok then return finish(nil, err or "upload_refused", code) end
            part = part + 1
            if part < parts then return next_part() end
            if digest then md5 = hex(digest()) end
            local file = { _ = big and "inputFileBig" or "inputFile", id = id, parts = parts, name = name }
            if not big then file.md5_checksum = md5:lower() end
            return finish(file)
        end)
    end, done)
end

function Media:attachment(file, options)
    if options.photo then return { _ = "inputMediaUploadedPhoto", file = file } end
    local attributes = { { _ = "documentAttributeFilename", file_name = file.name } }
    for _, attr in ipairs(options.attributes or {}) do attributes[#attributes + 1] = attr end
    return { _ = "inputMediaUploadedDocument", file = file, attributes = attributes,
        mime_type = options.mime_type or "application/octet-stream" }
end

function Media.new(client)
    return setmetatable({ client = client }, Media)
end

return Media
