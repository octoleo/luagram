local xtapp = require("luagram.xtapp")
local standby = require("luagram.standby")
local url = "https://aurora.web.telegram.org/apiw1"

-- A new context and new host objects on every wake, just as after deep sleep.
local function host(state, seconds)
    local ctx = {
        state = state or {}, device = { lock_timer = true }, screen = { gray_still = 4 },
        clock = { now = function() return { valid = seconds ~= nil, epoch_sec = seconds } end },
        lockscreen = {
            is_default = function(self) return self.selected end,
            clear_default = function(self) self.selected = false end,
        },
        lock = {
            net = true,
            set_interval = function(self, s) self.interval = s end,
            done = function(self) assert(not self.finished) self.finished = true end,
        },
        random = { bytes = function(_, n) return string.rep("r", n) end },
        hash = { sha1 = function(_, s) return "1" .. s end, sha256 = function(_, s) return "2" .. s end },
        image = { decode = function(_, _, opts) return opts end },
        qr = { encode = function(_, s, opts) return { url = s, size = opts.size } end },
        zlib = { decompress = function(_, bytes, opts) return opts.format .. bytes end },
    }
    function ctx:save_state()
        if self.full then return nil, "limit_exceeded" end
        self.saved = (self.saved or 0) + 1
        return true
    end
    function ctx:after(ms, cb)
        self.timer = { ms = ms, fire = cb, cancel = function(t) t.canceled = true end }
        return self.timer
    end
    ctx.net = { request = function(_, opts, cb)
        ctx.request, ctx.respond = opts, function(res) cb(ctx, res) end
        return {}
    end }
    return ctx
end

local ctx = host(nil, 10000)
local adapter = xtapp.new(ctx)
assert(adapter.now() == 10000 and adapter.random(2) == "rr")
assert(adapter.sha1("a") == "1a" and adapter.sha256("a") == "2a")
assert(adapter.gunzip("abc") == "gzipabc")
ctx.zlib.decompress = function() error("out of memory") end
assert(select(2, adapter.gunzip("abc")) == "decompression_failed")
assert(adapter.image("photo", 96, 80).gray and adapter.image("photo", 96, 80).max_w == 96)
ctx.screen.gray_still = 2
assert(not adapter.image("photo").gray and adapter.qr(url).size == 240)
ctx.image = nil
assert(select(2, adapter.image("photo")) == "image_unavailable")

local function check_post(target, data, response, expected_error)
    local calls = 0
    ctx.request = nil
    adapter.post(target, data, function(body, err)
        calls = calls + 1
        assert(err == expected_error, tostring(err))
        if err then assert(body == nil) else assert(body == response.body) end
    end)
    if response then
        assert(calls == 0 and ctx.request.url == target and ctx.request.method == "POST")
        assert(ctx.request.body == data and ctx.request.headers["content-type"] == "application/octet-stream")
        ctx.respond(response)
    else
        assert(not ctx.request)
    end
    assert(calls == 1)
end

for _, bad in ipairs({
    "http://aurora.web.telegram.org/api", "https://aurora.web.telegram.org.example.org/api",
    url .. "?token=invalid", "https://pluto.web.telegram.org:8443/api", "https://invalid.web.telegram.org/api",
    "https://user@pluto.web.telegram.org/api", "https://venus.web.telegram.org/apis",
    url .. "1", url .. "_test", url .. "/",
}) do check_post(bad, "x", nil, "invalid_endpoint") end
check_post(url, string.rep("x", 65537), nil, "invalid_body")
check_post(url, "\0\255", { ok = true, status = 200, body = "a\0b", bytes = 3 })
assert(ctx.request.timeout_ms == 18000)
ctx.lock = nil
check_post("https://venus-1.web.telegram.org:443/api_test", "x", { ok = true, status = 200, body = "y" })
check_post("https://venus.web.telegram.org/apiw_test1", "x", { ok = true, status = 200, body = "y" })
check_post(url, "x", { ok = true, status = 403, body = "denied" }, "http_403")
assert(ctx.request.timeout_ms == 30000)
check_post(url, "x", { ok = true, status = 302, body = "" }, "http_302")
check_post(url, "x", { ok = true, status = 200, body = "x", bytes = 2 }, "invalid_response")
check_post(url, "x", { ok = true, status = 200, body = "x", err = "limit_exceeded" }, "limit_exceeded")
check_post(url, "x", { ok = false, err = "timeout" }, "timeout")
ctx.net.request = function() return nil, "busy" end
check_post(url, "x", nil, "busy")
ctx.net = nil
check_post(url, "x", nil, "network_unavailable")
adapter = xtapp.new(host())
check_post(url, "x", nil, "invalid_clock")

