#!/usr/bin/env bash
# pptx-glimpse (latest) as ONE whole-file archive of its production node_modules tree, for offline
# Linux x64 sandboxes (Node >= 22, no npm, no internet). Native-addon audit + Node smoke render.
# Output: js/pptx-glimpse/{pptx-glimpse-<ver>-node_modules-linux-x64.tar.xz, smoke-slide1.png, README.md,
# NATIVE-ADDONS.txt, package-lock.json}
set -euo pipefail
ROOT=$(pwd); OUT=$ROOT/js/pptx-glimpse; W=$(mktemp -d)
mkdir -p "$OUT"
ver=$(npm view pptx-glimpse version)
lic=$(npm view pptx-glimpse license)
name=pptx-glimpse-$ver
B=$W/$name; mkdir -p "$B"; cd "$B"
printf '{ "name": "pptx-glimpse-bundle", "private": true, "type": "module", "dependencies": { "pptx-glimpse": "%s" } }\n' "$ver" > package.json
npm install --omit=dev --no-audit --no-fund --os=linux --cpu=x64 --libc=glibc

# ---- native-addon audit -------------------------------------------------------------------------
A=$OUT/NATIVE-ADDONS.txt
nodes=$(find node_modules -name '*.node' -type f | sort)
nnodes=$(printf '%s' "$nodes" | grep -c . || true)
maxg=none
{
  echo "# Native-addon audit of $name node_modules (Linux x64, $(node -v), $(date -u +%F))"
  echo "## *.node files (max GLIBC_ symbol version from objdump -T)"
  if [ -z "$nodes" ]; then echo "none"; else
    for f in $nodes; do
      g=$(objdump -T "$f" 2>/dev/null | grep -o 'GLIBC_[0-9.]*' | sort -uV | tail -1)
      echo "$f  $(stat -c %s "$f") bytes  $(file -b "$f" | cut -c1-60)  max ${g:-no GLIBC symbols}"
    done
  fi
  echo "## packages with binding.gyp"
  find node_modules -name binding.gyp -not -path '*/test/*' | sort | sed 's|/binding.gyp$||' | grep . || echo none
  echo "## packages declaring gypfile / os / cpu / libc / install scripts"
  find node_modules -name package.json -not -path '*/test/*' | sort | while read -r p; do
    node -e '
      const p = require(process.argv[1]); const k = [];
      if (p.gypfile) k.push("gypfile");
      for (const f of ["os", "cpu", "libc"]) if (p[f]) k.push(f + "=" + [].concat(p[f]).join(","));
      for (const s of ["preinstall", "install", "postinstall"]) if (p.scripts && p.scripts[s]) k.push(s + ": " + p.scripts[s]);
      if (k.length && p.name) console.log(p.name + "@" + p.version + "  " + k.join("; "));
    ' "$PWD/$p"
  done | sort -u | grep . || echo none
  echo "## packages with optionalDependencies (prebuild pattern)"
  find node_modules -name package.json -not -path '*/test/*' | sort | while read -r p; do
    node -e 'const p = require(process.argv[1]); if (p.name && p.optionalDependencies) console.log(p.name + "@" + p.version + "  -> " + Object.keys(p.optionalDependencies).join(", "));' "$PWD/$p"
  done | sort -u | grep . || echo none
  echo "## known native renderers (sharp, @resvg/resvg-js, canvas, skia-canvas, @napi-rs/canvas)"
  for n in sharp @resvg/resvg-js canvas skia-canvas @napi-rs/canvas; do [ -d "node_modules/$n" ] && echo "PRESENT $n" || echo "absent  $n"; done
  echo "## WebAssembly files"
  find node_modules -name '*.wasm' -type f -printf '%p  %s bytes\n' | sort | grep . || echo none
} > "$A"
if [ -n "$nodes" ]; then
  maxg=$(for f in $nodes; do objdump -T "$f" 2>/dev/null | grep -o 'GLIBC_[0-9.]*'; done | sort -uV | tail -1)
  echo "## overall max GLIBC: ${maxg:-none}" >> "$A"
fi
cat "$A"
# keep only linux-x64-gnu natives (npm was told os/cpu/libc; double check)
other=$(printf '%s\n' "$nodes" | grep -Ei 'darwin|win32|musl|arm64|aarch64|ia32' || true)
if [ -n "$other" ]; then echo "removing non linux-x64-gnu natives:"; echo "$other"; echo "$other" | xargs rm -f; fi

# ---- archive ------------------------------------------------------------------------------------
cp package-lock.json "$OUT/package-lock.json"
cd "$W"
ARC=$OUT/$name-node_modules-linux-x64.tar.xz
find "$OUT" -name 'pptx-glimpse-*-node_modules-linux-x64.tar.xz' ! -name "$(basename "$ARC")" -delete
tar --sort=name --mtime=@315532800 --owner=0 --group=0 --numeric-owner -cf - "$name/package.json" "$name/package-lock.json" "$name/node_modules" \
  | xz -9e -T0 > "$ARC"

