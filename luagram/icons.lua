-- Monochrome symbols on a 24-unit grid. Three numbers describe a circle
-- (cx, cy, r), longer arrays describe open or closed polylines.
local shapes = {
    text = {
        { 2,3, 21,3, 21,17, 10,17, 5,21, 5,17, 2,17, 2,3 },
        { 6,8, 17,8 }, { 6,12, 13,12 },
    },
    photo = {
        { 2,3, 21,3, 21,20, 2,20, 2,3 },
        { 2,17, 8,11, 12,15, 15,12, 21,18 }, { 15,8,2 },
    },
    video = { { 12,12,10 }, { 10,7, 17,12, 10,17, 10,7 } },
    audio = { { 6,18,3 }, { 17,15,3 }, { 9,18, 9,6, 20,3, 20,15 }, { 9,10, 20,7 } },
    voice = {
        { 9,5, 12,2, 15,5, 15,11, 12,14, 9,11, 9,5 },
        { 5,10, 5,13, 9,17, 15,17, 19,13, 19,10 }, { 12,17, 12,21 }, { 8,21, 16,21 },
    },
    file = {
        { 4,2, 14,2, 20,8, 20,21, 4,21, 4,2 }, { 14,2, 14,8, 20,8 },
        { 8,12, 16,12 }, { 8,16, 14,16 },
    },
    sticker = { { 12,12,10 }, { 8,9,1 }, { 16,9,1 }, { 7,14, 10,17, 14,17, 17,14 } },
    poll = { { 3,2, 3,20, 21,20 }, { 8,15, 8,10 }, { 13,15, 13,4 }, { 18,15, 18,8 } },
    link = { { 10,5, 3,5, 3,21, 19,21, 19,14 }, { 9,14, 20,3 }, { 12,3, 20,3, 20,11 } },
    service = { { 12,12,10 }, { 12,7,1 }, { 10,11, 12,11, 12,17 }, { 9,17, 15,17 } },
    private = { { 12,7,5 }, { 3,21, 3,18, 8,15, 16,15, 21,18, 21,21 } },
    group = {
        { 8,7,4 }, { 2,21, 2,17, 6,14, 10,14, 14,17, 14,21 },
        { 17,8,3 }, { 15,14, 18,14, 21,17, 21,21 },
    },
    channel = {
        { 2,8, 8,8, 19,3, 19,18, 8,13, 2,13, 2,8 },
        { 8,8, 8,13, 11,21, 7,21, 4,13 },
    },
    unread = { { 2,5, 21,5, 21,19, 2,19, 2,5 }, { 2,5, 12,13, 21,5 } },
    reply = { { 9,4, 2,11, 9,18 }, { 2,11, 14,11, 19,14, 21,19 } },
}

local M = {}

function M.label(kind)
    return "[" .. (shapes[kind] and kind or "message") .. "]"
end

-- Return the text fallback when there is no matching symbol or canvas.
function M.draw(g, kind, x, y, size)
    size = size or 24
    local shape = shapes[kind]
    if not shape or not g or not g.polyline or not g.circle or type(size) ~= "number"
        or size < 16 or size > 96 or size % 1 ~= 0 then
        return nil, M.label(kind)
    end
    local function scaled(value) return (value * size + 12) // 24 end
    local style = { line_width = scaled(2) }
    for _, part in ipairs(shape) do
        local _, err
        if #part == 3 then
            _, err = g:circle(x + scaled(part[1]), y + scaled(part[2]), scaled(part[3]), style)
        else
            local points = {}
            for i = 1, #part, 2 do
                points[i], points[i + 1] = x + scaled(part[i]), y + scaled(part[i + 1])
            end
            _, err = g:polyline(points, style)
        end
        if err then return nil, M.label(kind) end
    end
    return true
end

return M
