-- One outstanding Telegram cloud RPC over the native MTProto HTTPS transport.
-- All 64-bit fields stay in wire order, including on 32-bit Lua.
local aes = require("luagram.aes")
local pack, unpack = string.pack, string.unpack
local Transport = {}
Transport.__index = Transport
local hosts = {"pluto", "venus", "aurora", "vesta", "flora"}
local zero = string.rep("\0", 8)
local CONTAINER, ACK, VECTOR = 0x73f1f8dc, 0x62d6b459, 0x1cb5c415
local COPY, PING, DELAYED_PING, PONG = 0xe06046b2, 0x7abe77ec, 0xf3427b8c, 0x347773c5
local RPC, RPC_ERROR, GZIP = 0xf35c6d01, 0x2144ca19, 0x3072cfa1
local NEW_SESSION, BAD_SALT, BAD_MSG = 0x9ec20908, 0xedab447b, 0xa7eff811
local wait = pack("<I4I4I4I4", 0x9299359f, 40, 10, 1500)
local flush = pack("<I4I4I4I4", 0x9299359f, 0, 0, 100)
local limit = 131072

local function fixed(s, n)
    assert(type(s) == "string" and #s == n)
    return s
end

local function same(a, b)
    local different = 0
    for i = 1, #a do different = different | (a:byte(i) ~ b:byte(i)) end
    return different == 0
end

local function hash(self, input)
    return fixed(self.io.sha256(input), 32)
end

-- Telegram MTProto 2.0, "Defining AES Key and Initialization Vector".
local function transform(self, data, msg_key, incoming)
    local x, auth = incoming and 8 or 0, self.auth
    local a = hash(self, msg_key .. auth:sub(x+1, x+36))
    local b = hash(self, auth:sub(x+41, x+76) .. msg_key)
    local key = a:sub(1,8) .. b:sub(9,24) .. a:sub(25)
    local iv = b:sub(1,8) .. a:sub(9,24) .. b:sub(25)
    return fixed((self.io.ige or aes.ige)(data, key, iv, incoming), #data)
end

local function encrypt(self, message)
    local padding = 12 + (-(#message + 12) % 16)
    local text = self.salt .. self.id .. message .. fixed(self.io.random(padding), padding)
    local key = hash(self, self.auth:sub(89,120) .. text):sub(9,24)
    return self.key_id .. key .. transform(self, text, key, false)
end

local function decrypt(self, data)
    assert(type(data) == "string" and #data >= 72 and #data <= limit and #data % 16 == 8)
    local key = data:sub(9,24)
    local text = transform(self, data:sub(25), key, true)
    local actual = hash(self, self.auth:sub(97,128) .. text):sub(9,24)
    assert(same(key, actual) and same(self.key_id, data:sub(1,8)))
    assert(same(self.id, text:sub(9,16)))
    local length = unpack("<i4", text, 29)
    local padding = #text - length - 32
    assert(length >= 4 and length % 4 == 0 and padding >= 12 and padding <= 1024)
    return text:sub(1,8), text:sub(17,24), unpack("<i4", text, 25), text:sub(33,32+length)
end

local function seconds(self)
    local t = self.io.now()
    assert(math.type(t) == "integer" and t > 0 and t <= 0x7fffffff)
    local adjusted = t + self.offset
    assert(adjusted > 0 and adjusted <= 0x7fffffff)
    return adjusted
end

local function next_id(self)
    local second = seconds(self)
    if second > self.second then
        self.second = second
        -- The reader clock has whole-second resolution. Populate a non-zero
        -- fraction, leaving room for same-second monotonic increments.
        self.fraction = (unpack("<I4", fixed(self.io.random(4), 4)) & 0x7ffffffc) | 4
    else
        assert(second >= self.second - 20 and self.fraction < 0x7ffffffc)
        self.fraction = self.fraction + 4
    end
    return pack("<I4I4", self.fraction, self.second)
end

local function message(id, seq, payload)
    return id .. pack("<i4i4", seq, #payload) .. payload
end

local function send_frame(self, job, polling)
    if self.reset then
        -- Receipt of the previous request is uncertain. Continue on a fresh
        -- session with a new sequence space, without replaying that request.
        local id = fixed(self.io.random(8),8)
        assert(id ~= self.id)
        self.id, self.seq, self.second = id, 0, 0
        self.acks, self.pongs, self.recent, self.seen = {}, {}, {}, {}
        self.reset = false
    end
    local seq = self.seq + (polling and 0 or 1)
    local id = next_id(self)
    -- http_wait is HTTP-specific. A socket receives updates as they arrive.
    -- Use a non-content-related ping to bound waits on an idle connection.
    local body = job.payload
    if polling then
        if self.io.streaming and self.io.streaming() then
            body = pack("<I4", PING) .. fixed(self.io.random(8), 8)
        else
            body = job.final and flush or wait
        end
    end
    local raw = message(id, seq, body)
    local outer, outer_seq = id, seq
    if #self.acks > 0 or #self.pongs > 0 then
        local items = {raw}
        outer_seq = seq + (polling and 0 or 1)
        if #self.acks > 0 then
            local ack = pack("<I4I4i4", ACK, VECTOR, #self.acks) .. table.concat(self.acks)
            items[#items+1] = message(next_id(self), outer_seq, ack)
        end
        for _, pong in ipairs(self.pongs) do
            items[#items+1] = message(next_id(self), outer_seq, pong)
        end
        outer = next_id(self)
        raw = message(outer, outer_seq, pack("<I4i4", CONTAINER, #items) .. table.concat(items))
    end
    local packet = encrypt(self, raw)
    assert(#packet <= 65536)
    job.frame = {id=id, seq=seq, outer=outer, outer_seq=outer_seq, polling=polling}
    if not polling then
        self.needs_init = false
        job.request = id
        self.seq = self.seq + 2
    end
    return packet
end

-- Compare unsigned little-endian identifiers without locales, doubles or int64.
local function before(a, b)
    for i = 8, 1, -1 do
        local x, y = a:byte(i), b:byte(i)
        if x ~= y then return x < y end
    end
    return false
end

local function remember(self, id)
    local list = self.recent
    local l, r = 1, #list + 1
    while l < r do
        local mid = (l+r) // 2
        if before(list[mid], id) then l = mid+1 else r = mid end
    end
    table.insert(list, l, id)
    self.seen[id] = true
    if #list > 256 then self.seen[table.remove(list, 1)] = nil end
end

local function tl_string(data, pos)
    local len = data:byte(pos)
    pos = pos+1
    if len == 254 then
        len, pos = unpack("<I3", data, pos)
        assert(len >= 254)
    else
        assert(len < 254)
    end
    local last = pos+len-1
    assert(last <= #data and #data-last < 4 and #data % 4 == 0)
    return data:sub(pos, last)
end

local function expand(self, data, batch)
    if unpack("<I4", data) ~= GZIP then return data end
    local bytes = tl_string(data, 5)
    local size = unpack("<i4", bytes, -4)
    assert(size >= 4 and size % 4 == 0 and size <= limit - batch.expanded)
    batch.expanded = batch.expanded + size
    local raw = fixed(self.io.gunzip(bytes, size), size)
    assert(unpack("<I4", raw) ~= GZIP)
    return raw
end

local function match(frame, id, seq)
    return (id == frame.id and seq == frame.seq)
        or (id == frame.outer and seq == frame.outer_seq)
end

-- Validate a complete batch before changing replay state, updating salts
-- or publishing any individual update to application code.
local function read_message(self, job, batch, id, seq, raw, parent, copied)
    assert(seq >= 0 and id:byte(1) & 1 == 1)
    assert(not parent or before(id, parent))
    if copied and batch.ids[id] then return end
    assert(not batch.ids[id])
    batch.ids[id] = true
    local needs_ack = seq & 1 == 1 or copied or unpack("<I4",raw) == COPY
    if needs_ack then batch.acks[#batch.acks+1] = id end
    if self.seen[id] or (self.recent[1] and before(id, self.recent[1])) then
        batch.ids[id] = "duplicate"
        return
    end
    local body = expand(self, raw, batch)
    local tag = unpack("<I4", body)
    local timestamp = unpack("<i4", id, 5)
    assert(timestamp > 0)
    local age = batch.now - timestamp
    if age < -30 or (age > 300 and not copied) then
        -- A fresh rejection of our exact request can correct a bad clock.
        assert(not parent and (tag == BAD_MSG or tag == BAD_SALT))
        local code = unpack("<i4", body, 17)
        assert(code == 16 or code == 17 or (tag == BAD_SALT and code == 48))
    end
    if tag == CONTAINER then
        local count, pos = unpack("<i4", body, 5)
        assert(not parent and seq % 2 == 0 and count >= 0 and count <= 1024)
        for _ = 1, count do
            local sub_id, sub_seq, n, start = unpack("<c8i4i4", body, pos)
            pos = start+n
            assert(n >= 4 and n % 4 == 0 and n <= #body-start+1 and sub_seq <= seq)
            read_message(self, job, batch, sub_id, sub_seq, body:sub(start,pos-1), id)
        end
        assert(pos == #body+1)
    elseif tag == COPY then
        -- A copy itself must be fresh. Its original may have aged out of
        -- the clock window, but remains subject to duplicate suppression.
        assert(not copied)
        if not needs_ack then batch.acks[#batch.acks+1] = id end
        local orig, orig_seq, size = unpack("<c8i4i4", body, 5)
        assert(size >= 4 and size % 4 == 0 and size == #body-20)
        read_message(self, job, batch, orig, orig_seq, body:sub(21), id, true)
    elseif tag == PING or tag == DELAYED_PING then
        assert(#body == (tag == PING and 12 or 16) and #batch.pongs < 16)
        batch.pongs[#batch.pongs+1] = pack("<I4",PONG) .. id .. body:sub(5,12)
    elseif tag == PONG then
        assert(#body == 20)
        if body:sub(5,12) == job.request then
            local request = unpack("<I4", job.payload)
            assert(request == PING or request == DELAYED_PING)
            assert(body:sub(13) == job.payload:sub(5,12))
            assert(not batch.result and not batch.err and not batch.bad)
            batch.result = body
        end
    elseif tag == RPC then
        assert(#body >= 16)
        if body:sub(5,12) ~= job.request then return end
        assert(not batch.result and not batch.err and not batch.bad)
        local result = expand(self, body:sub(13), batch)
        if unpack("<I4", result) == RPC_ERROR then
            batch.code = unpack("<i4", result, 5)
            batch.err = tl_string(result, 9)
        else
            batch.result = result
        end
    elseif tag == BAD_SALT or tag == BAD_MSG then
        assert(#body == (tag == BAD_SALT and 28 or 20))
        local rejected, bad_seq, code = unpack("<c8i4i4", body, 5)
        assert(match(job.frame, rejected, bad_seq))
        assert(not batch.result and not batch.err and not batch.bad)
        batch.bad, batch.time = code, timestamp
        if tag == BAD_SALT then
            assert(code == 48)
            batch.new_salt = body:sub(21,28)
        end
    elseif tag == NEW_SESSION then
        assert(#body == 28)
        local first = body:sub(5,12)
        if first == job.request or first == job.frame.outer then
            batch.new_salt = body:sub(21,28)
        end
    elseif tag == ACK then
        local vector, count = unpack("<I4i4", body, 5)
        assert(vector == VECTOR and count >= 0 and count <= 8192 and #body == 12 + count*8)
    elseif tag ~= 0x276d3ec6 and tag ~= 0x809db6df then
        -- Detailed-info receipts are service traffic. Deliver other objects
        -- independently of rpc_result so they cannot complete the wrong RPC.
        batch.updates[#batch.updates+1] = body
    end
end

local function receive(self, job, data)
    local salt, id, seq, body = decrypt(self, data)
    local batch = {now=seconds(self), ids={}, acks={}, pongs={}, updates={}, expanded=0}
    read_message(self, job, batch, id, seq, body)
    if batch.result or batch.err then
        batch.new_salt = batch.new_salt or salt
    end
    assert(salt == self.salt or batch.new_salt or batch.bad)
    -- Leave enough room to resend pending ACKs even on the largest RPC.
    assert(not batch.bad or (#self.acks + #batch.acks <= 1800 and #self.pongs + #batch.pongs <= 16))
    for key, status in pairs(batch.ids) do
        if status == true then remember(self, key) end
    end
    if not batch.bad then self.acks, self.pongs = {}, {} end
    for _, ack in ipairs(batch.acks) do self.acks[#self.acks+1] = ack end
    for _, pong in ipairs(batch.pongs) do self.pongs[#self.pongs+1] = pong end
    if batch.new_salt and self.salt ~= batch.new_salt then
        self.salt = batch.new_salt
        if self.io.salt then self.io.salt(self.salt) end
    end
    if self.io.update then
        for _, update in ipairs(batch.updates) do self.io.update(update) end
    end
    return batch
end

local function finish(self, job, ...)
    self.busy = false
    if job.final then
        -- The RPC already succeeded or failed definitively before the pong.
        return job.callback(job.final.result, job.final.err, job.final.code)
    end
    return job.callback(...)
end

local function abandon(self, job, ...)
    self.reset, self.needs_init = true, true
    return finish(self, job, ...)
end

local function post(self, job, polling)
    -- On a stream the result may follow an ACK in a separate message.
    -- Drain that stream without creating another response for each ACK.
    local read = polling and not job.final and self.io.receive and self.io.streaming
        and self.io.streaming() and (job.payload or (self.io.queued and self.io.queued()))
    local ok, packet
    if not read then
        ok, packet = pcall(send_frame, self, job, polling)
        if not ok then return finish(self, job, nil, "mtproto_encode_failed") end
    end
    local delivered = false
    local function response(data, err)
        if delivered then return end
        delivered = true
        if not data then return abandon(self, job, nil, err or "transport_failed") end
        local valid, batch = pcall(receive, self, job, data)
        if not valid then return abandon(self, job, nil, "invalid_mtproto_packet") end
        if batch.bad then
            local clock_error = batch.bad == 16 or batch.bad == 17
            if job.retries >= 2 or not (clock_error or (batch.bad == 48 and batch.new_salt)) then
                return abandon(self, job, nil, "bad_msg_" .. batch.bad, batch.bad)
            end
            -- The server explicitly rejected this frame. Preserve its sequence.
            if clock_error then
                self.offset = self.offset + batch.time - batch.now
                if batch.time < self.second then self.second = 0 end
            end
            if not job.frame.polling then self.seq = self.seq - 2 end
            job.retries = job.retries+1
            return post(self, job, job.frame.polling)
        end
        if job.final then return finish(self, job) end
        if batch.result or batch.err or not job.payload then
            if not job.payload then batch.result = true end
            if #self.pongs > 0 then
                -- Reply promptly even if the app won't issue another request.
                -- Limit this to one extra HTTP exchange per application call.
                job.final = {result=batch.result, err=batch.err, code=batch.code}
                job.request = nil
                return post(self, job, true)
            end
            return finish(self, job, batch.result, batch.err, batch.code)
        end
        if job.polls >= 4 then return abandon(self, job, nil, "rpc_result_timeout") end
        -- An ack or an update can arrive before the result. Do not replay the RPC.
        job.polls = job.polls+1
        return post(self, job, true)
    end
    local sent, reason
    if read then sent, reason = pcall(self.io.receive, response)
    else sent, reason = pcall(self.io.post, self.url, packet, response) end
    if not sent then
        if delivered then error(reason, 0) end -- consumer callback failed
        response(nil, "transport_failed")
    end
end

function Transport:call(payload, callback)
    if self.busy then return callback(nil, "transport_busy") end
    if type(payload) ~= "string" or #payload < 4 or #payload > 49152 or #payload % 4 ~= 0 then
        return callback(nil, "invalid_rpc_body")
    end
    self.busy = true
    return post(self, {payload=payload, callback=callback, retries=0, polls=0}, false)
end

function Transport:poll(callback)
    if self.busy then return callback(nil, "transport_busy") end
    self.busy = true
    return post(self, {callback=callback, retries=0, polls=0}, true)
end

-- Match Telegram's WebEndpoint::telegram. The trailing 1 comes after _test.
local function endpoint(dc, test)
    local host = assert(hosts[dc], "unsupported Telegram datacenter")
    assert(test == nil or type(test) == "boolean", "test must be boolean")
    return "https://" .. host .. ".web.telegram.org/" .. (test and "apiw_test1" or "apiw1")
end

local function new(io, session)
    local url = endpoint(session.dc, session.test)
    local auth = fixed(session.auth_key, 256)
    local kid = fixed(io.sha1(auth),20):sub(13)
    assert(kid ~= zero, "invalid key identifier")
    return setmetatable({
        io=io, auth=auth, key_id=kid, id=fixed(io.random(8),8),
        salt=fixed(session.salt or zero,8), offset=session.time_offset or 0, seq=0, second=0,
        recent={}, seen={}, acks={}, pongs={}, busy=false,
        url=url,
    }, Transport)
end

return { new = new, endpoint = endpoint }
