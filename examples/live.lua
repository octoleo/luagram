-- Run through tools/live. The encrypted session never travels to CI.
local client = require("luagram.client")
local session = require("luagram.session")
local mode = arg[1]
local function run()
    local account = assert(session.decode(io.read(275)))
    assert(not account.test, "unexpected test DC")
    local host = require("luagram.linux").new()
    local c = client.new(host, account, { device = "LuaGram Linux test" })
    -- The Linux adapter completes synchronously. Never print a server payload.
    local function call(target, method, ...)
        local result, failure
        local args = { ... }
        args[#args + 1] = function(value, err) result, failure = value, err end
        target[method](target, table.unpack(args))
        if result == nil then
            local reason = tostring(failure)
            if not reason:match("^[A-Za-z0-9_]+$") or #reason > 60 then reason = "request_failed" end
            io.stderr:write(method, " failed (", reason, ")\n")
            os.exit(1)
        end
        return result
    end
    if mode == "logout" then
        call(c, "logout")
        print("Session revoked. Remove the local encrypted test file.")
        return
    end
    assert(mode == "check" or mode == "saved" or mode == "media")
    local sync = c:sync()
    local state = call(sync, "state")
    assert(state.pts and state.unread_count)
    call(c, "dialogs", { limit = 3 })
    local self = { kind = "user", self = true }
    call(c, "history", self, { limit = 3 })
    call(sync, "account", state)
    print("PASS  Direct session, dialogs, Saved Messages history and update difference")
    if mode == "check" then return end
    local sample = "LuaGram " .. mode .. " check " .. c:new_id()
    local media = c:media()
    local options = {}
    if mode == "media" then
        local file = call(media, "upload", { name = "luagram-test.txt", size = #sample },
            function(offset, count) return sample:sub(offset + 1, offset + count) end)
        options.media = media:attachment(file, { mime_type = "text/plain" })
    end
    call(c, "send", self, sample, options)
    local function find(text)
        for _, item in ipairs(call(c, "history", self, { limit = 10 }).items) do
            if item.text == text then return item end
        end
        error("sent item absent")
    end
    local sent = find(sample)
    if mode == "media" then
        local data = ""
        call(media, "download", sent, { max_bytes = 4096 }, function(chunk)
            data = data .. chunk
            return true
        end)
        assert(data == sample)
        print("PASS  Saved Messages file upload, caption and byte-for-byte download")
    else
        local reply = "Reply to " .. sample
        call(c, "send", self, reply, { reply_to = sent.id })
        assert(find(reply).reply_to == sent.id)
        print("PASS  Saved Messages text, reply and readback")
    end
end

if not pcall(run) then
    io.stderr:write("Live check stopped. Verify the build and session. Check Saved Messages before retrying writes.\n")
    os.exit(1)
end
