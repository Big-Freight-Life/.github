#!/usr/bin/env bash
# Rebuilds the profile banners (dark = night scene, light = day scene).
# Usage: ./render.sh [version]   e.g. ./render.sh v3
# Needs the bfl-design repo locally (BFL_DESIGN, default ~/development/bfl-design) and Google Chrome.
set -euo pipefail
cd "$(dirname "$0")"
V="${1:-v2}"
BFL="${BFL_DESIGN:-$HOME/development/bfl-design}"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$BFL/node_modules/.bin/esbuild" entry.ts --bundle --format=iife --outfile=dallas.js \
  --alias:bfl-scene="$BFL/src/lib/pixelScene" --log-level=warning
for pair in night:dark day:light; do
  state="${pair%%:*}"; mode="${pair##*:}"
  "$CHROME" --headless=new --hide-scrollbars --force-device-scale-factor=2 --window-size=1280,740 \
    --virtual-time-budget=4000 --screenshot="../profile/assets/banner-$mode-$V.png" \
    "file://$PWD/banner.html?state=$state" 2>/dev/null
done
echo "Wrote profile/assets/banner-{dark,light}-$V.png"
echo "If the version changed, update the two filenames in profile/README.md (GitHub caches images by name)."