-- Stub just the protocol boundary, driving the actual adapter and timer.
local previous = package.loaded["luagram.client"]
local function session() return { dc = 3, api_id = 42, auth_key = string.rep("s", 256), test = false } end
package.loaded["luagram.client"] = { new = function(io, s)
    assert(s.dc == 3 and #s.auth_key == 256)
    return { unread = function(_, done)
        io.post(url, "state", function(data, err) done(tonumber(data), err) end)
    end }
end }

local state = ctx.state
local function wake(seconds) return host(state, seconds) end
assert(standby.start(wake(10000), session).status == "off")
assert(select(2, standby.enable(ctx)) == "confirmation_required")
ctx.lockscreen.selected = true
ctx.device.lock_timer = false
assert(select(2, standby.enable(ctx)) == "unsupported")
ctx.device.lock_timer = true
assert(not standby.enable(ctx, 29) and not standby.enable(ctx, 3601))
assert(standby.enable(ctx))
local function forbidden() error("should not load the session") end
local asleep = wake(9999)
asleep.lock.net = false
assert(standby.start(asleep, forbidden).status == "cached" and not asleep.timer)
local invalid = wake(nil)
assert(standby.start(invalid, forbidden).status == "stale" and not invalid.timer)
local a = wake(10000)
local first = standby.start(a, session)
assert(first.status == "checking" and a.timer.ms == 24000 and a.request.body == "state")
a.respond({ ok = true, status = 200, body = "3" })
assert(first.count == 3 and first.at == 10000 and first.status == "fresh")
assert(a.timer.canceled and a.lock.finished and a.saved == 1)
a.timer.fire()
assert(a.saved == 1 and first.status == "fresh")
for k, value in pairs(state.luagram_standby) do
    assert(type(value) == "number", "unexpected saved data in " .. k)
end

local b = wake(10060)
assert(standby.start(b, forbidden).count == 3 and not b.timer)
local c = wake(10600)
local later = standby.start(c, session)
c.respond({ ok = false, err = "no_network" })
assert(later.status == "stale" and later.count == 3 and later.at == 10000 and c.lock.interval == 1200)
assert(standby.start(wake(11200), forbidden).status == "stale")
local d = wake(11800)
local timed = standby.start(d, session)
d.timer.fire()
d.respond({ ok = true, status = 200, body = "1" })
assert(timed.count == 3 and timed.status == "stale" and d.lock.interval == 2400 and d.saved == 1)
local e = wake(14200)
assert(standby.start(e, function() return nil end).status == "stale" and not e.request)
assert(e.lock.interval == 3600)
local f = wake(17800)
local fresh = standby.start(f, session)
f.respond({ ok = true, status = 200, body = "0" })
assert(fresh.status == "fresh" and fresh.count == 0 and f.lock.interval == 600)
local g = wake(18400)
g.full = true
local unsaved = standby.start(g, session)
g.respond({ ok = true, status = 200, body = "7" })
assert(unsaved.status == "unsaved" and state.luagram_standby.count == 0)
assert(standby.disable(ctx) and not ctx.lockscreen.selected and state.luagram_standby == nil)
assert(standby.start(wake(19000), session).status == "off")
local rate = host({ luagram_standby = { interval = 600 } }, 19000)
local limited = standby.start(rate, session)
rate.respond({ ok = false, err = "FLOOD_WAIT_7200" })
assert(limited.status == "stale" and rate.state.luagram_standby.retry_at == 26200)
local suppressed = host(rate.state, 25000)
assert(standby.start(suppressed, forbidden).status == "stale" and not suppressed.timer)
local resumed = host(rate.state, 26200)
assert(standby.start(resumed, session).status == "checking")
resumed.respond({ ok = true, status = 200, body = "1" })
assert(not resumed.state.luagram_standby.retry_at)
local custom = host({ luagram_standby = { interval = 120 } }, 29000)
local refreshed = standby.start(custom, session, function(client, done)
    assert(client.unread)
    done(8)
    done(12)
end)
assert(refreshed.status == "fresh" and refreshed.count == 8 and custom.saved == 1)
assert(not custom.request)
package.loaded["luagram.client"] = previous

local icons = require("luagram.icons")
for _, size in ipairs({ 16, 24, 32, 96 }) do
    local total = 0
    local g = {}
    function g:polyline(points, opts)
        assert(#points >= 4 and #points % 2 == 0 and opts.line_width > 0)
        for _, p in ipairs(points) do assert(p >= 5 and p < size + 5) end
        total = total + 1
    end
    function g:circle(cx, cy, r, opts)
        assert(r > 0 and opts.line_width > 0 and cx - r >= 5 and cy - r >= 5)
        assert(cx + r <= size + 5 and cy + r <= size + 5)
        total = total + 1
    end
    local names = "text photo video audio voice file sticker poll link service private group channel unread reply"
    for name in names:gmatch("%w+") do
        local before = total
        assert(icons.draw(g, name, 5, 5, size))
        assert(total > before and icons.label(name) == "[" .. name .. "]")
    end
    assert(select(2, icons.draw(g, "missing", 5, 5)) == "[message]")
    assert(select(2, icons.draw(g, "link", 5, 5, 1)) == "[link]")
    g.polyline = function() return nil, "inactive" end
    assert(select(2, icons.draw(g, "reply", 5, 5)) == "[reply]")
end
assert(select(2, icons.draw(nil, "photo")) == "[photo]")

-- Exercise a real client request through a mock host. No network call, real
-- account or working credentials. Protocol reply fixtures live in mtproto.lua.
local integration = host({ luagram_standby = { interval = 600 } }, 1700000000)
integration.hash.sha1 = function() return string.rep("a", 20) end
integration.hash.sha256 = function() return string.rep("b", 32) end
local check = standby.start(integration, session)
assert(check.status == "checking" and integration.request.url == url)
assert(#integration.request.body > 24 and integration.request.body:sub(1, 8) == "aaaaaaaa")
integration.respond({ ok = false, err = "no_network" })
assert(check.status == "stale" and integration.lock.finished)
print("XTApp transport, standby and icon checks passed")
