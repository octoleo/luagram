local ige = require("luagram.aes").ige
local function hex(s)
    return (s:gsub("%s", ""):gsub("..", function(p) return string.char(tonumber(p, 16)) end))
end
local function bytes(n)
    local b = {}
    for i = 0, n-1 do b[i+1] = string.char(i % 256) end
    return table.concat(b)
end

-- FIPS 197 Appendix C.3. Zero IGE feedback makes the first block ECB.
local key, iv = bytes(32), string.rep("\0", 32)
local plain = hex("00112233445566778899aabbccddeeff")
local crypt = hex("8ea2b7ca516745bfeafc49904b496089")
assert(ige(plain, key, iv, false) == crypt)
assert(ige(crypt, key, iv, true) == plain)
assert(not pcall(ige, "bad", key, iv, true))

-- MTProto 2.0 cross-check generated independently with OpenSSL AES_ige_encrypt
-- and hashlib. Fixed SHA inputs let the same vector run in a native-free VM.
local mtproto = require("luagram.mtproto")
local auth, now = bytes(256), 1760000000
local sha1 = hex("4916d6bdb7f78e6803698cab32d1586ea457dfc8")
local digests = {
    [hex("58595a5b5c5d5e5f606162636465666768696a6b6c6d6e6f707172737475767700000000000000000001020304050607040102030078e768010000000400000004030201000102030405060708090a0b")] =
        hex("117b906d9b9499caba0c2719992b03e37ab882334b13c705e9d01bfc8d288401"),
    [hex("ba0c2719992b03e37ab882334b13c705000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f20212223")] =
        hex("9d60ce8e43ac2572ce44ae7934ce09113a0c12438818961ad407638dde9b714d"),
    [hex("28292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f404142434445464748494a4bba0c2719992b03e37ab882334b13c705")] =
        hex("b0695d21ab64a7bbd25b4df06885ec8897ff80518b09cda40877ae44530b1e1b"),
    [hex("606162636465666768696a6b6c6d6e6f707172737475767778797a7b7c7d7e7f00000000000000000001020304050607050102040078e7680100000010000000016d5cf3040102030078e768b5757299000102030405060708090a0b0c0d0e0f")] =
        hex("080de0d92c1ead5645572e6cc6af56cf2c2b398928fdcf22fb54aa061ed70d14"),
    [hex("45572e6cc6af56cf2c2b398928fdcf2208090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b")] =
        hex("ba2fd00b5164f1467d5cfa870fcd022cec5a6648ca5432c6d4c9e52159204d10"),
    [hex("303132333435363738393a3b3c3d3e3f404142434445464748494a4b4c4d4e4f5051525345572e6cc6af56cf2c2b398928fdcf22")] =
        hex("67eec4dbc000c6487dd252621c4d903d15bdad4ef80c3a8d5191e1651a04d08f"),
}
local request = hex("32d1586ea457dfc8ba0c2719992b03e37ab882334b13c705e51210dd5260ca5a2eebb3b7ed98fc54cdac071c43d3100a8a0c3e4240feb7ab843db300d2951926c3a64e35064a537b")
local response = hex("32d1586ea457dfc845572e6cc6af56cf2c2b398928fdcf226222f3c8d94d9d291b9934bdf426a2c463ef80ffe7a4b8c312f3d08bb5cd5c4147d56fdfc027e3f1fb89c92810b99208eb25ba82e1ecbef21e837365ce9aa979")
local function known_vector(provider)
    local checked, completed = false, false
    local adapter = {
        random=bytes, now=function() return now end,
        sha1=provider and provider.sha1 or function(s) assert(s == auth) return sha1 end,
        sha256=provider and provider.sha256 or function(s) return assert(digests[s]) end,
        ige=provider and provider.ige,
        post=function(url, data, done)
            assert(url == "https://venus.web.telegram.org/apiw1")
            assert(data == request)
            checked = true
            done(response)
        end,
    }
    local t = mtproto.new(adapter, {auth_key=auth, dc=2})
    t:call(hex("04030201"), function(result, err)
        assert(result == hex("b5757299"), err)
        completed = true
    end)
    assert(checked and completed)
end
known_vector()
for dc, name in ipairs({"pluto", "venus", "aurora", "vesta", "flora"}) do
    local base = "https://" .. name .. ".web.telegram.org/"
    assert(mtproto.endpoint(dc, false) == base .. "apiw1")
    assert(mtproto.endpoint(dc, true) == base .. "apiw_test1")
end

-- Synthetic peer for service transitions. This hash double is deliberately
-- confined to tests. The independent real-digest fixtures above test the wire.
local function digest(text)
    local state = {1,2,3,4,5,6,7,8}
    for i = 1, #text do
        local j = (i-1)%8+1
        state[j] = (state[j] * 31 + text:byte(i)) & 0xffffffff
    end
    return string.pack("<I4I4I4I4I4I4I4I4", table.unpack(state))
