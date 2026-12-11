// Make a tiny one-slide .pptx for the pptx-glimpse smoke test: node make_sample.cjs out.pptx
const PptxGenJS = require("pptxgenjs");
const pptx = new PptxGenJS();
pptx.layout = "LAYOUT_16x9";
const s = pptx.addSlide();
s.background = { color: "F4F6FA" };
s.addText("pptx-glimpse smoke test", { x: 0.5, y: 0.4, w: 9, h: 0.8, fontSize: 32, bold: true, color: "1F3864", fontFace: "Arial" });
s.addShape(pptx.ShapeType.rect, { x: 0.5, y: 1.6, w: 4, h: 2.2, fill: { color: "4472C4" } });
s.addShape(pptx.ShapeType.ellipse, { x: 5.2, y: 1.6, w: 2.2, h: 2.2, fill: { color: "ED7D31" } });
s.addText("assign y = s ? b : a;", { x: 0.7, y: 2.4, w: 3.6, h: 0.6, fontSize: 18, color: "FFFFFF", fontFace: "Courier New" });
pptx.writeFile({ fileName: process.argv[2] }).then((f) => console.log("sample:", f));
