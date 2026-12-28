-- One small, read-only check per eligible XTApp lock-screen wake.
-- Deep sleep discards Lua memory. Persist only counters and times in ctx.state.
local xtapp = require("luagram.xtapp")
local M = {}

local function integer(value, low, high)
    return type(value) == "number" and value >= low and value <= high and value % 1 == 0
end

local function save(ctx, value)
    local old = ctx.state.luagram_standby
    ctx.state.luagram_standby = value
    local ok, err = ctx:save_state()
    if not ok then ctx.state.luagram_standby = old end
    return ok, err
end

-- Only the foreground app calls these, after the user's lock-screen choice.
function M.enable(ctx, seconds)
    seconds = seconds or 600
    if not integer(seconds, 30, 3600) then return nil, "invalid_interval" end
    if not ctx.lockscreen or not ctx.device.lock_timer then return nil, "unsupported" end
    if not ctx.lockscreen:is_default() then return nil, "confirmation_required" end
    return save(ctx, { interval = seconds })
end

function M.disable(ctx)
    local ok, err = save(ctx, nil)
    if ctx.lockscreen and ctx.lockscreen:is_default() then ctx.lockscreen:clear_default() end
    return ok, err
end

-- Call once from lock.lua on_load. The returned view is updated in place for
-- on_draw, which can run both before and after an asynchronous completion.
function M.start(ctx, load_session, refresh)
    local state = ctx.state.luagram_standby
    if not ctx.lock or type(state) ~= "table" or not integer(state.interval, 30, 3600) then
        return { status = "off" }
    end
    local interval = state.interval
    local failures = integer(state.failures, 0, 7) and state.failures or 0
    local view = {
        status = failures > 0 and "stale" or "cached",
        count = integer(state.count, 0, 0x7fffffff) and state.count or nil,
        at = integer(state.at, 1, 0x7fffffff) and state.at or nil,
    }
    local function delay()
        return math.min(3600, interval * (1 << failures))
    end
    ctx.lock:set_interval(delay())
    if not ctx.lock.net or not ctx.net then return view end
    local io = xtapp.new(ctx)
    local now = io.now()
    if not now then
        view.status = "stale"
        return view
    end
    -- The host exempts the first wake from net_interval_sec. Honor our own
    -- interval even if the user locks, unlocks and immediately locks again.
    if integer(state.retry_at, now + 1, 0x7fffffff) then return view end
    if integer(state.attempt, 1, now) and now - state.attempt < delay() then return view end

    local timer, finished
    local function finish(count, err)
        if finished then return end
        finished = true
        if timer then timer:cancel() end
        local retry_at
        if integer(count, 0, 0x7fffffff) then
            view.count, view.at, view.status = count, io.now() or now, "fresh"
            failures = 0
        else
            view.status = "stale"
            failures = math.min(failures + 1, 7)
            -- A Telegram rate limit can last longer than the host's maximum
            -- timer. Keep the deadline across wakes without saving the error.
            if type(err) == "string" then
                local wait = tonumber(err:match("^FLOOD_WAIT_(%d+)$") or err:match("^FLOOD_PREMIUM_WAIT_(%d+)$"))
                local current = io.now() or now
                if wait then retry_at = current + math.min(0x7fffffff - current, wait) end
            end
        end
        ctx.lock:set_interval(delay())
        if not save(ctx, {
            interval = interval, failures = failures, attempt = now, count = view.count, at = view.at,
            retry_at = retry_at,
        }) then view.status = "unsaved" end
        ctx.lock:done()
    end

    view.status = "checking"
    -- XTApp cancels pending jobs after 28 s. Leave time to save and draw.
    timer = io.after(24000, function() finish(nil) end)
    if not timer then
        finish(nil)
        return view
    end
    local ok = pcall(function()
        local session = load_session(ctx)
        if not session then return finish(nil) end
        local client = require("luagram.client").new(io, session)
        if refresh then return refresh(client, finish) end
        return client:unread(finish)
    end)
    if not ok then finish(nil) end
    return view
end

return M
