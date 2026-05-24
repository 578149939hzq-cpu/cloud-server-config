#!/usr/bin/env bash
set -euo pipefail

CODEx_WRAPPER_DIR="/usr/local/lib/node_modules/@openai/codex"
NATIVE_DIR="$CODEx_WRAPPER_DIR/node_modules/@openai/codex-linux-x64"
TMP_DIR="/tmp/codexfix"
TARBALL_URL="https://registry.npmjs.org/@openai/codex/-/codex-0.133.0-linux-x64.tgz"

if [ ! -f "$CODEx_WRAPPER_DIR/bin/codex.js" ]; then
  echo "Wrapper package missing at $CODEx_WRAPPER_DIR" >&2
  exit 1
fi

rm -rf "$TMP_DIR"
mkdir -p "$TMP_DIR" "$(dirname "$NATIVE_DIR")"

curl -L --fail --retry 5 --retry-delay 5 --max-time 1800 \
  -o "$TMP_DIR/codex-linux.tgz" \
  "$TARBALL_URL"

tar -xzf "$TMP_DIR/codex-linux.tgz" -C "$TMP_DIR"
rm -rf "$NATIVE_DIR"
mv "$TMP_DIR/package" "$NATIVE_DIR"

chmod +x "$NATIVE_DIR/vendor/x86_64-unknown-linux-musl/bin/codex"
chmod +x "$NATIVE_DIR/vendor/x86_64-unknown-linux-musl/codex-resources/bwrap"
ln -sf ../lib/node_modules/@openai/codex/bin/codex.js /usr/local/bin/codex

echo "native package:"
stat -c '%n %s bytes' "$NATIVE_DIR/vendor/x86_64-unknown-linux-musl/bin/codex"
echo "symlink:"
ls -l /usr/local/bin/codex
echo "wrapper check:"
node "$CODEx_WRAPPER_DIR/bin/codex.js" --version
echo "path check:"
codex --version
