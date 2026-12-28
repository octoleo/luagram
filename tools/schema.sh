#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
commit=ee5819bf3913f9e61cb4135c07bb37f58798711e
sha256=8d4e3e6ff6ab3c1ff76673d61b8c8d7070d99b62400c0d72a3954a742cdcdf63
source_url="https://raw.githubusercontent.com/telegramdesktop/tdesktop/$commit/Telegram/SourceFiles/mtproto/scheme/api.tl"
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
if [ "$#" -eq 0 ]; then
    curl --fail --silent --show-error "$source_url" -o "$dir/api.tl"
else
    cp -- "$1" "$dir/api.tl"
fi
printf '%s  %s\n' "$sha256" "$dir/api.tl" | sha256sum --check --status
"${LUA:-lua}" tools/schema.lua "$dir/api.tl" > "$dir/schema.lua"
"${LUA:-lua}" tools/schema.lua "$dir/api.tl" --extended > "$dir/schema_extra.lua"
mv "$dir/schema.lua" "$dir/schema_extra.lua" luagram/
