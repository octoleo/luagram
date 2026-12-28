-- Telegram Type Language codec. A long always stays as eight little-endian
-- bytes in objects. Converting it via tonumber loses precision on XTApp.
local schema = require('luagram.schema')
local tl = {layer = schema.layer}
local function other_methods()
    local extra = require('luagram.schema_extra')
    assert(extra.layer == tl.layer, 'mismatched Telegram layers')
    return extra
end

local function negate(bytes)
    local carry = 1
    for i = 1, 8 do
        local n = 255 - bytes[i] + carry
        bytes[i], carry = n % 256, n // 256
    end
end

function tl.long(decimal)
    assert(type(decimal) == 'string' and decimal:match('^%-?%d+$') and #decimal <= 20,
        'expected a signed decimal string')
    local negative = decimal:sub(1, 1) == '-'
    local bytes = {0, 0, 0, 0, 0, 0, 0, 0}
    for j = negative and 2 or 1, #decimal do
        local carry = decimal:byte(j) - 48
        for i = 1, 8 do
            local n = bytes[i] * 10 + carry
            bytes[i], carry = n % 256, n // 256
        end
        assert(carry == 0, 'TL long out of range')
    end
    if negative then negate(bytes) end
    assert((bytes[8] >= 128) == negative or decimal:match('^%-0+$'), 'TL long out of range')
    return string.char(table.unpack(bytes))
end

