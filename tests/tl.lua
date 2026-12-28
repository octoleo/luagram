local tl = require('luagram.tl')
local function hex(s)
    return (s:gsub('%s', ''):gsub('..', function(byte) return string.char(tonumber(byte, 16)) end))
end
local function rejects(fn, ...)
    assert(not pcall(fn, ...), 'malformed TL value was accepted')
end
local function roundtrip(value)
    local data = tl.encode(value)
    local copy = tl.decode(data)
    assert(tl.encode(copy) == data)
    return copy
end
assert(tl.layer == 237)

-- Fixed TL wire fixtures, independent of the descriptor generator.
assert(tl.encode({_ = 'updates.getState'}) == hex('2a88d4ed'))
local state = tl.decode(hex('3e2a6ca5 01000000 00000000 07000000 02000000 13000000'),
    'updates.getState')
assert(state._ == 'updates.state' and state.pts == 1 and state.qts == 0)
assert(state.date == 7 and state.seq == 2 and state.unread_count == 19)
local zero = ('\0'):rep(8)
local dialogs = {_ = 'messages.getDialogs', exclude_pinned = true, folder_id = 1,
    offset_date = 0, offset_id = 0, offset_peer = {_ = 'inputPeerEmpty'}, limit = 10, hash = zero}
assert(tl.encode(dialogs) == hex([[
    4fcbf4a0 03000000 01000000 00000000 00000000 ea183b7f 0a000000 00000000 00000000
]]))
local send = {_ = 'messages.sendMessage', silent = true, peer = {_ = 'inputPeerSelf'},
    reply_to = {_ = 'inputReplyToMessage', reply_to_msg_id = 42},
    message = 'Hi', random_id = tl.long('-1')}
assert(tl.encode(send) == hex([[
    628ff4fe 21000000 c97ea07d 70adc175 00000000 2a000000 02486900 ffffffff ffffffff
]]))
local login = {_ = 'auth.exportLoginToken', api_id = 123, api_hash = 'test', except_ids = {}}
assert(tl.encode(login) == hex('fe85e0b7 7b000000 04746573 74000000 15c4b51c 00000000'))
local wrapped = {_ = 'invokeWithLayer', layer = tl.layer, query = {_ = 'initConnection',
    api_id = 123, device_model = 'X4', system_version = 'XTApp', app_version = '1',
    system_lang_code = 'en', lang_pack = '', lang_code = 'en', query = login}}
assert(roundtrip(wrapped).query.query.api_hash == 'test')
local token_bytes = hex('80199f62 ff000000 0200ff00')
assert(tl.decode(token_bytes, wrapped).token == '\0\xff')
rejects(tl.decode, token_bytes, dialogs)
assert(tl.decode(hex('379779bc'), 'channels.readHistory') == false)
assert(tl.decode(hex('b5757299')) == true)
assert(tl.encode({_ = 'users.getUsers', id = {{_ = 'inputUserSelf'}}})
    == hex('48a5910d 15c4b51c 01000000 3fb1c1f7'))
local vector = hex('15c4b51c 01000000')
local user = vector .. hex('7a4bbcd3 01000000 00000000')
assert(tl.decode(user)[1]._ == 'userEmpty')
assert(tl.decimal(tl.decode(user, 'users.getUsers')[1].id) == '1')
assert(tl.decode(vector .. hex('feffffff'), 'contacts.getContactIDs')[1] == -2)
assert(tl.decode(vector .. hex('02656e00'), 'messages.getTranscriptionLangs')[1] == 'en')
local longs = hex('15c4b51c 02000000 ffffffff ffffffff 01000000 00000000')
wrapped.query.query = {_ = 'messages.receivedQueue', max_qts = 1}
assert(tl.decimal(tl.decode(longs, wrapped)[1]) == '-1')
assert(tl.decimal(tl.decode(longs, 'photos.deletePhotos')[2]) == '1')
assert(tl.encode({tl.long('-1'), tl.long('1')}, wrapped) == longs)
assert(tl.encode({-2}, 'contacts.getContactIDs') == vector .. hex('feffffff'))
assert(tl.encode({'en'}, 'messages.getTranscriptionLangs') == vector .. hex('02656e00'))
assert(tl.encode(false, 'channels.readHistory') == hex('379779bc'))
rejects(tl.decode, longs, 'messages.setTyping')
rejects(tl.decode, user, 'upload.getFileHashes')

-- Long conversion tests cover values that cannot be represented by a double,
-- including INT64_MIN and the decimal values of real-world access hashes.
for decimal, bytes in pairs({
    ['0'] = '0000000000000000', ['-1'] = 'ffffffffffffffff',
    ['2147483648'] = '0000008000000000', ['4294967296'] = '0000000001000000',
    ['9007199254740993'] = '0100000000002000',
    ['9223372036854775807'] = 'ffffffffffffff7f',
    ['-9223372036854775808'] = '0000000000000080',
}) do
    assert(tl.long(decimal) == hex(bytes))
    assert(tl.decimal(hex(bytes)) == decimal)
end
for _, value in ipairs({'', '-', '+1', '1.0', '12 34', '18446744073709551616',
    '9223372036854775808', '-9223372036854775809', 1}) do
    rejects(tl.long, value)
end
rejects(tl.decimal, 'short')

local text = 'Hello 🌍'
local msg = roundtrip({_ = 'message', out = true, offline = true, id = 2,
    peer_id = {_ = 'peerUser', user_id = tl.long('9007199254740993')}, date = 3,
    message = text, media = {_ = 'messageMediaPhoto', photo = {_ = 'photoEmpty', id = zero}},
    entities = {{_ = 'messageEntityCustomEmoji', offset = 6, length = 2, document_id = zero}},
    views = 3, forwards = 2, effect = zero})
