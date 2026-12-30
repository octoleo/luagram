rockspec_format = "3.0"
package = "luagram"
version = "scm-1"
source = {
    dir = "luagram",
    url = "git+https://github.com/octoleo/luagram.git",
}
description = {
    summary = "Portable Lua client for Telegram cloud accounts",
    detailed = [[Typed Telegram API requests, MTProto 2.0 and message and media helpers.
The host provides networking, random bytes, hashes and a dedicated session.
Native Linux modules are separate optional builds.]],
    homepage = "https://github.com/octoleo/luagram",
    license = "Apache-2.0",
}
dependencies = { "lua >= 5.3, < 5.6" }
build = {
    type = "builtin",
    modules = {
        luagram = "luagram.lua",
        ["luagram.actions"] = "luagram/actions.lua",
        ["luagram.aes"] = "luagram/aes.lua",
        ["luagram.auth"] = "luagram/auth.lua",
        ["luagram.authorize"] = "luagram/authorize.lua",
        ["luagram.big"] = "luagram/big.lua",
        ["luagram.challenge"] = "luagram/challenge.lua",
        ["luagram.exchange"] = "luagram/exchange.lua",
        ["luagram.kdf"] = "luagram/kdf.lua",
        ["luagram.srp"] = "luagram/srp.lua",
        ["luagram.client"] = "luagram/client.lua",
        ["luagram.icons"] = "luagram/icons.lua",
        ["luagram.media"] = "luagram/media.lua",
        ["luagram.messages"] = "luagram/messages.lua",
        ["luagram.mtproto"] = "luagram/mtproto.lua",
        ["luagram.peers"] = "luagram/peers.lua",
        ["luagram.preview"] = "luagram/preview.lua",
        ["luagram.schema"] = "luagram/schema.lua",
        ["luagram.schema_extra"] = "luagram/schema_extra.lua",
        ["luagram.session"] = "luagram/session.lua",
        ["luagram.sponsors"] = "luagram/sponsors.lua",
        ["luagram.standby"] = "luagram/standby.lua",
        ["luagram.sync"] = "luagram/sync.lua",
        ["luagram.tl"] = "luagram/tl.lua",
        ["luagram.xtapp"] = "luagram/xtapp.lua",
    },
}
