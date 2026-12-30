-- Synchronous Linux adapter for desktop clients and the local live checks.
local native = require("luagram.linux_native")
local M = {}

function M.new()
    return {
        now = os.time,
        random = native.random,
        sha1 = native.sha1,
        sha256 = native.sha256,
        pbkdf2_sha512 = native.pbkdf2_sha512,
        ige = native.ige,
        md5 = native.md5,
        md5_new = native.md5_new,
        gunzip = native.gunzip,
        post = function(url, body, done)
            return done(native.post(url, body))
        end,
    }
end

return M
