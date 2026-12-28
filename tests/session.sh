#!/usr/bin/env bash
# Isolated GPG home, throwaway key and synthetic bytes. No Telegram traffic.
set -euo pipefail
umask 077
export GNUPGHOME
GNUPGHOME=$(mktemp -d)
trap 'gpgconf --kill gpg-agent || true; rm -rf "$GNUPGHOME"' EXIT
openssl rand -hex 32 > "$GNUPGHOME/pass"
gpg_options=(--no-options --batch --pinentry-mode loopback --passphrase-file "$GNUPGHOME/pass")
for size in 266 274; do
    head -c "$size" /dev/urandom > "$GNUPGHOME/plain"
    gpg "${gpg_options[@]}" --symmetric --cipher-algo AES256 --output - \
        < "$GNUPGHOME/plain" > "$GNUPGHOME/test.gpg"
    gpg "${gpg_options[@]}" --max-output 274 --decrypt \
        < "$GNUPGHOME/test.gpg" | cmp - "$GNUPGHOME/plain"
done
echo "Synthetic GPG session round trips passed"
