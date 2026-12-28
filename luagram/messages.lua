-- Project a Telegram response into lightweight, UI-independent records.
local peers = require("luagram.peers")
local tl = require("luagram.tl")
local M = {}

local function classify(media)
    if not media or media._ == "messageMediaEmpty" then return "text" end
    if media._ == "messageMediaPhoto" then return "photo" end
    if media._ == "messageMediaPoll" then return "poll" end
    if media._ == "messageMediaWebPage" then return "link" end
    if media.voice then return "voice" end
    if media.video or media.round then return "video" end
    for _, attr in ipairs(media.document and media.document.attributes or {}) do
        if attr._ == "documentAttributeAudio" then return attr.voice and "voice" or "audio" end
        if attr._ == "documentAttributeSticker" then return "sticker", attr.alt end
        if attr._ == "documentAttributeVideo" then return "video" end
    end
    return "file"
end

function M.project(raw, index, fallback)
    if raw._ == "messageEmpty" then return end
    local p = peers.resolve(index, raw.peer_id, fallback)
    if not p then return end
    local media = raw.media
    local protected = p.protected or raw.noforwards or raw.ttl_period or (media and media.ttl_seconds)
    local kind, alt = classify(media)
    if raw._ == "messageService" then kind = "service" end
    local link, target
    if not protected and media then link, target = peers.link(p, raw.id) end
    -- Telegram puts a standard emoji directly in the text for custom emoji.
    -- Keep entity offsets in UTF-16 units, as supplied by the protocol.
    return {
        id = raw.id, peer = p, from = peers.resolve(index, raw.from_id),
        date = raw.date, edited = raw.edit_date, outgoing = raw.out or false,
        text = raw.message or "", entities = raw.entities, kind = kind, alt = alt,
        reply_to = raw.reply_to and raw.reply_to.reply_to_msg_id,
        comments = raw.replies and raw.replies.comments, media = media,
        link = link, link_target = target, action = raw.action,
        protected = not not protected, ttl = raw.ttl_period, reactions = raw.reactions,
    }
end

function M.page(result, peer)
    local index, items, before = peers.index(result), {}
    for _, raw in ipairs(result.messages) do
        local item = M.project(raw, index, peer)
        if item then items[#items + 1] = item end
        if raw.id > 0 then before = raw.id end
    end
    return { items = items, before = before, pts = result.pts, count = result.count }
end

function M.dialogs(result)
    local index, items, dates = peers.index(result), {}, {}
    for _, msg in ipairs(result.messages) do
        local p = peers.reference(msg.peer_id)
        if p then dates[peers.key(p) .. "/" .. msg.id] = msg.date end
    end
    local next_page
    for _, d in ipairs(result.dialogs) do
        local p = d._ == "dialog" and peers.resolve(index, d.peer)
        if p then
            local date = dates[peers.key(p) .. "/" .. d.top_message]
            items[#items + 1] = { peer = p, unread = d.unread_count, read_id = d.read_inbox_max_id,
                top_id = d.top_message, pts = d.pts, pinned = d.pinned, date = date }
            if d.pinned and not next_page then next_page = { date = 0, id = 0 } end
            if date and not d.pinned and pcall(peers.input, p) then
                next_page = { date = date, id = d.top_message, peer = p }
            end
        end
    end
    return { items = items, next_page = result._ == "messages.dialogsSlice" and next_page or nil }
end

function M.random_id(io, supplied)
    if supplied then return tl.long(supplied) end
    local raw = io.random(8)
    assert(type(raw) == "string" and #raw == 8, "missing secure randomness")
    return raw
end

return M
