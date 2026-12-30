#!/usr/bin/env bash
# The unqualified name is a different project. Always verify the publisher.
set +x
set -euo pipefail
version=${1:?Expected release version}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
rock=luagram-$version-1
publisher=llewellyn/luagram
cd dist
sha256sum --strict --check SHA256SUMS.luarocks
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
key=${LUAROCKS_API_KEY:?Set LUAROCKS_API_KEY for automatic releases}
unset LUAROCKS_API_KEY
registry=(luarocks --lua-version=5.4 --only-server=https://luarocks.org)
# LuaRocks may repack archives. Never force an upload over an existing version.
if ! (cd "$tmp" && "${registry[@]}" download --rockspec "$publisher" "$version-1"); then
    luarocks upload --temp-key="$key" "$rock.rockspec" "$rock.src.rock"
fi
unset key
unzip -q "$rock.all.rock" 'lua/*' -d "$tmp/expected"
for delay in 0 5 15 30 60; do
    sleep "$delay"
    tree="$tmp/install-$delay"
    if "${registry[@]}" --tree="$tree" install "$publisher" "$version-1"; then
        diff -r "$tmp/expected/lua" "$tree/share/lua/5.4"
        lua5.4 -E - "$tree" "$version" <<'LUA'
package.path, package.cpath = arg[1] .. "/share/lua/5.4/?.lua", ""
local client = require("luagram")
assert(client.VERSION == arg[2] and client.new and require("luagram.authorize").create)
LUA
        echo "Verified $publisher $version-1 in a clean LuaRocks tree."
        exit 0
    fi
done
echo "Could not verify $publisher $version-1." >&2
exit 1