function tl.decimal(raw)
    assert(type(raw) == 'string' and #raw == 8, 'TL long must be eight bytes')
    local bytes = {raw:byte(1, 8)}
    local negative = bytes[8] >= 128
    if negative then negate(bytes) end
    local digits = ''
    repeat
        local carry, done = 0, true
        for i = 8, 1, -1 do
            local n = carry * 256 + bytes[i]
            bytes[i], carry = n // 10, n % 10
            if bytes[i] ~= 0 then done = false end
        end
        digits = string.char(48 + carry) .. digits
    until done
    return negative and '-' .. digits or digits
end

local vector = '\x15\xc4\xb5\x1c'
local yes, no = '\xb5\x75\x72\x99', '\x37\x97\x79\xbc'
local max_depth, max_vector, max_bytes, max_values = 32, 4096, 262144, 12288

-- Keep the declarations as text and materialize just a handful of descriptors.
-- ID lookup scans one of 64 buckets. A name search is only needed on encoding.
local by_name, by_id, ring, next_slot = {}, {}, {}, 1
local function descriptor(line)
    local hex, name, kind = line:match('^(%x+) ([%w_.]+) (%S+)')
    local id = hex:gsub('..', function(h) return string.char(tonumber(h, 16)) end):reverse()
    local def = {id = id, name = name, kind = kind, keys = {_ = true}, flags = {0, 0}}
    if kind:sub(1, 1) == 'q' then
        def.kind, def.result = 'q', kind:sub(2)
    end
    for key, bit, value in line:gmatch('([%w_]+):(%d*)(%S+)') do
        local word, mask
        if bit ~= '' then
            bit = tonumber(bit)
            word, mask = bit // 32 + 1, 1 << (bit % 32)
            def.flags[word] = def.flags[word] | mask
        end
        def[#def+1] = {key = key, kind = value, word = word, mask = mask}
        if value ~= '#' then def.keys[key] = true end
    end
    local old = ring[next_slot]
    if old then by_name[old.name], by_id[old.id] = nil, nil end
    by_name[name], by_id[id], ring[next_slot] = def, def, def
    next_slot = next_slot % 32 + 1
    return def
end

local function lookup_id(id)
    if by_id[id] then return by_id[id] end
    local a, b, c, d = id:byte(1, 4)
    local hex = string.format('%02x%02x%02x%02x', d, c, b, a)
    local pattern = '\n(' .. hex .. ' [^\n]+)'
    local row = schema[d // 4]:match(pattern) or other_methods()[d // 4]:match(pattern)
    assert(row, 'unknown TL constructor 0x' .. hex)
    return descriptor(row)
end

local function find_name(blocks, name)
    local needle = ' ' .. name .. ' '
    for i = 0, 63 do
        local block = blocks[i]
        local pos = block:find(needle, 1, true)
        if pos and pos > 9 and block:sub(pos - 9, pos - 9) == '\n' then
            return descriptor(block:match('[^\n]+', pos - 8))
        end
    end
end

local function lookup_name(name)
    if by_name[name] then return by_name[name] end
    assert(type(name) == 'string' and name:match('^[%w_.]+$'), 'missing TL constructor name')
    return find_name(schema, name) or find_name(other_methods(), name)
        or error('unsupported TL constructor ' .. name)
end

local function check(state, depth)
    state.count = state.count + 1
    assert(depth <= max_depth and state.count <= max_values, 'TL complexity limit')
end

local function enabled(field, flags)
    return not field.word or flags[field.word] & field.mask ~= 0
end

local function encode_bytes(s)
    assert(type(s) == 'string' and #s <= max_bytes, 'invalid TL bytes')
    local len = #s < 254 and string.char(#s) or '\xfe' .. string.pack('<I3', #s)
    return len .. s .. ('\0'):rep(-(#len + #s) % 4)
end

local function emit(out, s)
    out.size = out.size + #s
    assert(out.size <= max_bytes, 'TL size limit')
    out[#out+1] = s
end

local function write(out, kind, value, depth)
    check(out, depth)
    if kind == 's' or kind == 'b' then
        emit(out, encode_bytes(value))
    elseif kind == 'l' then
        assert(type(value) == 'string' and #value == 8, 'TL long must be eight bytes')
        emit(out, value)
    elseif kind == 'z' then
        assert(type(value) == 'string' and #value == 32, 'TL int256 must be 32 bytes')
        emit(out, value)
    elseif kind == 'i' then
        assert(math.type(value) == 'integer', 'TL int must be an integer')
        emit(out, string.pack('<i4', value))
    elseif kind == 'd' then
        assert(type(value) == 'number', 'expected a TL double')
        emit(out, string.pack('<d', value))
    elseif kind == 'B' or (kind == '*' and type(value) == 'boolean') then
        assert(type(value) == 'boolean', 'expected a TL Bool')
        emit(out, value and yes or no)
    elseif kind:sub(1, 1) == 'v' then
        assert(type(value) == 'table' and #value <= max_vector, 'invalid TL vector')
        local n = #value
        for key in pairs(value) do
            assert(math.type(key) == 'integer' and key >= 1 and key <= n, 'invalid vector key')
        end
        emit(out, vector .. string.pack('<i4', n))
        local element = kind:sub(2)
        for i = 1, n do write(out, element, value[i], depth + 1) end
    else
        assert(type(value) == 'table', 'expected a TL object')
        local def = lookup_name(value._)
        assert(kind == '*' or def.kind == kind, 'unexpected TL type ' .. def.name)
        for key in pairs(value) do
            assert(def.keys[key], 'unknown field on ' .. def.name .. ': ' .. tostring(key))
        end
        local flags = {0, 0}
        for _, f in ipairs(def) do
            local v = value[f.key]
            if f.word and v ~= nil then
                if f.kind == 't' then assert(type(v) == 'boolean', 'expected a flag') end
                if f.kind ~= 't' or v then flags[f.word] = flags[f.word] | f.mask end
            end
        end
        emit(out, def.id)
        for _, f in ipairs(def) do
            if f.kind == '#' then
                emit(out, string.pack('<i4', flags[f.key == 'flags2' and 2 or 1]))
            elseif enabled(f, flags) then
                if f.kind == 't' then
                    assert(value[f.key] ~= false, 'inconsistent flag ' .. f.key)
                else
                    assert(value[f.key] ~= nil, 'missing ' .. def.name .. '.' .. f.key)
                    write(out, f.kind, value[f.key], depth + 1)
                end
            end
        end
    end
end

local function take(r, n)
    local pos = r.pos
    r.pos = pos + n
    assert(r.pos - 1 <= #r.s, 'truncated TL object')
    return r.s:sub(pos, r.pos - 1)
end

local function number(r, fmt)
    local v
    v, r.pos = string.unpack(fmt, r.s, r.pos)
    return v
end

local function read_bytes(r)
    local n = number(r, 'B')
    if n == 254 then
        n = number(r, '<I3')
        assert(n >= 254, 'noncanonical TL length')
    else
        assert(n ~= 255, 'invalid TL length')
    end
    local s = take(r, n)
    local pad = (1 - r.pos) % 4
    assert(take(r, pad) == ('\0'):rep(pad), 'invalid TL padding')
    return s
end

local function read(r, kind, depth)
    check(r, depth)
    if kind == 's' or kind == 'b' then return read_bytes(r) end
    if kind == 'l' then return take(r, 8) end
    if kind == 'z' then return take(r, 32) end
    if kind == 'i' then return number(r, '<i4') end
    if kind == 'd' then return number(r, '<d') end
    if kind == 't' then return true end

    local id = take(r, 4)
    if kind == 'B' or (kind == '*' and (id == yes or id == no)) then
        assert(id == yes or id == no, 'invalid TL Bool')
        return id == yes
    end
    if kind:sub(1, 1) == 'v' or (kind == '*' and id == vector) then
        assert(id == vector, 'missing TL vector constructor')
        local n = number(r, '<i4')
        assert(n >= 0 and n <= max_vector and n * 4 <= #r.s - r.pos + 1, 'invalid TL vector length')
        local items, element = {}, kind == '*' and '*' or kind:sub(2)
        for i = 1, n do items[i] = read(r, element, depth + 1) end
        return items
    end
    local def = lookup_id(id)
    assert(kind == '*' or def.kind == kind, 'unexpected TL type ' .. def.name)
    local obj, flags = {_ = def.name}, {0, 0}
    for _, f in ipairs(def) do
        if f.kind == '#' then
            local word = f.key == 'flags2' and 2 or 1
            flags[word] = number(r, '<i4')
            assert(flags[word] & ~def.flags[word] == 0, 'unknown flags on ' .. def.name)
        elseif enabled(f, flags) then
            obj[f.key] = read(r, f.kind, depth + 1)
        end
    end
    return obj
end

-- A vector result omits the element type on the wire. Resolve it from the
-- originating method, unwrapping initConnection and invokeWithLayer as needed.
local function result_type(request)
    for _ = 1, max_depth do
        local method = lookup_name(type(request) == 'table' and request._ or request)
        assert(method.result, 'expected a TL method')
        if method.result ~= 'oX' then return method.result end
        assert(type(request) == 'table' and request.query, 'missing wrapped TL query')
        request = request.query
    end
    error('TL query nesting limit')
end

function tl.encode(object, request)
    local out = {size = 0, count = 0}
    write(out, request and result_type(request) or '*', object, 1)
    return table.concat(out)
end

function tl.decode(bytes, request)
    assert(type(bytes) == 'string' and #bytes <= max_bytes, 'invalid TL input')
    local r = {s = bytes, pos = 1, count = 0}
    local result = read(r, request and result_type(request) or '*', 1)
    assert(r.pos > #bytes, 'trailing TL data')
    return result
end

return tl
