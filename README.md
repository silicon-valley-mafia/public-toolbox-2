# public-toolbox-2 — npm / Node

Offline npm / Node.js libraries for agents and sandboxes without a live registry.
Moved from the private shard `artifacts-5` on 2026-12-11.

| folder | what |
|---|---|
| `npm/` | installed npm set: `package.json`, `package-lock.json`, `installed-packages.txt`, full `node_modules/` |
| `js/PptxGenJS/` | PptxGenJS source tree (PPTX generation) |
| `js/pptx-automizer/` | pptx-automizer (template-based PPTX editing) |
| `js/pptx-audit-and-fix/` | PPTX audit / fix tool |
| `js/pptx-glimpse/` | **pptx-glimpse 5.3.1** (PPTX → SVG/PNG in Node >= 22, MIT): `pptx-glimpse-5.3.1-node_modules-linux-x64.tar.xz` (1,602,232 B, whole file; pure JS + WASM, no `.node` addons), `README.md` (usage), `NATIVE-ADDONS.txt`, `package-lock.json`, `smoke-slide1.png`. Rebuilt by `fetch-pptx-glimpse.yml` |
| `SHA256-MANIFEST.csv` | SHA-256 of the toolbox files (original artifacts-5 paths) |
| `store/parts/` | older large files split into ≤950,000-byte parts (legacy 1 MB fetch limit); `store/MANIFEST.csv`; join parts in order. New files are whole: read them with the MCP `read_file_padded` (16 MiB per call, files up to 100 MB) |

Use: copy `npm/` and run with `NODE_PATH=npm/node_modules`, no `npm install` needed. `npm/node_modules/agent-base/test/ssl-cert-snakeoil.key` is the upstream package's public test key, not a secret.
Sibling repos: `public-toolbox-1` (Python), `public-toolbox-3` (other tools, fonts, icons, schemas), `public-toolbox-4` (Linux x86_64 Debian/Ubuntu package sets).
Upstream licences apply to each package.
