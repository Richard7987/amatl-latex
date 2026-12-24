# Amatl for LaTeX

[![Open in Overleaf](https://img.shields.io/badge/Open_in-Overleaf-47A141?logo=overleaf&logoColor=white)](https://www.overleaf.com/latex/templates/amatl/cjnzjnppctzt)

An academic poster class for LaTeX: a full-width title band, numbered section bars, callout boxes, badges, and tables and captions styled from one color palette. Text and spacing scale with the page, so the same source prints on A0 or A1.

![Amatl poster](thumbnail.png)

*Amatl* is the Nahuatl word for the bark paper of Mesoamerican codices. A [Typst version](https://typst.app/universe/package/amatl) is also available.

## Usage

Copy `amatl.cls` next to your `.tex` file, or [open the template on Overleaf](https://www.overleaf.com/latex/templates/amatl/cjnzjnppctzt), then:

```latex
\documentclass[a0, columns=3]{amatl}

\title{Title of Your Research Poster}
\subtitle{One line with the main finding}
\author{First Author, Second Author}
\affiliation{Department, University}
\footer{References or acknowledgements}

\begin{document}

\section{Abstract}
Lead with the result.
\begin{callout}\textbf{Goal:} the objective in one sentence.\end{callout}

\section{Results \badge{new}}
...
\columnbreak
...
\end{document}
```

It compiles with pdfLaTeX, XeLaTeX and LuaLaTeX. The text font is [Inter](https://rsms.me/inter/) (the `inter` package with pdfLaTeX, or the installed font with XeLaTeX and LuaLaTeX); math uses Computer Modern.

## Options and commands

| | Description |
|---|---|
| `a0`, `a1` | Page size (default `a0`) |
| `landscape` | Landscape page |
| `columns=2` … `columns=5` | Number of columns (default 3); `\columnbreak` moves to the next one |
| `\title`, `\subtitle`, `\author`, `\affiliation` | Title band text |
| `\logo{...}` | Content on the left of the title band, e.g. `\includegraphics[height=7cm]{logo.png}` |
| `\headerright{...}` | Content on the right of the title band, e.g. QR codes |
| `\footer{...}` | Content at the bottom of the page, e.g. references |
| `\section{...}`, `\section*{...}` | Section with a colored title bar, numbered or not |
| `callout` environment | Highlights a short statement |
| `\badge[color]{text}` | Small label, in the accent color by default |
| `postertable` environment | Full-width table with a colored header and striped rows; header cells use `\hd{...}` |
| `\code{...}` | Inline code |
| `\placeholder{height}{label}` | Dashed box for a figure you have not made yet |

Figures and tables stay where you put them. Change the colors by redefining `primary`, `secondary`, `light`, `accent`, `muted`, `rule`, `onprimary` and `onprimarymuted` with `\definecolor` after `\documentclass`.

## Amatl Pro

Need charts, diagrams or a different look? **[Amatl Pro for LaTeX](https://nezzontli.xyz/shop/amatl-pro-latex/)** builds on this class with the same commands:

![Three Amatl Pro example posters (physics, biology and computing) and its seven color palettes](docs/pro-preview.png)

| | Amatl (this class) | Amatl Pro |
|---|---|---|
| Price | Free, MIT-0 | USD 14, one-time |
| Color palettes | Navy, with manual overrides | 7 ready-made: navy, burgundy, forest, graphite, terracotta, violet, high contrast |
| Header layouts | Title band | Title band, centered with two logos, minimal |
| Page sizes | A0, A1 | A0, A1, A2, 36×48 in, 24×36 in |
| Charts | Bring your own | PGFPlots charts styled from the palette |
| Flow diagrams | Bring your own | One-command pipeline diagrams |
| QR codes | Bring your own | `\qr{url}{label}` in the header |
| Empty space at the bottom of a column | Adjust by hand | `fillfigure` grows a figure to fill the column |
| Bibliography | Manual footer | BibLaTeX references in columns |
| Highlighted numbers | | `\stat{value}{label}` |
| Code | One file | Split into modules: palettes, header, elements, charts, columns |
| Examples | This template | 3 complete posters (source and PDF) |

## Showcase

Made a poster with Amatl? [Share it](https://github.com/Richard7987/amatl-latex/issues/new?template=showcase.yml), and it may be featured alongside the examples.

## License

MIT No Attribution (MIT-0).
