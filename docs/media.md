# Media and previews

Call `local media = client:media()` when a feature needs transfers.
Text-only consumers can omit this step. Transferring bytes and playing
audio or video are separate responsibilities.

## Show a preview

`media:preview(item, 128, 128)` passes an embedded JPEG to the adapter's
`image(bytes, width, height)`. It handles cached thumbnails and Telegram
version 1 stripped JPEGs without a download. For spoilers, disappearing
media, missing thumbnails or unavailable decoders it returns nil and a
reason. An XTApp host can draw the resulting handle in grayscale where
supported. Release handles when the view changes. See [XTApp](xtapp.md).

For items with media, `item.link` may point to the Telegram message.
`link_target == "message"` identifies a public or membership-restricted
channel or supergroup link. `"chat"` opens a username and does not select a
particular message. Private chats and basic groups have no universal public
per-message URL. When no link exists, offer the chat name and date to find
the item in Telegram. Respect protected and disappearing content. A link
does not grant membership. See [Telegram message links](https://core.telegram.org/api/links#message-links).

## Download

The host owns the destination. This example writes to an already open
binary stream. Choose your own destination path and discard incomplete files
after a failed transfer.

```lua
local function save(client, item, stream, done)
    client:media():download(item, { max_bytes = 8388608 }, function(bytes)
        return stream:write(bytes) ~= nil
    end, done)
end

return save
```

`download(item, options, sink, done)` requests one 32 KiB part at a time.
The sink accepts `bytes, offset` and returns true after a successful write.
Returning false stops the transfer. Success returns the final file length.
Options include `max_bytes` (16 MiB by default), a 32 KiB aligned resume
`offset` and `thumb` for a specific downloadable size such as `"s"`.
The default is the largest photo or the original document. Files include
documents, audio and video. The portable helper accepts sizes through
2,147,483,647 bytes. It rejects protected and temporary downloads.

A `FILE_MIGRATE_N` response requires another authorized client on DC N.
Handle `FILE_REFERENCE_EXPIRED` by fetching the message again. Redirects to
a CDN need separate support. Use TDLib for automatic DC and CDN handling.
Always validate the received file type and limit decoded dimensions in the
host. Never derive a local path from an untrusted attachment name.

## Upload and send

The source supplies exactly the requested number of bytes or nil to stop.
Prepare the attachment first. Sending is an explicit second operation.

```lua
local function prepare_text_file(client, text, done)
    local media = client:media()
    media:upload({ name = "note.txt", size = #text }, function(offset, count)
        return text:sub(offset + 1, offset + count)
    end, function(file, err, code)
        if not file then return done(nil, err, code) end
        done(media:attachment(file, { mime_type = "text/plain" }))
    end)
end

return prepare_text_file
```

After user confirmation, call
`client:send(peer, caption, { media = attachment }, done)`. Use
`{ photo = true }` for a photo, or supply `mime_type` and a list of
Telegram document `attributes` for other media. For example, a voice note
uses a supported audio format and a `documentAttributeAudio` with
`voice = true` and its duration.

Files through 10 MiB require Telegram's hexadecimal MD5 metadata. Linux
computes it incrementally. Other hosts can supply `options.md5` or implement
`adapter.md5_new()`, returning a function which consumes chunks and returns
16 raw bytes when called without arguments. Larger files use
`upload.saveBigFilePart`. LuaGram defaults to 4,000 parts. Set `max_parts`
from the current account configuration. At 32 KiB per part, 4,000 parts
allow 125 MiB. This size keeps each request within the portable transport
limit. Use [TDLib](tdlib.md) for larger transfers.

See [Telegram's file API](https://core.telegram.org/api/files) and
[file reference handling](https://core.telegram.org/api/file_reference).
