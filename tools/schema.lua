-- Generate the data-only schema bundled in the XTApp. Run with tools/schema.sh.
local methods = {}
for name in ([[
  initConnection invokeWithLayer invokeWithoutUpdates
  help.getConfig help.getNearestDc
  auth.sendCode auth.resendCode auth.cancelCode auth.signIn auth.logOut
  auth.exportLoginToken auth.importLoginToken auth.checkPassword
  auth.exportAuthorization auth.importAuthorization
  account.getPassword account.updateStatus
  contacts.resolveUsername contacts.getContacts users.getUsers users.getFullUser
  updates.getState updates.getDifference updates.getChannelDifference
  messages.getDialogs messages.getPeerDialogs messages.getHistory messages.getMessages
  messages.getDiscussionMessage messages.getReplies messages.readDiscussion
  messages.sendMessage messages.readHistory messages.setTyping
  messages.getSponsoredMessages messages.viewSponsoredMessage
  messages.clickSponsoredMessage messages.reportSponsoredMessage
  messages.getCustomEmojiDocuments messages.getForumTopics messages.getForumTopicsByID
  messages.getMessagesViews messages.search messages.sendReaction
  messages.getChats messages.getFullChat channels.getChannels channels.getFullChannel
  channels.getMessages channels.readHistory channels.exportMessageLink upload.getFile
]]):gmatch('%S+') do methods[name] = true end

-- A field token is name:[bit][v]type. Bits 32–63 belong to flags2.
local primitive = {int='i', long='l', int256='z', double='d', string='s', bytes='b',
    ['true']='t', ['#']='#', ['!X']='q', Bool='B'}
local function type_code(kind)
    local vector = kind:match('^Vector<(.+)>$')
    kind = vector or kind
    assert(primitive[kind] or kind:match('^[%w_.]*%u[%w_]*$'), kind)
    return (vector and 'v' or '') .. (primitive[kind] or 'o' .. kind)
end

local function field(token)
    local name, kind = token:match('^([%w_]+):(.+)$')
    assert(name, token)
    local flag, bit, optional = kind:match('^(flags2?)%.(%d+)%?(.+)$')
    if flag then
        assert(tonumber(bit) < 32)
        bit = tonumber(bit) + (flag == 'flags2' and 32 or 0)
        kind = optional
    end
    return name .. ':' .. (bit or '') .. type_code(kind)
end

local layer, functions
local extended = arg[2] == '--extended'
local buckets, names, ids = {}, {}, {}
for i = 0, 63 do buckets[i] = {} end
for line in io.lines((assert(arg[1], 'expected path to api.tl'))) do
    if line == '---functions---' then
        functions = true
    elseif line:match('^// LAYER') then
        layer = assert(line:match('^// LAYER (%d+)$'))
    elseif line ~= '' and not line:match('^//') and not line:match('^vector#') then
        local name, id, fields, result = line:match('^([%w_.]+)#(%x+)(.-) = ([%w_.<>]+);$')
        assert(name, line)
        local extra = functions and not methods[name] or false
        if extended == extra then
            id = ('0'):rep(8 - #id) .. id
            assert(not ids[id] and not names[name], name)
            ids[id], names[name] = true, true
            local kind = functions and ('q' .. type_code(result)) or ('o' .. result)
            local row = {id, name, kind}
            for token in fields:gmatch('%S+') do
                if token ~= '{X:Type}' then row[#row+1] = field(token) end
            end
            local bucket = buckets[tonumber(id:sub(1, 2), 16) // 4]
            bucket[#bucket+1] = table.concat(row, ' ')
        end
    end
end
if not extended then
    for name in pairs(methods) do assert(names[name], 'unknown method ' .. name) end
end
io.write('-- Generated from Telegram API declarations by tools/schema.sh. See docs/schema.md.\n')
io.write('return {layer = ', assert(layer), ',\n')
for i = 0, 63 do
    table.sort(buckets[i])
    -- The leading newline is a delimiter even for the first constructor.
    io.write('[', i, '] = [[\n\n', table.concat(buckets[i], '\n'), '\n]],\n')
end
io.write('}\n')
