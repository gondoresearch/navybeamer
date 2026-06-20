# navybeamer LaTeX beamer template

This is a beamer document class for academic lecture slides, with three colour palettes selectable at compile time. This is intended as a direct and sober presentation style.

Initially, the templates I built were for a class on differential amplifiers so I just left them as-is.

## Usage

```latex
\documentclass[<palette>]{navybeamer}
```

The palette option is required. Available values: `dark`, `light`, `pastel`.

### Minimal preamble

```latex
\documentclass[dark]{navybeamer}

\coursecode{SEL309}

\title[Short title]{Full title}
\subtitle{...}
\author[A. Author]{Author Name}
\institute[Short]{Full institution}
\date{...}
\titlegraphic{...}   % optional

\begin{document}
...
\end{document}
```

## Palettes

### `light`

White background, deep navy accents, dark text. Default for printing.

| Token          | Hex       | Role                        |
|----------------|-----------|-----------------------------|
| `uspnavy`      | `#1A3A6C` | accent, structure, titles   |
| `uspnavysoft`  | `#E6EBF3` | block background tint       |
| `uspmuted`     | `#5A6477` | secondary text, rules       |
| `usprule`      | `#D8DDE6` | separator lines             |
| `uspwarn`      | `#7A1F2B` | alerted text                |
| `bandbg`       | `#1A3A6C` | section-divider band        |

### `dark`

Near-black background, lifted navy accent, light text.

| Token          | Hex       | Role                        |
|----------------|-----------|-----------------------------|
| `uspbg`        | `#0D1320` | page background             |
| `uspfg`        | `#E7EAF1` | primary text                |
| `uspnavy`      | `#8AA9DA` | accent, structure, titles   |
| `uspnavydeep`  | `#1A3A6C` | section-divider band        |
| `uspnavysoft`  | `#1A2238` | block background tint       |
| `uspmuted`     | `#98A2B8` | secondary text, rules       |
| `usprule`      | `#2A3344` | separator lines             |
| `uspwarn`      | `#D57280` | alerted text                |

### `pastel`

Warm darker-cream background, dark brown text, dusty green accents.

| Token          | Hex       | Role                        |
|----------------|-----------|-----------------------------|
| `uspbg`        | `#EDE6D8` | page background             |
| `uspfg`        | `#2C1A0E` | primary text                |
| `uspnavy`      | `#3A6B52` | accent, structure, titles   |
| `uspnavydeep`  | `#254D3A` | section-divider band        |
| `uspnavysoft`  | `#CBE0D5` | block background tint       |
| `uspmuted`     | `#8A7260` | secondary text, rules       |
| `usprule`      | `#DDD0C4` | separator lines             |
| `uspwarn`      | `#B83232` | alerted text                |

## Preamble commands

### `\coursecode{<code>}`

Sets the course label shown in the headline (left of the section name).

```latex
\coursecode{SEL309}
```

If omitted, the headline shows `???`.

## Provided environments and commands

### `tightblock`

A `block` variant with `\small` text, for compact info boxes.

```latex
\begin{tightblock}{Title}
  Content here.
\end{tightblock}
```

### `\sectiondivider{<num>}{<title>}{<kicker>}{<topics>}`

Inserts a full-bleed section-divider slide. The left 40% is painted with `bandbg`; the right side lists topics on the page background.

| Argument    | Description                                  |
|-------------|----------------------------------------------|
| `<num>`     | Large display number, e.g. `01`              |
| `<title>`   | Section title; use `\\` for line breaks      |
| `<kicker>`  | Small-caps label above the topic list        |
| `<topics>`  | One or more `\ditem{...}` calls              |

```latex
\sectiondivider{02}{The BJT\\ differential pair}{Topics}{%
  \ditem{Topology and biasing}
  \ditem{Large-signal transfer characteristic}}
```

### `\ditem{<text>}`

A bullet item for use inside `\sectiondivider`. Renders a filled square in `uspnavy` followed by the text.

## Compiling

Any of `pdflatex`, `lualatex`, or `xelatex`. All required packages ship with a standard TeX Live or MiKTeX installation — no extra font installs needed.

```bash
pdflatex darkmode.tex
pdflatex lightmode.tex
pdflatex pastelmode.tex
```

Output goes wherever `\documentclass` is invoked from, or redirect with `-output-directory=build`.

## File layout

```
navybeamer.cls   ← class file (palettes, packages, templates, shortcuts)
darkmode.tex     ← presentation using the dark palette
lightmode.tex    ← presentation using the light palette
pastelmode.tex   ← presentation using the pastel palette
```
