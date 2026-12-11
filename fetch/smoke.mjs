// Load every top-level package of npm/package.json and use a few for real.
// Run from npm/ (copied there by the workflow). Prints a markdown report.
import fs from "fs";
import { createRequire } from "module";
const require = createRequire(process.cwd() + "/");
const pkg = JSON.parse(fs.readFileSync("package.json"));
const rows = [];
let bad = 0;
for (const name of Object.keys(pkg.dependencies)) {
  let ok = "OK", ver = "";
  try { ver = JSON.parse(fs.readFileSync(`node_modules/${name}/package.json`)).version; } catch { ok = "MISSING"; bad++; }
  const meta = ok === "OK" ? JSON.parse(fs.readFileSync(`node_modules/${name}/package.json`)) : {};
  const cli = /(^|[-/])cli2?$/.test(name) || ["tsx", "ts-node", "markdown-pdf", "markdown-toc", "tailwindcss", "esbuild"].includes(name) && false
    || (meta.bin && !meta.main && !meta.exports);
  if (ok === "OK" && (/(^|[-/])cli2?$/.test(name))) { ok = "installed (command-line tool, not imported)"; }
  else if (ok === "OK" && cli) { ok = "installed (command-line tool, not imported)"; }
  if (ok === "OK") {
    try { await import(name); } catch (e1) {
      try { require(name); } catch (e2) {
        const msg = String(e1) + String(e2);
        if (/ERR_PACKAGE_PATH_NOT_EXPORTED|Cannot find (module|package)|ERR_UNSUPPORTED_DIR_IMPORT|No "exports" main/.test(msg)) ok = "installed (CLI only / no main entry)";
        else { ok = "FAIL: " + String(e1.message || e1).slice(0, 90).replace(/\|/g, "/"); bad++; }
      }
    }
  }
  rows.push(`| ${name} | ${ver} | ${ok} |`);
}
const real = [];
const use = async (label, fn) => { try { real.push(`${label}: OK - ${await fn()}`); } catch (e) { bad++; real.push(`${label}: FAIL - ${e.message}`); } };
await use("pptxgenjs", async () => { const P = (await import("pptxgenjs")).default; const p = new P(); p.addSlide().addText("hi", { x: 1, y: 1 }); await p.writeFile({ fileName: "/tmp/t.pptx" }); return `${fs.statSync("/tmp/t.pptx").size} byte .pptx`; });
await use("docx", async () => { const d = await import("docx"); const b = await d.Packer.toBuffer(new d.Document({ sections: [{ children: [new d.Paragraph("hi")] }] })); return `${b.length} byte .docx`; });
await use("sharp", async () => { const s = (await import("sharp")).default; const b = await s({ create: { width: 8, height: 8, channels: 3, background: "#f00" } }).png().toBuffer(); return `${b.length} byte PNG`; });
await use("pdf-lib", async () => { const { PDFDocument } = await import("pdf-lib"); const d = await PDFDocument.create(); d.addPage(); return `${(await d.save()).length} byte PDF`; });
await use("marked", async () => { const { marked } = await import("marked"); return marked.parse("# hi").trim(); });
await use("typescript", async () => "tsc " + (await import("typescript")).default.version);
await use("esbuild", async () => (await import("esbuild")).transformSync("let a: number = 1", { loader: "ts" }).code.trim());
console.log(`# Smoke test (Node ${process.version}, ${process.platform}-${process.arch})\n\nInstalled with \`npm install --ignore-scripts\` (no install scripts; browsers are in ../pw-browsers).\n\n${real.map((x) => "- " + x).join("\n")}\n\nProblems: ${bad}\n\n| package | version | load |\n|---|---|---|\n${rows.join("\n")}\n`);
