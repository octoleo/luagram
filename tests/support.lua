-- An in-memory peer boundary. Real TL requests and typed replies cross it.
local tl = require("luagram.tl")
local Client = require("luagram.client")
local function fixture()
    local t = {
        io = { random = function(n) return ("r"):rep(n) end },
        session = { api_id = 123, dc = 2, auth_key = ("k"):rep(256), test = true },
        calls = 0,
    }
    local transport = {}
    function transport:call(body, callback)
        t.calls = t.calls + 1
        local request = tl.decode(body)
        if t.calls == 1 or self.needs_init then
            assert(request._ == "invokeWithLayer" and request.layer == tl.layer)
            assert(request.query._ == "initConnection" and request.query.api_id == 123)
            assert(request.query.app_version == t.client.version)
            request = request.query.query
            self.needs_init = nil
        end
        assert(request._ == t.method, request._ .. " vs " .. tostring(t.method))
        t.query = request
        local function respond()
            if t.failure then return callback(nil, t.failure, 400) end
            if t.invalid then return callback("junk") end
            local value = t.reply
            if type(value) == "function" then value = value(request) end
            callback(tl.encode(value, request))
        end
        if t.defer then t.pending = respond else respond() end
    end
    function t:expect(method, reply)
        self.method, self.reply = method, reply
        self.result, self.error, self.code, self.done = nil, nil, nil, false
        return function(result, err, code)
            assert(not self.done, "callback called twice")
            self.result, self.error, self.code, self.done = result, err, code, true
        end
    end
    function t:ok()
        assert(self.done and not self.error and self.result ~= nil, self.error or "missing callback")
        return self.result
    end
    t.client = Client.new(t.io, t.session, { transport = transport })
    return t
end
return fixture
