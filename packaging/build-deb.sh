#!/usr/bin/env bash
# Build the portable Lua library without root, network access or live credentials.
set -euo pipefail
export LC_ALL=C
umask 022
cd "$(dirname "$0")/.."

if (( $# != 1 )) || [[ ! $1 =~ ^(0~git[0-9]+|(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*))$ ]]; then
    echo "Usage: packaging/build-deb.sh 0~gitNUMBER|MAJOR.MINOR.PATCH" >&2
    exit 2
fi
package=luagram
version=$1
spec=luagram-scm-1.rockspec
maintainer='Octoleo <octoleo@users.noreply.github.com>'
homepage=https://github.com/octoleo/luagram
if [[ -z ${SOURCE_DATE_EPOCH:-} ]]; then
    SOURCE_DATE_EPOCH=$(git log -1 --format=%ct 2>/dev/null || stat -c %Y "$spec")
fi
export SOURCE_DATE_EPOCH
stamp=$(date -u --date="@$SOURCE_DATE_EPOCH" --rfc-email)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
root="$work/root"
lua="$root/usr/share/lua"
doc="$root/usr/share/doc/$package"
mkdir -p "$root/DEBIAN" "$doc" "$lua"/{5.3,5.4,5.5}/luagram

# Reuse the rockspec's allowlist instead of copying a developer's working tree.
lua5.4 -E - "$spec" > "$work/modules" <<'LUA'
local spec = {}
assert(loadfile(arg[1], "t", spec))()
assert(spec.build.modules.luagram == "luagram.lua")
for name, path in pairs(spec.build.modules) do
    assert(path == "luagram.lua" or path:match("^luagram/[%w_]+%.lua$"))
    assert(name:gsub("%.", "/") .. ".lua" == path)
    print(path)
end
LUA
while IFS= read -r path; do
    [[ -f $path && ! -L $path ]]
    install -m 0644 "$path" "$lua/5.3/$path"
    for abi in 5.4 5.5; do
        ln -sr "$lua/5.3/$path" "$lua/$abi/$path"
    done
done < "$work/modules"
# All ABI trees share this client via relative symlinks.
sed -i "s/^Client\.VERSION = \"scm\"$/Client.VERSION = \"$version\"/" "$lua/5.3/luagram/client.lua"

{
    printf 'LuaGram contributors\nUpstream source: %s\n\n' "$homepage"
    cat LICENSE
} > "$doc/copyright"
gzip -n -9 > "$doc/changelog.gz" <<EOF
$package ($version) stable; urgency=medium

  * Package the portable LuaGram modules for Lua 5.3, 5.4 and 5.5.

 -- $maintainer  $stamp
EOF
(
    cd "$root"
    find usr -type f -print0 | sort -z | xargs -0 md5sum > DEBIAN/md5sums
)
# Debian counts each directory and rounds each file up to a whole KiB.
size=$(find "$root/usr" -printf '%y %s\n' | awk '{n += ($1 == "d" ? 1 : int(($2+1023)/1024))} END {print n}')
cat > "$root/DEBIAN/control" <<EOF
Package: $package
Version: $version
Section: interpreters
Priority: optional
Architecture: all
Multi-Arch: foreign
Maintainer: $maintainer
Installed-Size: $size
Provides: lua-luagram, lua5.3-luagram, lua5.4-luagram, lua5.5-luagram
Suggests: lua5.4 | lua5.3 | lua5.5
Homepage: $homepage
Description: portable Lua client for Telegram cloud accounts
 LuaGram provides typed Telegram requests, MTProto 2.0, message helpers
 and media transfers. The host application supplies its own session,
 networking, random bytes and hashes. Native adapters are separate.
EOF

# Normalize both older checkout timestamps and freshly created symlinks.
find "$root" -exec touch --no-dereference --date="@$SOURCE_DATE_EPOCH" {} +
output="${package}_${version}_all.deb"
dpkg-deb --root-owner-group -Zxz --build "$root" "$work/$output"
mkdir -p dist
mv "$work/$output" "dist/$output"
