# pptx-glimpse runtime bundle

Upstream: https://github.com/hirokisakabe/pptx-glimpse
Inspected revision: `4ca18efae4e6e2ecfd2ab910043bef5bc813696c`
Inspected version: `5.3.1`.

Inspected runtime manifests:
- `pptx-glimpse` → `@pptx-glimpse/document`, `@pptx-glimpse/editor`,
  `@resvg/resvg-wasm`, `fast-xml-parser`, `opentype.js`.
- document → `fast-xml-parser`, `fflate`.
- editor → `@pptx-glimpse/document`.
- renderer → `@resvg/resvg-wasm`, `@xmldom/xmldom`, `opentype.js`, `rtf.js`.

No native `.node` addon is declared in inspected runtime manifests. This is preliminary, not a
completed binary audit. Resolve a production-only dependency tree, scan packages for `*.node`,
validate WASM assets and run a Node 24 smoke test. The upstream monorepo root includes `sharp`
as a dev dependency; do not vendor the root workspace or all dev dependencies.

Do not upload until the resolved lockfile, package-tree scan, licence audit and sample render pass.
Place the final archive at `render/pptx-glimpse/pptx-glimpse-runtime.tar.xz` and update
`render/MANIFEST.sha256`.
