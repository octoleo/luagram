#!/usr/bin/env bash
# Check a built package without installing anything on the runner.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
if (( $# != 1 )); then
    echo "Usage: tests/deb.sh VERSION" >&2
    exit 2
fi
package=luagram
deb="dist/${package}_${1}_all.deb"
[[ $(dpkg-deb -f "$deb" Package) == "$package" ]]
[[ $(dpkg-deb -f "$deb" Version) == "$1" ]]
[[ $(dpkg-deb -f "$deb" Architecture) == all ]]
dpkg-deb -c "$deb" | awk '$2 != "root/root" {print "Unexpected ownership:", $0; exit 1}'

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
dpkg-deb --raw-extract "$deb" "$work/root"
cp luagram-scm-1.rockspec "$work/spec"
cd "$work/root"
md5sum --check --quiet DEBIAN/md5sums
test -s "usr/share/doc/$package/copyright"
gzip -t "usr/share/doc/$package/changelog.gz"

# Check every ABI tree, including 5.5 on runners without a 5.5 interpreter.
lua5.4 -E - > "$work/expected" <<'LUA'
local spec = {}
assert(loadfile("../spec", "t", spec))()
for _, path in pairs(spec.build.modules) do print(path) end
LUA
sort -o "$work/expected" "$work/expected"
for abi in 5.3 5.4 5.5; do
    tree="usr/share/lua/$abi"
    find "$tree" ! -type d -printf '%P\n' | sort | diff -u "$work/expected" -
    while IFS= read -r path; do
        [[ -f $tree/$path && $tree/$path -ef usr/share/lua/5.3/$path ]]
    done < "$work/expected"

    if [[ $abi == 5.5 ]] && ! command -v lua5.5 >/dev/null; then continue; fi
    "lua$abi" -E - "$tree" "$abi" "$1" <<'LUA'
assert(_VERSION == "Lua " .. arg[2])
package.path, package.cpath = arg[1] .. "/?.lua", ""
local spec = {}
assert(loadfile("../spec", "t", spec))()
for name in pairs(spec.build.modules) do assert(require(name)) end
assert(type(require("luagram").new) == "function")
assert(require("luagram").VERSION == arg[3], "wrong packaged LuaGram version")
assert(require("luagram.tl").layer == require("luagram.schema_extra").layer)
print("Debian package imports passed on " .. _VERSION)
LUA
done
