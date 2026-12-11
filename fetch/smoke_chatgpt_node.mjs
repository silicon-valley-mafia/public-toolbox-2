// Smoke test for chatgpt-node22: load every dependency of package.json and print a Markdown table.
import { createRequire } from 'node:module';
import fs from 'node:fs';
const require = createRequire(process.cwd() + '/');
const pkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
const rows = [];
for (const [name, want] of Object.entries(pkg.dependencies)) {
  let res, ver = '?';
  try { ver = JSON.parse(fs.readFileSync(`node_modules/${name}/package.json`, 'utf8')).version; } catch {}
  if (name.startsWith('@types/')) { res = fs.existsSync(`node_modules/${name}/index.d.ts`) ? 'PASS (types)' : 'FAIL'; }
  else {
    try { require(name); res = 'PASS'; }
    catch (e) {
      try { await import(name); res = 'PASS (esm)'; }
      catch (e2) { res = 'FAIL: ' + String(e2.message || e2).split('\n')[0].slice(0, 120); }
    }
  }
  rows.push(`| ${name} | ${want} | ${ver} | ${res} |`);
}
console.log(`# chatgpt-node22 smoke (Node ${process.version})\n\n| Package | Wanted | Installed | Load |\n|---|---|---|---|\n${rows.join('\n')}`);
