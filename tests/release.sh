#!/usr/bin/env bash
set -euo pipefail
script=$(realpath "$(dirname "$0")/../packaging/release-tag.sh")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git init -q -b main "$tmp"
cd "$tmp"
git config user.name "LuaGram Tests"
git config user.email tests@example.invalid
commit() { git -c commit.gpgsign=false commit --allow-empty -qm "$1"; }
reject() { if bash "$script" "$@" 2>/dev/null; then echo "Unexpected release." >&2; exit 1; fi; }

commit initial
reject
git tag v1.8.9
git tag -a v1.10.9 -m stable
git tag v1.11.0-rc.1
git tag v1.12.00
git tag v1.10.10+build
git tag other
[[ $(bash "$script") == v1.10.9 ]]
commit change
old=$(git rev-parse HEAD)
[[ $(bash "$script") == v1.10.10 ]]
reject v1.10.9
reject v1.11.0-rc.1
reject v1.10.10
reject "v1.10.10;exit"
commit successor
git tag v1.10.10
[[ $(bash "$script") == v1.10.10 ]]
[[ $(bash "$script" v1.10.10) == v1.10.10 ]]
git checkout -q --detach "$old"
reject
git checkout -q main
commit next
[[ $(bash "$script") == v1.10.11 ]]
commit "feat(login): new authorization flow"
commit "fix: keep feature choice on follow-up"
[[ $(bash "$script") == v1.11.0 ]]
commit "refactor(api)!: remove deprecated methods"
[[ $(bash "$script") == v2.0.0 ]]
git tag v2.0.0
commit "fix: patch"
[[ $(bash "$script") == v2.0.1 ]]
echo "Stable versions, numeric ordering, manual tags, retries and stale commits passed"
