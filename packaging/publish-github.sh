#!/usr/bin/env bash
# Attach the tested artifacts to the exact commit. A retry only fills gaps.
set -euo pipefail
tag=${1:?Expected release tag}
repo=${GITHUB_REPOSITORY:?}
sha=${GITHUB_SHA:?}
[[ $(git rev-parse HEAD) == "$sha" ]]
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
version=${tag#v}
rock=luagram-$version-1
assets=("$rock.rockspec" "$rock.src.rock" "$rock.all.rock" "luagram_${version}_all.deb"
        SHA256SUMS.luarocks SHA256SUMS.debian)
cd dist
sha256sum --strict --check SHA256SUMS.luarocks SHA256SUMS.debian
for asset in "${assets[@]}"; do [[ -s $asset && ! -L $asset ]]; done

# Check the remote tag again in case someone published during the build.
check_tag() {
    local refs commit
    refs=$(git ls-remote --tags origin "refs/tags/$tag" "refs/tags/$tag^{}") || exit 1
    [[ -n $refs ]] || return 1
    commit=$(awk '$2 ~ /\^\{\}$/ {peeled=$1} NR==1 {direct=$1} END {print peeled ? peeled : direct}' <<< "$refs")
    if [[ $commit != "$sha" ]]; then
        echo "Refusing to publish over a tag on a different commit." >&2
        exit 1
    fi
}

if ! check_tag; then
    gh release create "$tag" "${assets[@]}" --repo "$repo" --target "$sha" \
        --title "LuaGram $version" --generate-notes
    check_tag
elif ! gh release view "$tag" --repo "$repo" >/dev/null; then
    gh release create "$tag" "${assets[@]}" --repo "$repo" --verify-tag \
        --title "LuaGram $version" --generate-notes
fi
# Also handle an existing stable release made manually by a maintainer.
published=$(gh release view "$tag" --repo "$repo" --json isDraft,isPrerelease,assets)
jq -e '(.isDraft or .isPrerelease) | not' <<< "$published" >/dev/null
for asset in "${assets[@]}"; do
    if ! jq -e --arg name "$asset" 'any(.assets[]; .name == $name)' <<< "$published" >/dev/null; then
        gh release upload "$tag" --repo "$repo" "$asset"
    fi
done
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
gh release download "$tag" --repo "$repo" --dir "$tmp"
for asset in "${assets[@]}"; do cmp "$asset" "$tmp/$asset"; done
echo "Verified all six GitHub assets for $tag at $sha."
