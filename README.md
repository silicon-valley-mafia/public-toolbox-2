# public-toolbox-2 — npm / Node

Offline npm / Node.js libraries for agents and sandboxes without a live registry.
Moved from the private shard `artifacts-5` on 2026-12-11.

| folder | what |
|---|---|
| `npm/` | installed npm set: `package.json`, `package-lock.json`, `installed-packages.txt`, full `node_modules/` |
| `js/PptxGenJS/` | PptxGenJS source tree (PPTX generation) |
| `js/pptx-automizer/` | pptx-automizer (template-based PPTX editing) |
| `js/pptx-audit-and-fix/` | PPTX audit / fix tool |
| `js/pptx-glimpse/` | pptx-glimpse vendoring notes (PPTX → SVG/PNG) |
| `SHA256-MANIFEST.csv` | SHA-256 of the toolbox files (original artifacts-5 paths) |
| `store/parts/` | larger files split into ≤950,000-byte parts for 1 MB fetch limits; `store/MANIFEST.csv`; join parts in order |

Use: copy `npm/` and run with `NODE_PATH=npm/node_modules`, no `npm install` needed. `npm/node_modules/agent-base/test/ssl-cert-snakeoil.key` is the upstream package's public test key, not a secret.
Sibling repos: `public-toolbox-1` (Python), `public-toolbox-3` (other tools, fonts, apps).
Upstream licences apply to each package.
