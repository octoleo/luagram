#!/usr/bin/env bash
# Reconcile a stable, tested package with the OctoLeo Gitea APT feeds.
set +x
set -euo pipefail
umask 077
fail() { echo "LuaGram APT: $*" >&2; exit 1; }
[[ $# == 1 && $1 =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "Expected a stable release version."
name=lua-octoleo-luagram
deb="${name}_${1}_all.deb"
file="dist/$deb"
[[ -f $file && ! -L $file ]] || fail "Missing tested package."
[[ $(dpkg-deb -f "$file" Package) == "$name" && $(dpkg-deb -f "$file" Version) == "$1" &&
   $(dpkg-deb -f "$file" Architecture) == all ]] || fail "Package metadata mismatch."

origin=${VDM_PACKAGES_URL:-https://get.vastdevelopmentmethod.com}
origin=${origin%/}
[[ $origin =~ ^https://[a-zA-Z0-9.-]+(:[0-9]+)?$ ]] || fail "Expected an HTTPS repository origin."
: "${VDM_PACKAGES_USER:?Set the VDM publisher username}" "${VDM_PACKAGES_TOKEN:?Set the VDM publisher token}"
# The upload alone gets the credentials, on stdin. Never follow an authenticated redirect.
basic=$(printf '%s:%s' "$VDM_PACKAGES_USER" "$VDM_PACKAGES_TOKEN" | base64 -w0)
unset VDM_PACKAGES_USER VDM_PACKAGES_TOKEN
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
request=(curl --disable --silent --show-error --proto '=https' --connect-timeout 10 --max-time 90 --write-out '%{http_code}')
download() {
    "${request[@]}" --location --proto-redir '=https' --retry 2 --output "$tmp/public.deb" "$1"
}
for suite in noble resolute; do
    feed="$origin/api/packages/octoleo/debian/pool/$suite/main"
    status=$(download "$feed/$deb")
    if [[ $status == 404 ]]; then
        # A lost response or competing publish may still have stored the bytes.
        status=$(printf 'Authorization: Basic %s\n' "$basic" |
            "${request[@]}" --header @- --upload-file "$file" --output /dev/null "$feed/upload") || status=000
        case $status in
            201|409|000|5??) ;;
            *) fail "$suite upload returned HTTP $status." ;;
        esac
        for seconds in 0 1 2 4; do
            sleep "$seconds"
            status=$(download "$feed/$deb") || status=000
            if [[ $status == 200 ]]; then break; fi
        done
    fi
    [[ $status == 200 ]] || fail "$suite download returned HTTP $status."
    cmp -s "$file" "$tmp/public.deb" || fail "$suite serves different bytes. Refusing to replace a published version."
    echo "Verified $feed/$deb"
done
