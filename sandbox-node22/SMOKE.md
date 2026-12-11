# Smoke test (Node v22.23.5, linux-x64)

Installed with `npm install --ignore-scripts` (no install scripts; browsers are in ../pw-browsers).

- pptxgenjs: OK - 44730 byte .pptx
- docx: OK - 9444 byte .docx
- sharp: OK - 96 byte PNG
- pdf-lib: OK - 583 byte PDF
- marked: OK - <h1>hi</h1>
- typescript: OK - tsc 7.0.2
- esbuild: OK - let a = 1;

Problems: 0

| package | version | load |
|---|---|---|
| @fortawesome/fontawesome-free | 7.3.1 | OK |
| @headlessui/react | 2.2.10 | OK |
| @headlessui/tailwindcss | 0.2.2 | OK |
| @mermaid-js/layout-elk | 1.0.2 | OK |
| @mermaid-js/mermaid-cli | 12.2.0 | installed (command-line tool, not imported) |
| @mermaid-js/mermaid-zenuml | 1.0.1 | OK |
| class-variance-authority | 0.7.1 | OK |
| clsx | 2.1.1 | OK |
| d3 | 7.9.2 | OK |
| d3-sankey | 0.12.3 | OK |
| docx | 9.16.2 | OK |
| esbuild | 0.28.2 | OK |
| graphviz | 0.0.9 | OK |
| gray-matter | 4.0.3 | OK |
| highlight.js | 11.12.0 | OK |
| html-to-image | 1.11.13 | OK |
| image-size | 2.3.0 | OK |
| js-yaml | 5.6.0 | OK |
| jszip | 3.10.2 | OK |
| katex | 0.19.1 | OK |
| markdown-it | 15.0.3 | OK |
| markdown-pdf | 11.0.0 | OK |
| markdown-toc | 1.2.0 | OK |
| markdownlint | 0.42.2 | OK |
| markdownlint-cli | 0.50.1 | installed (command-line tool, not imported) |
| markdownlint-cli2 | 0.24.2 | installed (command-line tool, not imported) |
| marked | 18.4.1 | OK |
| mermaid | 12.4.1 | OK |
| pdf-lib | 1.17.1 | OK |
| pdfjs-dist | 6.5.438 | OK |
| playwright | 1.66.0 | OK |
| pptxgenjs | 4.0.1 | OK |
| puppeteer | 26.1.0 | OK |
| react | 19.3.1 | OK |
| react-dom | 19.3.1 | OK |
| react-icons | 5.7.0 | OK |
| remark | 15.0.1 | OK |
| remark-cli | 12.0.1 | installed (command-line tool, not imported) |
| remark-preset-lint-recommended | 7.0.1 | OK |
| remarkable | 2.0.1 | OK |
| sharp | 0.35.6 | OK |
| tailwind-merge | 3.7.3 | OK |
| tailwindcss | 4.3.5 | OK |
| temp | 0.9.4 | OK |
| ts-node | 10.9.2 | OK |
| tsx | 4.23.15 | OK |
| typescript | 7.0.2 | OK |
| uuid | 14.0.3 | OK |
| xml-js | 1.6.11 | OK |
| yaml | 2.9.1 | OK |
| zod | 4.6.7 | OK |

- node-runtime: v22.24.0
