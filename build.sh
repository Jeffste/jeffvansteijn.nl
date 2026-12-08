#!/usr/bin/env bash
set -euo pipefail

# 1. Build the site (clean stale output so draft/removed pages don't linger).
hugo --gc --minify --cleanDestinationDir

# 2. Encrypt every work item marked `protected = true` that was actually built.
#    A draft isn't built, so it's skipped instead of failing the build.
#    StatiCrypt reads the password from the STATICRYPT_PASSWORD env var (Vercel).
for SRC in $(grep -lE '^protected *= *true' content/work/*.md); do
  SLUG="$(basename "$SRC" .md)"
  PAGE="public/work/$SLUG/index.html"
  if [ -f "$PAGE" ]; then
    echo "Encrypting $PAGE with StatiCrypt"
    npx --yes staticrypt "$PAGE" -d "public/work/$SLUG" --template staticrypt/template.html
  else
    echo "Skip StatiCrypt: $PAGE not built (draft or removed)"
  fi
done
