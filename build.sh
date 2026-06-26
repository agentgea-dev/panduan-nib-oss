#!/usr/bin/env bash
# Render the guide HTML to PDF using a local Chromium (Brave/Chrome) headless.
# ponytail: hardcodes Brave path; add Chrome/chromium fallbacks when running elsewhere.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
SRC="$DIR/src/guide.html"
OUT="$DIR/Panduan-NIB-OSS-UMKM.pdf"

BROWSER=""
for c in \
  "/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" \
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  "$(command -v chromium || true)" \
  "$(command -v chromium-browser || true)"; do
  if [ -n "$c" ] && [ -x "$c" ]; then BROWSER="$c"; break; fi
done
[ -z "$BROWSER" ] && { echo "No Chromium-based browser found"; exit 1; }

"$BROWSER" --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$OUT" "file://$SRC" 2>/dev/null

echo "Wrote: $OUT"
