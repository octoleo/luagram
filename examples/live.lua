-- Read an authenticated LG01 session from stdin. Never log account content.
local client = require("luagram.client")
local session = require("luagram.session")
local mode = arg[1]
local function run()
    if mode == "pair" then
        local function failure(stage, reason)
            io.stderr:write("FAIL  Pair ", stage, "\n")
            if type(reason) == "string" and #reason < 64 and reason:match("^[A-Za-z_][A-Za-z0-9_]*$") then
                io.stderr:write(reason, "\n")
            end
        end
        local pair = require("examples.pair")
        local ok = pair.run(io.read(551), os.getenv("LUAGRAM_TEST_GROUP_ID"),
            os.getenv("LUAGRAM_TEST_CHANNEL_ID"), print, failure)
        if not ok then os.exit(1) end
        return
    end
    local account = assert(session.decode(io.read(275)))
    assert(not account.test, "unexpected test DC")
    local host = require("luagram.linux").new()
    if mode == "selftest" then
        assert(account.api_id == 1 and account.dc == 2)
        account.test = true
        local function offline(url, body, done)
            assert(url == "https://venus.web.telegram.org/apiw_test1" and #body > 24)
            done(nil, "offline")
        end
        host.post = offline
        for i = 1, 2 do
            if i == 2 then host.ige = nil end
            local completed = false
            client.new(host, account):unread(function(value, err)
                assert(value == nil and err == "offline")
                completed = true
            end)
            assert(completed)
        end
        print("PASS  Offline Docker session restore and encrypted requests")
        return
    end
    if mode == "portable" or mode == "lifecycle" then host.ige = nil end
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
            if reason:match("^http_%d%d%d$") then
                io.stderr:write("HTTPS transport error. Keep your session and run tools/live network ",
                    account.dc, " to check this endpoint without logging in.\n")
            elseif reason == "invalid_endpoint" then
                io.stderr:write("Run make native to rebuild the Linux adapter after updating LuaGram.\n")
            end
            error("request_failed", 0)
        end
        return result
    end
    if mode == "logout" then
        call(c, "logout")
        print("Session revoked. Remove the local encrypted test file.")
        return
    end
    assert(mode == "check" or mode == "portable" or mode == "saved" or mode == "media" or mode == "lifecycle")
    local identity = call(c, "request", { _ = "users.getUsers", id = { { _ = "inputUserSelf" } } })
    assert(#identity == 1 and identity[1].self and not identity[1].bot and not identity[1].deleted)
    local sync = c:sync()
    local state = call(sync, "state")
    assert(state.pts and state.unread_count)
    call(c, "dialogs", { limit = 3 })
    local self = { kind = "user", self = true }
    local recent = call(c, "history", self, { limit = mode == "lifecycle" and 10 or 3 })
    call(sync, "account", state)
    print("PASS  Direct session, identity, dialogs, Saved Messages and update difference")
    if mode == "check" or mode == "portable" then return end
    if mode == "lifecycle" then
        -- Warn about possible leftovers, without logging or adopting their IDs.
        for _, item in ipairs(recent.items) do
            local token = item.text:match("^LuaGram CI (%x+) %a+$")
            if token and #token == 32 then
                print("INFO  Saved Messages earlier test marker visible")
                break
            end
        end
        return require("examples.saved_messages")(c, call, identity[1].id, print,
            function(line) io.stderr:write(line, "\n") end)
    end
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
