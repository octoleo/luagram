# XTEINK integration

Bundle `luagram.lua` and the Lua source files under `luagram/` in the XTApp package. Create a fresh
`require("luagram.xtapp").new(ctx)` for each session. The adapter sends binary
HTTPS requests directly to Telegram. The firmware reconnects saved Wi-Fi when
a request starts. It checks TLS using its trusted roots, so the clock must
be valid. The adapter rejects redirects, unexpected hosts, truncated replies
and oversized requests. XTApp accepts one request at a time, up to 64 KiB sent
and 128 KiB returned in memory.

## Standby

Standby is **off by default**. The opt-in check fetches the account's unread
count with `updates.getState`. It stores a count, timestamps and retry settings.
It never requests history, displays previews, or marks messages read. Reload
the conversation list in the foreground after unlock.

Include these fields in the integrating app's manifest. Networked lock
screens require API 2.23 or later. This example requests a ten-minute cycle.

```json
{
  "api": "2.23",
  "app_id": "octoleo.leafgram",
  "display_name": "LeafGram",
  "version": "0.1.0",
  "entry": "index.lua",
  "permissions": ["net"],
  "lockscreen": {
    "entry": "lock.lua",
    "interval_sec": 600,
    "net": true,
    "net_interval_sec": 600
  }
}
```

In the foreground, let the user explicitly request the lock screen with
`ctx.lockscreen:set_default()`. After the confirmation dialog, check
`ctx.lockscreen:is_default()` in `on_resume`. For an already selected lock
screen check immediately. Only after consent call
`require("luagram.standby").enable(ctx, 600)`. Check its `true` or
`nil, error` result. On logout, account change or opt-out call
`require("luagram.standby").disable(ctx)` to erase the summary and relinquish
this lock screen.

The app supplies a synchronous `load_session(ctx)` function that returns a
dedicated session or nil. Only call `require("luagram.session").decode(bytes)`
**after** authenticating and decrypting session bytes in the host application.
The session codec is serialization. XTApp private files isolate apps but do
not provide a hardware keystore. Never put a key or session into the package,
public files, logs or `ctx.state`. A lock-screen wake starts with empty RAM.
If the session requires a password to unlock and no secure unattended key is
available, keep standby disabled and sync in the foreground.

This example builds lock-screen callbacks from the application's session
loader. It displays only the count and whether the last check succeeded.

```lua
local standby = require("luagram.standby")

local function lock_callbacks(load_session)
    local view
    local function load(ctx)
        view = standby.start(ctx, load_session)
    end
    local function draw(ctx, g)
        g:clear()
        local x = ctx.screen.width // 2
        local label = view.count and ("Unread " .. view.count) or "LeafGram"
        g:text(x, 100, label, { font = ctx.fonts.large, align = "center" })
        g:text(x, 160, view.status, { font = ctx.fonts.small, align = "center" })
    end
    return load, draw
end

return lock_callbacks
```

Save this factory as `lock_callbacks.lua`. In `lock.lua`, supply the app's
loader as the argument to the factory, assigning the returned functions to
`on_load` and `on_draw`. The host may draw a cached frame before the network
completes. The view updates in place. Its `at` value is the Unix time of the
last success. Status is `off`, `cached`, `checking`, `fresh`, `stale` or
`unsaved`. A failed refresh retains the previous count and doubles the delay
up to one hour. A longer Telegram flood-wait deadline survives additional
wakes. The next success restores the configured interval.

For an application that needs a different refresh policy, pass a third
argument to `standby.start(ctx, load_session, refresh)`. LuaGram calls
`refresh(client, finish)` only on eligible wakes. Use one small RPC and
call `finish(count)` or `finish(nil, error)` once. For example, a host can
request one account difference page and commit it to its own encrypted
cache before reporting the count. Never advance a cursor after a failed
write. The same timeout and backoff apply.

### Firmware limits

* The host controls connectivity. A timed wake requires `ctx.device.lock_timer`
  and selection as the active lock screen. A reading cover can suppress timer
  wakes. There is no persistent WebSocket while asleep.
* At each wake `ctx.lock.net` controls access. The host can deny network access
  between network intervals, below 20% battery off the charger, or after three
  consecutive Wi-Fi connection failures until the user unlocks.
* The configured interval is 30–3600 seconds. The manifest's network interval
  can further limit it. Frequent Wi-Fi wakes shorten battery life.
* Each lock preparation callback has a one-second budget. XTApp allows up to
  28 seconds total for preparation. LuaGram sets an 18-second request timeout
  and a 24-second timer for the check. The firmware turns Wi-Fi off after the
  frame. A power interruption or host timeout can leave the previous summary.
* Verify on each physical reader with a test account. Check a saved network
  with Wi-Fi off, an unavailable network, the next successful wake, unlock
  and opt-out. The simulator and offline tests cannot measure radio behavior,
  battery drain or device execution time.

## Icons and still images

`require("luagram.icons").draw(g, kind, x, y, size)` draws a monochrome
symbol at 16–96 pixels (default 24). On failure it returns `nil, label` for
text-only display. `icons.label(kind)` always returns ASCII. Supported names
are `text`, `photo`, `video`, `audio`, `voice`, `file`, `sticker`, `poll`, `link`,
`service`, `private`, `group`, `channel`, `unread` and `reply`. These are type
indicators. Rendering emoji within message text depends on the selected font.

For an available photo preview, call `adapter.image(bytes, 128, 128)` once
outside drawing. XTApp can decode small JPEG, PNG and BMP pictures if the
device exposes image decoding. Pass `{ gray = true }` to `g:image` for a
four-level still frame where `ctx.screen.gray_still == 4`. Normal frames
use dithering. Use the photo icon when decoding fails. For a supported
Telegram link, `adapter.qr(url, 240)` creates a QR image on the device.
Draw QR codes without grayscale and preserve dark-on-light contrast in
dark mode. Release unused runtime images with `image:release()`. The host
allows eight runtime images totaling 512 KiB per session.

See the [XTApp Studio API 2.42.1 contract](https://github.com/linchuanXu/xtapp-studio-mcp-intl/blob/main/knowledge/index.json),
sections 2, 3, 6, 8, 9, 14, 15, 26, 27 and 28, and
[Telegram HTTPS transport](https://core.telegram.org/mtproto/transports#https).
