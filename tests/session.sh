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

# Exercise the same shell entry point an operator uses. Only replace pinentry
# with a throwaway passphrase. GnuPG and the export code both run for real.
export REAL_GPG
REAL_GPG=$(command -v gpg)
cat > "$GNUPGHOME/gpg" <<'SH'
#!/usr/bin/env bash
exec "$REAL_GPG" "$@" --batch --pinentry-mode loopback --passphrase-file "$GNUPGHOME/pass"
SH
chmod 700 "$GNUPGHOME/gpg"
export LUAGRAM_SESSION="$GNUPGHOME/ci.gpg" TELEGRAM_API_ID=123
export TELEGRAM_API_HASH
TELEGRAM_API_HASH=$(openssl rand -hex 16)
{
    printf 'LG01\x7b\x00\x00\x00\x02\x00'
    head -c 256 /dev/urandom
} > "$GNUPGHOME/plain"
gpg "${gpg_options[@]}" --symmetric --cipher-algo AES256 --output - \
    < "$GNUPGHOME/plain" > "$LUAGRAM_SESSION"
PATH="$GNUPGHOME:$PATH" tools/live export
/usr/bin/python3 -I - <<'PY'
import os
import runpy
from pathlib import Path

restore = runpy.run_path("tools/ci_session.py")["restore"]
export = Path(os.environ["LUAGRAM_SESSION"] + ".ci.b64")
assert export.stat().st_mode & 0o777 == 0o600
raw = restore(os.environ["TELEGRAM_API_ID"], os.environ["TELEGRAM_API_HASH"], export.read_text())
assert raw == (export.parent / "plain").read_bytes()
PY
echo "Encrypted GPG to Actions export passed"
