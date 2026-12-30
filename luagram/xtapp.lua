-- XTApp 2.x host adapter. Construct one for each foreground or lock session.
local M = {}

local dc = { pluto = true, venus = true, aurora = true, vesta = true, flora = true }
local paths = { api = true, apiw = true, api_test = true, apiw_test = true,
                apiw1 = true, apiw_test1 = true }

-- Only accept Telegram's HTTPS MTProto endpoints. No credentials, query
-- strings, proxies, alternative ports or redirects belong in this transport.
local function endpoint(url)
    if type(url) ~= "string" then return false end
    local name, port, path = url:match("^https://([a-z1%-]+)%.web%.telegram%.org([:0-9]*)/([a-z_1]+)$")
    if port ~= "" and port ~= ":443" then return false end
    return dc[(name:gsub("%-1$", ""))] and paths[path]
end

function M.new(ctx)
    local adapter = {}

    function adapter.now()
        local t = ctx.clock:now()
        if not t.valid or not t.epoch_sec then return nil, "invalid_clock" end
        return t.epoch_sec
    end

    if ctx.clock and ctx.clock.millis then
        function adapter.millis() return ctx.clock:millis() end
    end

    function adapter.random(count)
        return ctx.random:bytes(count)
    end

    function adapter.sha1(data)
        return ctx.hash:sha1(data)
    end

    function adapter.sha256(data)
        return ctx.hash:sha256(data)
    end

    function adapter.gunzip(data)
        -- The host checks CRC and size. It may raise on heap exhaustion.
        local ok, result, err = pcall(ctx.zlib.decompress, ctx.zlib, data, { format = "gzip" })
        if not ok then return nil, "decompression_failed" end
        return result, err
    end

    function adapter.after(ms, callback)
        if ctx.lock and not ctx.lock.net then return nil, "inactive" end
        return ctx:after(ms, function() callback() end)
    end

    function adapter.post(url, data, callback)
        if not endpoint(url) then return callback(nil, "invalid_endpoint") end
        if type(data) ~= "string" or #data > 65536 then
            return callback(nil, "invalid_body")
        end
        if not ctx.net or (ctx.lock and not ctx.lock.net) then
            return callback(nil, "network_unavailable")
        end
        if not adapter.now() then return callback(nil, "invalid_clock") end

        -- request wakes saved Wi-Fi, even from sleep when lock.net is true.
        local job, err = ctx.net:request({
            method = "POST", url = url, body = data,
            headers = { ["content-type"] = "application/octet-stream" },
            timeout_ms = ctx.lock and 18000 or 30000,
        }, function(_, res)
            -- XTApp can report ok=true for a truncated or non-2xx response.
            if res.err or not res.ok then return callback(nil, res.err or "io_error") end
            if res.status ~= 200 then return callback(nil, "http_" .. tostring(res.status)) end
            if type(res.body) ~= "string" or #res.body == 0 or #res.body > 131072
                or (res.bytes and #res.body ~= res.bytes) then
                return callback(nil, "invalid_response")
            end
            return callback(res.body, nil)
        end)
        if not job then return callback(nil, err or "io_error") end
        return job
    end

    -- Runtime image handles are owned by the caller. Release after use.
    function adapter.image(data, w, h)
        if not ctx.image or not ctx.image.decode then return nil, "image_unavailable" end
        return ctx.image:decode(data, {
            max_w = w or 128, max_h = h or 128, gray = ctx.screen.gray_still == 4,
        })
    end

    function adapter.qr(url, size)
        return ctx.qr:encode(url, { size = size or 240 })
    end

    return adapter
end

return M