# ---- smoke: fresh extract (no npm), sample .pptx made with pptxgenjs in a separate folder ---------
S=$W/smoke; mkdir -p "$S/gen" "$S/x"
(cd "$S/gen" && npm init -y >/dev/null && npm install --no-audit --no-fund pptxgenjs >/dev/null && NODE_PATH="$S/gen/node_modules" node "$ROOT/fetch/make_sample.cjs" "$S/sample.pptx")
tar -xJf "$ARC" -C "$S/x"
cp "$ROOT/fetch/smoke_pptx_glimpse.mjs" "$S/x/$name/render.mjs"
(cd "$S" && node "x/$name/render.mjs" sample.pptx "$OUT/smoke-slide1.png" | tee "$W/smoke.txt")
(cd "$S" && NODE_PATH="$S/x/$name/node_modules" node -e '
  const { convertPptxToPng } = require("pptx-glimpse");
  convertPptxToPng(require("fs").readFileSync("sample.pptx")).then(r => console.log("NODE_PATH+require OK:", r.slides.length, "slide(s)"));
' 2>&1 | tail -3 | tee -a "$W/smoke.txt") || true
head -c 8 "$OUT/smoke-slide1.png" | od -An -tx1 | grep -q '89 50 4e 47' || { echo "smoke PNG is not a PNG"; exit 1; }

# ---- README -------------------------------------------------------------------------------------
bytes=$(stat -c %s "$ARC"); sha=$(sha256sum "$ARC" | cut -d' ' -f1)
pngb=$(stat -c %s "$OUT/smoke-slide1.png"); pngsha=$(sha256sum "$OUT/smoke-slide1.png" | cut -d' ' -f1)
unpacked=$(du -sb "$B/node_modules" | cut -f1)
npk=$(cd "$B" && node -e 'const l=require("./package-lock.json").packages;for(const[k,v]of Object.entries(l))if(k)console.log(k.replace(/^.*node_modules\//,"")+"@"+v.version+"  "+(v.license||""))' | sort -u)
if [ "$nnodes" -eq 0 ]; then
  native="**No \`*.node\` files**: pure JavaScript + WebAssembly (see the .wasm list in NATIVE-ADDONS.txt). No glibc requirement beyond Node itself."
else
  native="$nnodes \`*.node\` file(s), linux-x64-gnu only; highest glibc symbol needed: **${maxg}**. Per-file list in NATIVE-ADDONS.txt."
fi
smoke=$(cat "$W/smoke.txt")
cat > "$OUT/README.md" <<EOF
# pptx-glimpse $ver (PPTX -> SVG / PNG in Node.js, no LibreOffice)

Upstream: https://github.com/hirokisakabe/pptx-glimpse (npm \`pptx-glimpse\`), licence **$lic**.
Built $(date -u +%F) by \`.github/workflows/fetch-pptx-glimpse.yml\` (GitHub Actions ubuntu, Node $(node -v)):
\`npm install --omit=dev --os=linux --cpu=x64 --libc=glibc\`. Needs Node.js **22 or later**.

| file | bytes | sha256 |
|---|---|---|
| \`$name-node_modules-linux-x64.tar.xz\` | $bytes | \`$sha\` |
| \`smoke-slide1.png\` | $pngb | \`$pngsha\` |

Unpacked node_modules: $unpacked bytes, $(echo "$npk" | grep -c .) packages (list below; \`package-lock.json\` = exact tree).

## Native addons

$native

## Use (offline sandbox: Linux x64, Node >= 22, no npm)

\`\`\`sh
mkdir -p ~/opt && tar -xJf $name-node_modules-linux-x64.tar.xz -C ~/opt
export NODE_PATH=~/opt/$name/node_modules
\`\`\`

CommonJS (uses NODE_PATH):
\`\`\`js
const fs = require("fs");
const { convertPptxToPng } = require("pptx-glimpse");
convertPptxToPng(fs.readFileSync("deck.pptx"), { width: 1280, fontDirs: ["/path/to/fonts"] })
  .then(({ slides, diagnostics }) => slides.forEach(s => fs.writeFileSync(\`slide\${s.slideNumber}.png\`, s.png)));
\`\`\`

ES modules ignore NODE_PATH: put the \`.mjs\` file inside \`~/opt/$name/\` (or symlink that \`node_modules\` next to
it), then \`import { convertPptxToPng, convertPptxToSvg } from "pptx-glimpse";\`.
Fonts: pass \`fontDirs\` (e.g. public-toolbox-3 \`fonts/carlito/static\`, \`fonts/liberationsans/static\`); add
\`skipSystemFonts: true\` to use only those.

## Smoke test (workflow, fresh extract, no npm)

\`\`\`
$smoke
\`\`\`

## Packages in the archive

$(echo "$npk" | sed 's/^/- /')
EOF
echo "archive $ARC $bytes $sha"
