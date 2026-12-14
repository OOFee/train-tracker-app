#!/bin/bash
# Usage: ./make-icons.sh icons/options/<name>.svg  -> renders the app icons from one SVG.
set -euo pipefail
cd "$(dirname "$0")"
SRC="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
TMP="$(mktemp -d)"
cp "$SRC" icons/icon.svg
for s in 512 192 180; do
  printf '<html><body style="margin:0"><img src="file://%s" width="%s" height="%s" style="display:block"></body></html>' "$SRC" "$s" "$s" > "$TMP/i.html"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --window-size=$s,$s --screenshot="$TMP/$s.png" "file://$TMP/i.html" 2>/dev/null
done
mv "$TMP/512.png" icons/icon-512.png; mv "$TMP/192.png" icons/icon-192.png; mv "$TMP/180.png" icons/apple-touch-icon.png
rm -rf "$TMP"; echo "icons from $(basename "$1")"
