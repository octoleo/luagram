-- Cooperative, cancelable foreground operations. A Linux adapter may
-- complete synchronously. A reader resumes work from timers and I/O.
local M = {}

local function run(adapter, callback, failure, work)
    assert(type(adapter) == "table" and type(callback) == "function")
    local job, current, closed, started = {}, nil, false
    local host = setmetatable({}, {__index = adapter})
    if adapter.millis and adapter.after then
        function host.step()
            local delta = (adapter.millis() - started) & 0x7fffffff
            if delta >= 75 then coroutine.yield("timer") end
        end
    end
    local thread = coroutine.create(function() return work(host) end)
    function job:cancel()
        if closed then return end
        closed, thread, callback = true, nil, nil
        if current and current.cancel then current:cancel() end
        current = nil
    end
    local function finish(result, err)
        if closed then return end
        local done = callback
        closed, thread, callback, current = true, nil, nil, nil
        done(result, err)
    end
    local function advance(...)
        if closed then return end
        if adapter.millis then started = adapter.millis() end
        local ok, kind, data = coroutine.resume(thread, ...)
        if not ok then return finish(nil, failure) end
        if coroutine.status(thread) == "dead" then return finish(kind, data) end

        local delivered = false
        local function resume(reply, err)
            if closed or delivered then return end
            delivered, current = true, nil
            if kind == "timer" then return advance() end
            if not reply then
                local public = {invalid_clock=true, timeout=true, no_network=true, transport_busy=true,
                    network_unavailable=true, invalid_response=true, io_error=true}
                local expose = type(err) == "string" and (public[err] or err:match("^http_[1-5]%d%d$"))
                return finish(nil, expose and err or "transport_failed")
            end
            advance(reply)
        end
        local sent, handle
        if kind == "timer" then
            sent, handle = pcall(adapter.after, 1, resume)
        else
            sent, handle = pcall(adapter.post, kind, data, resume)
        end
        if not sent then
            if delivered then error(handle, 0) end
            return finish(nil, failure)
        end
        if not delivered and not closed then
            if kind == "timer" and not handle then return finish(nil, "timer_unavailable") end
            current = handle
        end
    end
    advance()
    return job
end

local function establish(adapter, dc, id, callback)
    return run(adapter, callback, "key_exchange_failed", function(host)
        if not host.now() then return nil, "invalid_clock" end
        local url = require("luagram.mtproto").endpoint(dc)
        host.pq = host.pq or require("luagram.challenge")
        return require("luagram.exchange").run(host, dc, id, function(packet)
            return coroutine.yield(url, packet)
        end)
    end)
end

-- No Telegram account is attached until a separate user login succeeds.
function M.create(adapter, dc, api_id, callback)
    assert(math.type(api_id) == "integer" and api_id > 0 and api_id <= 0x7fffffff, "invalid API ID")
    return establish(adapter, dc, api_id, callback)
end

-- Confirm that the server can also receive and authenticate an encrypted
-- service message under the fresh key. No API ID, hash or account required.
function M.check(adapter, dc, callback)
    local closed = false
    local function finish(ok, err)
        if closed then return end
        closed = true
        callback(ok, err)
    end
    local job = establish(adapter, dc, nil, function(key, err)
        if not key then return finish(nil, err) end
        local ok, reason = pcall(function()
            local transport = require("luagram.mtproto").new(adapter, key)
            local ping = string.pack("<I4", 0x7abe77ec) .. adapter.random(8)
            assert(#ping == 12)
            transport:call(ping, function(pong)
                if not pong or #pong ~= 20 or string.unpack("<I4", pong) ~= 0x347773c5
                    or pong:sub(13) ~= ping:sub(5) then return finish(nil, "ping_failed") end
                finish(true)
            end)
        end)
        if not ok then
            if closed then error(reason, 0) end
            finish(nil, "ping_failed")
        end
    end)
    return {cancel = function()
        if closed then return end
        closed = true
        job:cancel()
        if adapter.close then adapter.close() end
    end}
end

function M.proof(adapter, params, password, callback)
    return run(adapter, callback, "srp_failed", function(host)
        return require("luagram.srp").proof(host, params, password)
    end)
end

return M
