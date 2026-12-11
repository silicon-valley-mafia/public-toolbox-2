#!/usr/bin/env bash
# Download the Playwright browser zips the sandbox keeps in /opt/pw-browsers
# (Chromium, Chromium headless shell, ffmpeg) for the playwright version in npm/.
set -euo pipefail
mkdir -p pw-browsers
(cd npm && npx --no-install playwright install --dry-run chromium chromium-headless-shell ffmpeg) | tee pw-browsers/dry-run.txt
grep -E 'Download url:' pw-browsers/dry-run.txt | grep -oE 'https://[^ ]+' | sort -u | while read -r u; do
  f="pw-browsers/$(echo "$u" | sed -E 's#https://[^/]+/##; s#/#_#g')"
  curl -fsSL --retry 3 -o "$f" "$u"
  ls -l "$f"
done
