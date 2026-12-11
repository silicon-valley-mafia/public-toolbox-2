# pptx-glimpse 5.3.1 (PPTX -> SVG / PNG in Node.js, no LibreOffice)

Upstream: https://github.com/hirokisakabe/pptx-glimpse (npm `pptx-glimpse`), licence **MIT**.
Built 2026-12-11 by `.github/workflows/fetch-pptx-glimpse.yml` (GitHub Actions ubuntu, Node v24.22.3):
`npm install --omit=dev --os=linux --cpu=x64 --libc=glibc`. Needs Node.js **22 or later**.

| file | bytes | sha256 |
|---|---|---|
| `pptx-glimpse-5.3.1-node_modules-linux-x64.tar.xz` | 1602232 | `f833cb293cc2740ba6fe74f1c28e69778d7c17ca6793c33d72a7d7baf4168940` |
| `smoke-slide1.png` | 18195 | `9a541b5fce0125a5ff167dd0b2d8559ed761a7893fe8a606d95dabd100217505` |

Unpacked node_modules: 15018352 bytes, 16 packages (list below; `package-lock.json` = exact tree).

## Native addons

**No `*.node` files**: pure JavaScript + WebAssembly (see the .wasm list in NATIVE-ADDONS.txt). No glibc requirement beyond Node itself.

## Use (offline sandbox: Linux x64, Node >= 22, no npm)

```sh
mkdir -p ~/opt && tar -xJf pptx-glimpse-5.3.1-node_modules-linux-x64.tar.xz -C ~/opt
export NODE_PATH=~/opt/pptx-glimpse-5.3.1/node_modules
```

CommonJS (uses NODE_PATH):
```js
const fs = require("fs");
const { convertPptxToPng } = require("pptx-glimpse");
convertPptxToPng(fs.readFileSync("deck.pptx"), { width: 1280, fontDirs: ["/path/to/fonts"] })
  .then(({ slides, diagnostics }) => slides.forEach(s => fs.writeFileSync(`slide${s.slideNumber}.png`, s.png)));
```

ES modules ignore NODE_PATH: put the `.mjs` file inside `~/opt/pptx-glimpse-5.3.1/` (or symlink that `node_modules` next to
it), then `import { convertPptxToPng, convertPptxToSvg } from "pptx-glimpse";`.
Fonts: pass `fontDirs` (e.g. public-toolbox-3 `fonts/carlito/static`, `fonts/liberationsans/static`); add
`skipSystemFonts: true` to use only those.

## Smoke test (workflow, fresh extract, no npm)

```
ESM import OK: 1 slide(s), slide 1 = 960x540 PNG, 18195 bytes, 1043 ms, 3 diagnostic(s), node v24.22.3
NODE_PATH+require OK: 1 slide(s)
```

## Packages in the archive

- @nodable/entities@3.1.0  MIT
- @pptx-glimpse/document@0.16.0  MIT
- @pptx-glimpse/editor@0.6.0  MIT
- @resvg/resvg-wasm@2.6.2  MPL-2.0
- anynum@1.0.1  MIT
- fast-xml-builder@1.3.2  MIT
- fast-xml-parser@5.12.1  MIT
- fflate@0.8.4  MIT
- is-unsafe@2.0.3  MIT
- opentype.js@1.3.4  MIT
- path-expression-matcher@1.6.2  MIT
- pptx-glimpse@5.3.1  MIT
- string.prototype.codepointat@0.2.1  MIT
- strnum@2.5.1  MIT
- tiny-inflate@1.0.3  MIT
- xml-naming@0.3.1  MIT
