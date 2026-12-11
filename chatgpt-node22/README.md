# chatgpt-node22 - the ChatGPT sandbox Node set

Source: ChatGPT sandbox inventory 2026-12-11 - Node v22.16.0, npm 10.9.2, 22 global npm packages (npm and corepack
come with Node, the other 20 are in `npm/package.json` with the exact versions).

- `npm/node_modules/` - installed by `fetch-chatgpt-node.yml` (install scripts ON so `skia-canvas` gets its
  prebuilt binary; `sharp` uses its `@img/*` linux-x64 packages).
- `node-runtime/` - upstream `node-v22.16.0-linux-x64.tar.xz` + `SHA256SUMS`.
- `SMOKE.md` - every package `require()`d / imported with Node 22.
- `SKIPPED.md` - files of 100 MB or more are NOT stored (owner rule 2026-12-12: only files under 100 MB).

Use: `export NODE_PATH=$PWD/chatgpt-node22/npm/node_modules` (or copy `node_modules` next to your script).
