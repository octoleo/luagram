#!/usr/bin/env bash
# Select one stable version per commit. The caller holds the release queue
# from this lookup through publication and checks out the full tag history.
set -euo pipefail
export LC_ALL=C
stable='^v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)$'
head=$(git rev-parse --verify HEAD)
fail() { echo "LuaGram release: $*" >&2; exit 1; }

# A maintainer can still publish a specific stable tag (e.g. a minor bump).
if (( $# )); then
    [[ $# == 1 && $1 =~ $stable ]] || fail "Expected a stable vMAJOR.MINOR.PATCH tag."
    [[ $(git rev-parse --verify "refs/tags/$1^{commit}") == "$head" ]] || fail "Tag does not match HEAD."
    echo "$1"
    exit 0
fi

tags=$(git tag --list 'v*' --sort=-v:refname)
latest=
while IFS= read -r tag; do
    [[ $tag =~ $stable ]] || continue
    if [[ -z $latest ]]; then latest=$tag; fi
    if [[ $(git rev-parse --verify "refs/tags/$tag^{commit}") == "$head" ]]; then
        echo "$tag"
        exit 0
    fi
done <<< "$tags"

[[ -n $latest ]] || fail "No stable tag. Publish an initial release before enabling automatic patches."
# Never put an older, previously failed commit ahead of its released successor.
if git merge-base --is-ancestor "$head" "refs/tags/$latest"; then
    fail "A newer commit is already released."
fi
IFS=. read -r major minor patch <<< "${latest#v}"
subjects=$(git log --format=%s "refs/tags/$latest..HEAD")
if grep -Eq '^[a-z]+(\([^)]+\))?!: ' <<< "$subjects"; then
    (( major + 1 > major )) || fail "Major version overflow."
    echo "v$((major + 1)).0.0"
elif grep -Eq '^feat(\([^)]+\))?: ' <<< "$subjects"; then
    (( minor + 1 > minor )) || fail "Minor version overflow."
    echo "v$major.$((minor + 1)).0"
else
    (( patch + 1 > patch )) || fail "Patch version overflow."
    echo "v$major.$minor.$((patch + 1))"
fi