end

local pack, unpack = string.pack, string.unpack
local sid, no_salt = bytes(8), string.rep("\0",8)
local rpc = hex("04030201")
local yes = hex("b5757299")
local function peer_cipher(data, k, x, decrypt)
    local a = digest(k .. auth:sub(1+x,36+x))
    local b = digest(auth:sub(41+x,76+x) .. k)
    return ige(data,
        a:sub(1,8) .. b:sub(9,24) .. a:sub(25),
        b:sub(1,8) .. a:sub(9,24) .. b:sub(25), decrypt)
end

local function message(low, seq, body, time)
    return pack("<I4I4i4i4", low, time or now, seq, #body) .. body
end

local function packet(msg, opts)
    opts = opts or {}
    local body = (opts.salt or no_salt) .. (opts.sid or sid) .. msg
    body = body .. bytes(opts.padding or 12+(-(12+#body)%16))
    local k = digest(auth:sub(97,128) .. body):sub(9,24)
    return sha1:sub(13) .. k .. peer_cipher(body,k,8,false)
end

local function inspect(data)
    local raw = peer_cipher(data:sub(25), data:sub(9,24), 0, true)
    local id, seq, len = unpack("<c8i4i4", raw, 17)
    return id, seq, raw:sub(33,32+len), raw:sub(1,8)
end

local function result(id, data)
    return pack("<I4",0xf35c6d01) .. id .. (data or yes)
end

local function container(...)
    return pack("<I4i4",0x73f1f8dc,select("#", ...)) .. table.concat({...})
end

local function peer()
    local events = { sent={}, updates={}, salts={} }
    local sessions = 0
    local io = {
        now=function() return now end,
        random=function(n)
            if n ~= 8 then return bytes(n) end
            sessions = sessions + 1
            events.sid = bytes(8):sub(1,7) .. string.char(6+sessions)
            return events.sid
        end,
        sha256=digest, sha1=function() return sha1 end,
        post=function(url, data, finish)
            assert(url == "https://flora.web.telegram.org/apiw_test1")
            events.sent[#events.sent+1] = data
            events.deliver = finish
        end,
        update=function(data) events.updates[#events.updates+1] = data end,
        salt=function(value) events.salts[#events.salts+1] = value end,
        gunzip=function(data, max)
            assert(data == "gzip" .. pack("<I4",4) and max == 4)
            return yes
        end,
    }
    local client = mtproto.new(io, {dc=5, auth_key=auth, test=true})
    events.complete = function(value, err, code)
        events.count = (events.count or 0) + 1
        events.value, events.err, events.code = value, err, code
    end
    client:call(rpc, events.complete)
    local id, seq, body = inspect(events.sent[1])
    assert(seq == 1 and body == rpc)
    return client, events, id
end
-- Streaming transports consume a second packet without duplicating the
-- RPC. A standalone idle poll sends a service ping rather than http_wait.
do
    local t, e, id = peer()
    local read
    t.io.streaming = function() return true end
    t.io.receive = function(done) read = done end
    e.deliver(packet(message(5,0,container())))
    assert(read and not e.value and #e.sent == 1)
    read(packet(message(9,0,result(id))))
    assert(e.value == yes and #e.sent == 1)
    t:poll(e.complete)
    local ping_id, seq, body = inspect(e.sent[2])
    assert(seq == 2 and unpack("<I4",body) == 0x7abe77ec and #body == 12)
    e.deliver(packet(message(13,0,pack("<I4",0x347773c5) .. ping_id .. body:sub(5))))
    assert(e.value == true and not t.busy)
    t.io.queued = function() return true end
    t:poll(e.complete)
    read(packet(message(17,0,container())))
    assert(e.count == 3 and #e.sent == 2)
end


-- Service-only response, piggybacked ACKs, compressed result, duplicate host
-- callback and a second RPC in the same connection.
do
    local t, e, id = peer()
    local busy
    t:call(rpc, function(_, err) busy = err end)
    assert(busy == "transport_busy" and #e.sent == 1)
    local answer = e.deliver
    local update = hex("11121314")
    local info = pack("<I4", 0x9ec20908) .. id .. bytes(8) .. "newsalt!"
    local first = packet(message(13,4,container(message(3,1,info),message(7,3,update))))
    answer(first)
    answer(first)
    assert(not e.count and #e.sent == 2 and e.updates[1] == update and e.salts[1] == "newsalt!")
    local _, seq, body, salt = inspect(e.sent[2])
    assert(seq == 2 and salt == "newsalt!" and unpack("<I4",body) == 0x73f1f8dc)
    assert(unpack("<I4",body,25) == 0x9299359f)
    assert(unpack("<I4",body,57) == 0x62d6b459 and unpack("<i4",body,65) == 2)
    local gz = pack("<I4B",0x3072cfa1,8) .. "gzip" .. pack("<I4",4) .. "\0\0\0"
    e.deliver(packet(message(17,5,result(id,gz)),{salt="newsalt!"}))
    assert(e.count == 1 and e.value == yes)
    t:call(rpc, e.complete)
    local _, seq2, body2 = inspect(e.sent[3])
    assert(seq2 == 4 and unpack("<i4",body2,17) == 3 and body2:sub(25,28) == rpc)
    local id2 = body2:sub(9,16)
    -- A replay must not deliver a duplicate update or complete a different RPC.
    e.deliver(packet(message(13,4,container(message(3,1,info),message(7,3,update))),{salt="newsalt!"}))
    assert(#e.updates == 1 and e.count == 1 and #e.sent == 4)
    local error_body = pack("<I4i4B",0x2144ca19,420,12) .. "FLOOD_WAIT_9" .. "\0\0\0"
    e.deliver(packet(message(21,7,result(id2,error_body)),{salt="newsalt!"}))
    assert(e.err == "FLOOD_WAIT_9" and e.code == 420 and e.count == 2 and not t.busy)
end

-- A transport rejection must never trigger a second request or erase a key.
do
    local t, e = peer()
    e.deliver(nil, "http_403")
    assert(e.err == "http_403" and e.count == 1 and #e.sent == 1)
    assert(t.auth == auth and t.needs_init and not t.busy)
end

-- Only a matching rejection can retry the payload and change the salt.
do
    local _, e, id = peer()
    local reject = pack("<I4c8i4i4c8",0xedab447b,id,1,48,"salty!!!")
    e.deliver(packet(message(5,0,reject),{salt="salty!!!"}))
    local new_id, seq, payload, salt = inspect(e.sent[2])
    assert(seq == 1 and new_id ~= id and payload == rpc and salt == "salty!!!")
    e.deliver(packet(message(9,1,result(new_id)),{salt=salt}))
    assert(e.value == yes and e.count == 1)
end

do
    local _, e, id = peer()
    local reject = pack("<I4c8i4i4",0xa7eff811,id,1,16)
    e.deliver(packet(message(5,0,reject,now+600)))
    local new_id, seq = inspect(e.sent[2])
    assert(seq == 1 and unpack("<i4",new_id,5) == now+600)
    e.deliver(packet(message(9,1,result(new_id),now+600)))
    assert(e.value == yes)
end

do
    local _, e, id = peer()
    local reject = pack("<I4c8i4i4",0xa7eff811,id,1,32)
    e.deliver(packet(message(5,0,reject)))
    assert(e.err == "bad_msg_32" and e.code == 32 and #e.sent == 1)
end

do
    local _, e = peer()
    for i = 1, 3 do
        local id, seq = inspect(e.sent[i])
        local reject = pack("<I4c8i4i4c8",0xedab447b,id,seq,48,"bad-salt")
        e.deliver(packet(message(i*4+1,0,reject),{salt="bad-salt"}))
    end
    assert(e.err == "bad_msg_48" and #e.sent == 3 and e.count == 1)
end

do
    local t, e = peer()
    e.deliver(nil, "io_error")
    assert(not t.busy and e.err == "io_error" and #e.sent == 1)
    assert(t.needs_init)
    t:poll(e.complete)
    e.deliver(packet(message(5,0,container()),{sid=e.sid}))
    assert(e.value == true and e.count == 2 and t.needs_init and e.sid ~= sid)
    t:call("short", e.complete)
    assert(e.err == "invalid_rpc_body")
    t:call(rpc,e.complete)
    local id, seq = inspect(e.sent[3])
    assert(seq == 1 and not t.needs_init)
    e.deliver(packet(message(9,1,result(id)),{sid=e.sid}))
    assert(e.value == yes)
end

-- msg_copy carries a bare Message. A fresh wrapper can deliver an old result.
local function copy(raw)
    return pack("<I4",0xe06046b2) .. raw
end
do
    local t, e, id = peer()
    local original = message(5,1,result(id),now-400)
    e.deliver(packet(message(9,2,copy(original))))
    assert(e.value == yes and #e.updates == 0)
    t:poll(e.complete)
    local _, _, body = inspect(e.sent[2])
    assert(unpack("<i4",body,65) == 2)
    assert(body:sub(69,76) == pack("<I4I4",9,now))
    assert(body:sub(77,84) == original:sub(1,8))
    e.deliver(packet(message(17,4,container(message(13,2,copy(original))))))
    assert(e.value == true and #e.updates == 0 and e.count == 2)
end
do
    local _, e, id = peer()
    local original = message(3,1,rpc)
    e.deliver(packet(message(7,2,copy(original))))
    assert(#e.updates == 1 and #e.sent == 2)
    e.deliver(packet(message(17,4,container(message(11,2,copy(original)),message(13,3,result(id))))))
    assert(#e.updates == 1 and e.value == yes)
end

local function ping_message(low, delayed)
    local query = delayed and pack("<I4c8i4",0xf3427b8c,"ping-123",60)
        or pack("<I4c8",0x7abe77ec,"ping-123")
    return message(low,0,query)
end
local function pong(low)
    return pack("<I4I4I4c8",0x347773c5,low,now,"ping-123")
end
do
    local _, e, id = peer()
    e.deliver(packet(ping_message(3)))
    assert(#e.sent == 2 and #e.updates == 0 and not e.count)
    local _, _, body = inspect(e.sent[2])
    assert(body:sub(-20) == pong(3) and unpack("<I4",body,25) == 0x9299359f)
    e.deliver(packet(message(7,1,result(id))))
    assert(e.value == yes and e.count == 1)
end
do
    local _, e, id = peer()
    e.deliver(packet(message(9,2,container(ping_message(3,true),message(5,1,result(id))))))
    local _, _, body = inspect(e.sent[2])
    assert(body:sub(-20) == pong(3) and #e.updates == 0)
    e.deliver(nil,"timeout")
    -- A lost pong must never change a confirmed send into a failed send.
    assert(e.value == yes and e.count == 1 and #e.sent == 2)
end
do
    local t, e, id = peer()
    e.deliver(packet(message(5,1,result(id))))
    t:call(pack("<I4c8",0x7abe77ec,"ping-123"),e.complete)
    local _, _, body = inspect(e.sent[2])
    local res = pack("<I4c8c8",0x347773c5,body:sub(9,16),"ping-123")
    e.deliver(packet(message(9,2,res)))
    assert(e.value == res and #e.updates == 0)
    t:poll(e.complete)
    e.deliver(packet(ping_message(11)))
    local _, _, flush = inspect(e.sent[4])
    assert(flush:sub(-20) == pong(11))
    e.deliver(packet(message(15,4,container())))
    assert(e.value == true and e.count == 3)
end

-- An update with a different result ID can never satisfy the pending RPC.
do
    local _, e = peer()
    for i = 1, 5 do
        e.deliver(packet(message(i*4+1,2*i-1,result("wrong-id"))))
    end
    assert(e.err == "rpc_result_timeout" and #e.sent == 5)
end

local function reject(make)
    local t, e, id = peer()
    e.deliver(make(id))
    assert(not t.busy and e.err == "invalid_mtproto_packet")
    assert(#e.sent == 1 and #e.salts == 0 and #e.updates == 0)
end
reject(function() return "short" end)
reject(function(id) return packet(message(5,1,result(id)), {sid="wrong-id"}) end)
reject(function(id) return packet(message(4,1,result(id))) end)
reject(function(id) return packet(message(5,1,result(id), now-301)) end)
reject(function(id) return packet(message(5,1,result(id), now+31)) end)
reject(function(id) return packet(message(5,1,result(id), 0)) end)
reject(function() return packet(message(5,1,rpc),{salt="stranger"}) end)
reject(function(id) return packet(message(5,1,result(id)), {padding=0}) end)
reject(function(id) return packet(message(5,1,result(id)), {padding=1040}) end)
reject(function(id) return packet(message(5,1,result(id) .. "x")) end)
reject(function(id) return packet(message(5,1,result(id,pack("<I4",0x3072cfa1)))) end)
reject(function(id) return packet(message(5,0,container(message(7,0,result(id))))) end)
reject(function() return packet(message(5,0,container(message(1,0,container())))) end)
reject(function() return packet(message(5,0,copy(message(7,0,rpc)))) end)
reject(function() return packet(message(9,0,copy(message(5,0,copy(message(1,0,rpc)))))) end)
reject(function() return packet(message(9,0,copy(message(5,0,rpc) .. rpc))) end)
reject(function() return packet(message(5,0,pack("<I4",0x7abe77ec))) end)
reject(function()
    return packet(message(9,4,container(message(3,1,rpc), message(4,3,rpc))))
end)
reject(function()
    return packet(message(5,0,pack("<I4c8i4i4c8",0xedab447b,"wrong-id",1,48,"salty!!!")))
end)
reject(function(id)
    local data = packet(message(5,1,result(id)))
    return data:sub(1,-2) .. string.char(data:byte(-1) ~ 1)
end)
reject(function(id)
    local data = packet(message(5,1,result(id)))
    return string.char(data:byte(1) ~ 1) .. data:sub(2)
end)

assert(not pcall(mtproto.new, {}, {dc=6, auth_key=auth}))
assert(not pcall(mtproto.new, {}, {dc=1, auth_key="short"}))
print("MTProto 2.0 transport and AES-256-IGE checks passed")

return known_vector