assert(msg.out and msg.offline and msg.message == text and msg.entities[1].length == 2)
assert(msg.media.photo._ == 'photoEmpty' and msg.effect == zero)
msg.forwards = nil
rejects(tl.encode, msg)
local settings = roundtrip({_ = 'codeSettings', token = 'ABC', app_sandbox = false})
assert(settings.app_sandbox == false and settings.token == 'ABC')
local geo = roundtrip({_ = 'geoPoint', long = -2.25, lat = 12.125, access_hash = zero})
assert(geo.long == -2.25 and geo.lat == 12.125)
for _, n in ipairs({0, 1, 2, 3, 4, 253, 254, 255, 256, 257, 65536}) do
    local token = ('x'):rep(n)
    local bytes = tl.encode({_ = 'auth.importLoginToken', token = token})
    if n < 254 then
        assert(bytes:byte(5) == n)
    else
        assert(bytes:byte(5) == 254 and string.unpack('<I3', bytes, 6) == n)
    end
    assert(#bytes % 4 == 0 and tl.decode(bytes).token == token)
end

-- Reject wrong types, noncanonical lengths and padding, unknown data, excessive
-- depth, incomplete groups of flag bits and truncation anywhere in the frame.
rejects(tl.encode, {_ = 'unknownConstructor'})
rejects(tl.encode, {_ = 'users.getUsers', id = {{_ = 'inputPeerSelf'}}})
rejects(tl.encode, {_ = 'users.getUsers', id = {[2] = {_ = 'inputUserSelf'}}})
rejects(tl.encode, {_ = 'updates.getState', pts = 3})
rejects(tl.encode, {_ = 'codeSettings', token = 'token'})
rejects(tl.encode, {_ = 'contact', user_id = zero, mutual = 0})
rejects(tl.encode, {_ = 'peerUser', user_id = 123})
rejects(tl.encode, {_ = 'auth.importLoginToken', token = ('z'):rep(262145)})
rejects(tl.decode, hex('ff000000'))
rejects(tl.decode, hex('2a88d4ed 00000000'))
rejects(tl.decode, hex('15c4b51c ffffffff'))
rejects(tl.decode, hex('15c4b51c 01100000') .. ('\0'):rep(4097 * 4))
rejects(tl.decode, hex('783d25ad 00000080'))
rejects(tl.decode, hex('e45cac95 ff000000'))
for _, length in ipairs({'ff000000', 'fe000000', '01410001', 'feffffff'}) do
    rejects(tl.decode, hex('e45cac95' .. length))
end
local data = tl.encode(wrapped)
for n = 0, #data - 1 do rejects(tl.decode, data:sub(1, n)) end
local loop = {_ = 'invokeWithoutUpdates'}
loop.query = loop
rejects(tl.encode, loop)
rejects(tl.decode, data, loop)
rejects(tl.decode, vector:rep(33) .. hex('b5757299'))
print('TL wire fixtures, bounds and 64-bit conversion passed')

-- Exercise every pinned declaration with synthetic values. Select a minimal
-- instance per result type first, so recursive objects can terminate.
local rows, names, ids = {}, {}, {}
local methods, constructors = 0, 0
for _, source in ipairs({'luagram.schema', 'luagram.schema_extra'}) do
    local blocks = require(source)
    assert(blocks.layer == tl.layer)
    for i = 0, 63 do
        for line in blocks[i]:gmatch('[^\n]+') do
            local id, name, kind = line:match('^(%x+) ([%w_.]+) (%S+)')
            assert(#id == 8 and tonumber(id:sub(1, 2), 16) // 4 == i)
            assert(not ids[id] and not names[name], 'duplicate TL declaration')
            ids[id], names[name] = true, true
            if kind:sub(1, 1) == 'q' then methods = methods + 1
            else constructors = constructors + 1 end
            rows[#rows+1] = {name = name, id = hex(id):reverse(), kind = kind, line = line}
        end
    end
end
assert(methods == 913 and constructors == 1792)
local examples = {i = -4, l = zero, b = '\0abc', s = 'test', d = -5.5, B = false,
    z = ('z'):rep(32), t = true, q = {_ = 'updates.getState'}}
local function instance(row, all)
    local obj = {_ = row.name}
    for key, flag, kind in row.line:gmatch('([%w_]+):(%d*)(%S+)') do
        if kind ~= '#' and (flag == '' or all) then
            local v = examples[kind]
            if kind:sub(1, 1) == 'v' then
                v = all and {examples[kind:sub(2)]} or {}
            end
            if v == nil then return nil end
            obj[key] = v
        end
    end
    return obj
end
repeat
    local progress = false
    for _, row in ipairs(rows) do
        if row.kind:sub(1, 1) == 'o' and not examples[row.kind] then
            examples[row.kind] = instance(row, false)
            if examples[row.kind] then progress = true end
        end
    end
until not progress
for _, row in ipairs(rows) do
    local object = assert(instance(row, true), 'no fixture for ' .. row.name)
    local wire = tl.encode(object)
    assert(wire:sub(1, 4) == row.id, row.name)
    assert(tl.encode(tl.decode(wire)) == wire, row.name)
    if row.kind:sub(1, 1) == 'q' then
        local kind = row.kind:sub(2)
        -- Generic methods carry the updates.getState fixture as their query.
        if kind == 'oX' then kind = 'oupdates.State' end
        local result = examples[kind]
        if kind:sub(1, 1) == 'v' then result = {examples[kind:sub(2)]} end
        assert(result ~= nil, 'no result fixture for ' .. row.name)
        local reply = tl.encode(result, object)
        assert(tl.encode(tl.decode(reply, object), object) == reply, row.name)
    end
end
print(('TL layer %d checked %d constructors and %d methods'):format(tl.layer, constructors, methods))
