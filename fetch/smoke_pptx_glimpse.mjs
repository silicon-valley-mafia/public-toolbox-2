// node render.mjs in.pptx out.png  (placed inside the extracted pptx-glimpse-<ver>/ folder)
import { readFileSync, writeFileSync } from "node:fs";
import { convertPptxToPng } from "pptx-glimpse";

const [input, output] = process.argv.slice(2);
const t = Date.now();
const { slides, diagnostics } = await convertPptxToPng(readFileSync(input), { width: 960 });
if (!slides.length || !slides[0].png?.length) throw new Error("no PNG produced");
writeFileSync(output, slides[0].png);
console.log(`ESM import OK: ${slides.length} slide(s), slide 1 = ${slides[0].width}x${slides[0].height} PNG, ` +
  `${slides[0].png.length} bytes, ${Date.now() - t} ms, ${diagnostics?.length ?? 0} diagnostic(s), node ${process.version}`);
