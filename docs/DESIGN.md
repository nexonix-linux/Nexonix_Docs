---
name: Nexonix Site
description: One page that reads as the identity manual of one desktop, drawn from a single token set.
colors:
  bg: "#0e0f10"
  view: "#0a0b0c"
  row: "#161718"
  hover: "#1e2022"
  surface: "#292b2e"
  border: "#34373a"
  muted: "#8e9397"
  text: "#ebedee"
  accent: "#5ed99e"
  accent-bg: "#3fbf86"
  on-accent: "#06100b"
typography:
  display:
    fontFamily: "Archivo, Adwaita Sans, Cantarell, system-ui, sans-serif"
    fontSize: "clamp(3.5rem, 9.2vw, 6rem)"
    fontWeight: 800
    lineHeight: 0.95
    letterSpacing: "-0.035em"
    fontVariation: "font-stretch 125%"
  lead:
    fontFamily: "Archivo, Adwaita Sans, Cantarell, system-ui, sans-serif"
    fontSize: "clamp(1.25rem, 2.1vw, 1.625rem)"
    fontWeight: 400
    lineHeight: 1.35
    fontVariation: "font-stretch 94%"
  headline:
    fontFamily: "Archivo, Adwaita Sans, Cantarell, system-ui, sans-serif"
    fontSize: "1.5rem"
    fontWeight: 700
    lineHeight: 1.15
    letterSpacing: "-0.015em"
    fontVariation: "font-stretch 112%"
  title:
    fontFamily: "Archivo, Adwaita Sans, Cantarell, system-ui, sans-serif"
    fontSize: "1.1rem"
    fontWeight: 700
    lineHeight: 1.25
    fontVariation: "font-stretch 106%"
  body:
    fontFamily: "Archivo, Adwaita Sans, Cantarell, system-ui, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.6
  label:
    fontFamily: "Archivo, Adwaita Sans, Cantarell, system-ui, sans-serif"
    fontSize: "0.8rem"
    fontWeight: 600
    letterSpacing: "0.08em"
  mono:
    fontFamily: "ui-monospace, Cascadia Mono, DejaVu Sans Mono, monospace"
    fontSize: "0.85rem"
    fontWeight: 500
rounded:
  chip: "6px"
  base: "8px"
  tile: "22%"
spacing:
  gutter: "clamp(1.25rem, 4vw, 3rem)"
  column-gap: "1.5rem"
  plate-pad: "clamp(3rem, 7vw, 5rem)"
  row-pad: "1.25rem"
components:
  button-fill:
    backgroundColor: "{colors.accent-bg}"
    textColor: "{colors.on-accent}"
    rounded: "{rounded.base}"
    height: "2.75rem"
    padding: "0 1.25rem"
  button-fill-hover:
    backgroundColor: "{colors.accent}"
  button-outline:
    backgroundColor: "transparent"
    textColor: "{colors.text}"
    rounded: "{rounded.base}"
    height: "2.75rem"
    padding: "0 1.25rem"
  button-outline-hover:
    backgroundColor: "{colors.hover}"
  code-block:
    backgroundColor: "{colors.view}"
    textColor: "{colors.text}"
    rounded: "{rounded.base}"
    padding: "1.25rem 1.5rem"
  swatch-chip:
    rounded: "{rounded.chip}"
    height: "3.25rem"
  app-tile:
    backgroundColor: "{colors.view}"
    rounded: "{rounded.tile}"
    size: "4rem"
  empty-slot:
    rounded: "{rounded.base}"
    padding: "1.25rem 1.5rem"
---

# Design System: Nexonix Site

## Overview

**Creative North Star: "The Standards Manual"**

The page is the identity manual of one desktop: a few numbered-feeling plates in which a single token set is applied to the mark, the theme, the apps and the repositories. It borrows from 1970s graphics standards manuals: graphite ground, hairline rules, a rigid 12-column grid with a caption column, construction drawings and ruled spec tables. It stays recognisable with the copy removed.

Density is calm and editorial, not promotional. Every plate has the same anatomy: a rule above, a short title and caption in the left three columns, the content in the right nine. Numbers shown (contrast ratios, mark dimensions, hex values) are real and come from the token file and the mark's SVG.

The palette is pinned to Nexonix_Theme (`../Nexonix_Theme/tokens.json`) and the stylesheet carries a manual copy in `:root`; both must change together. Dark is the default, light follows `prefers-color-scheme`.

**Key Characteristics:**
- Graphite neutrals with no green tint, one green accent used sparingly.
- Hairlines (1px) instead of cards or shadows; the grid carries the structure.
- A grotesque with a width axis: expanded for the wordmark and headings, normal for text.
- Drawn evidence: dimension lines, guides and swatch chips built from real values in SVG and CSS.
- Honest empty states: a dashed slot where something does not exist yet (the ISO).

## Colors

A neutral graphite ladder plus one mint-green accent; light mode swaps every value and deepens the accent for contrast.

### Primary
- **Mint Signal** (#5ed99e dark, #00693a light): links, focus ring, filled-state dot, hover of the filled button, the diagonal in the mark drawing.
- **Mint Fill** (#3fbf86 dark, #0a7c47 light): the one filled button. Text on it is **Ink on Mint** (#06100b dark, #ffffff light).

### Neutral
- **Graphite Ground** (#0e0f10 dark, #f5f6f6 light): page and strip background.
- **Deep View** (#0a0b0c dark, #ffffff light): code blocks and app tiles, the recessed reading surface.
- **Row** (#161718 dark, #ffffff light): defined in the token copy, unused by current rules.
- **Hover Graphite** (#1e2022 dark, #eceeef light): outline button hover.
- **Surface** (#292b2e dark, #e0e3e4 light): outline button pressed, scrollbar thumb.
- **Hairline** (#34373a dark, #cfd3d5 light): every rule, table line and outline.
- **Muted Steel** (#8e9397 dark, #5e6468 light): captions, secondary copy, drawing lines, nav links.
- **Chalk** (#ebedee dark, #101213 light): body and heading text.

### Named Rules
**The Ration Rule.** Green appears only on links, focus, the filled action, the filled-state dot and the mark's diagonal. If a second filled green button or a green heading appears, it is wrong.

**The Token Mirror Rule.** Colours on the page are the Nexonix_Theme values, nothing else. A new colour is added to the token file first, then copied here.

## Typography

**Display and Body Font:** Archivo variable (weights 100-900, width 62-125%), self-hosted as `fonts/archivo-latin.woff2`, falling back to Adwaita Sans, Cantarell, system-ui.
**Mono Font:** system monospace stack (Cascadia Mono, DejaVu Sans Mono) with tabular numerals, for code, numbers and drawing labels.

**Character:** a grotesque that stretches. Wide and heavy for the name, normal width for reading, so the manual feels engineered rather than friendly.

### Hierarchy
- **Display** (800, clamp 3.5-6rem, 0.95, width 125%, -0.035em): the wordmark in the cover only.
- **Lead** (400, clamp 1.25-1.625rem, 1.35, width 94%, 30ch, balanced): the one cover sentence.
- **Headline** (700, 1.5rem, 1.15, width 112%): plate titles (h2).
- **Title** (700, 1.1rem, 1.25, width 106%): row titles (h3 in lists).
- **Body** (400, 1rem, 1.6): prose capped at 62ch, `text-wrap: pretty`.
- **Label** (600, 0.8rem, 0.08em tracked, uppercase): sub-headings inside a plate and table headers (0.06em).
- **Caption** (400, 0.85rem, 1.5, Muted Steel, 28ch): plate captions and figure captions.

### Named Rules
**The Width Axis Rule.** Hierarchy comes from weight and `font-stretch`, not from a second family.

**The Real Numbers Rule.** Figures and hex values are set in mono with tabular numerals.

## Layout

One sheet, max 80rem, side gutters `clamp(1.25rem, 4vw, 3rem)`. Cover and plates use a 12-column grid with 1.5rem column gap. Cover: text in columns 1-8, the mark drawing in 9-12, vertically centred. Plates: title and caption in columns 1-3, body in 4-12 (min-width 0). A sticky strip (3.5rem, 92% ground with 10px blur, hairline below) carries the brand and five anchor links. Plates are separated by a 1px top rule and padded `clamp(3rem, 7vw, 5rem)`.

Spec lists are two-column ruled definition lists (8-12rem label, rest value, max 46rem). Repository and app lists are rows of three: a 4rem tile, text, and a state column (11-15rem), ruled top and bottom.

Below 62rem all grid items stack to full width and the cover plate drops under the text (max 22rem). Below 40rem the tile column shrinks to 3.5rem, state moves under the text, spec lists collapse to one column and the scroll offset increases to 6.5rem.

### Named Rules
**The Caption Column Rule.** Every plate keeps its title and caption in the left three columns; content never starts in them.

## Elevation & Depth

Flat. There are no box shadows. Depth is tonal and linear: Deep View for recessed reading surfaces (code, tiles), 1px hairlines for separation, a translucent blurred strip for the sticky nav. State is shown with background steps (hover, surface) and underline thickness, not lift.

### Named Rules
**The No-Shadow Rule.** Separation comes from rules and tone only.

## Shapes

Mostly square-edged and ruled. Controls, code blocks and the empty slot use an 8px radius; swatch chips use 6px; app tiles use a 22% radius (the mark's own squircle proportion). Borders are always 1px hairlines; the one dashed 1px border (Muted Steel) means "does not exist yet". Status dots are 0.65rem circles: hollow outline for absent, mint-filled for present.

## Components

### Buttons
- **Shape:** 8px radius, 2.75rem tall, 1.25rem side padding, 600 weight at 0.95rem.
- **Filled (one per page):** Mint Fill background and border, Ink on Mint text; hover lifts to Mint Signal.
- **Outline:** transparent with a Hairline border and Chalk text; hover Hover Graphite with Muted Steel border; pressed Surface.
- **Transition:** background and border colour, 0.15s ease-out. No movement.

### Swatch Chips
A grid of auto-fill 7.25rem columns. Each shows a 3.25rem block split vertically in half, dark value left and light value right, with the token name in 600 weight and both hex values in mono below.

### Ruled Tables and Spec Lists
Hairline-separated rows, no fills. Table headers in Label style. Numeric cells in mono.

### Row Lists (apps, repositories)
Tile, title and one muted description, state column. Titles in repository rows are links. State is a dot plus a short phrase, with optional small note and a link.

### Code Block
Deep View, 1px Hairline, 8px radius, mono 0.9rem at 1.7 line height, horizontal scroll, focusable; each command line selects whole on click.

### Empty Slot
Dashed Muted Steel border, 8px radius, title and one muted sentence. Used for the ISO; states a fact, offers no download.

### Navigation Strip
Sticky, brand left (mark at 1.5rem with 22% radius, wordmark 700 at width 112%), anchor links right in Muted Steel 0.9rem that darken to Chalk and underline on hover. Wraps rather than collapses on small screens.

### Mark Drawing (signature)
An inline SVG of the mark at 256 units with dashed guides (`2 3`, 0.6 stroke), dimension lines (0.8 stroke) and the accent construction mark, all labelled in 10px mono. On load, lines draw in over 1.1s (`cubic-bezier(.16, 1, .3, 1)`) and guides and labels fade; disabled under `prefers-reduced-motion`.

## Do's and Don'ts

### Do:
- **Do** take every colour from the Nexonix_Theme token set and keep the CSS copy and tokens.json identical.
- **Do** keep plate anatomy fixed: top rule, title and caption in columns 1-3, content in 4-12.
- **Do** draw evidence from real values: dimensions from the SVG, contrast ratios computed, hex values from tokens.
- **Do** keep focus visible: 2px Mint Signal outline with 3px offset.
- **Do** state absence plainly, with the dashed empty slot or a hollow status dot.
- **Do** respect `prefers-reduced-motion` and `prefers-color-scheme`.

### Don't:
- **Don't** use a hero image, screenshots, equal feature cards, a terminal-window mock, or a download button for the ISO (the distro-landing arrangement this world refuses).
- **Don't** add shadows, gradients on surfaces, glassy panels or rounded cards; separation is hairline and tone.
- **Don't** add a second filled green button or use green for headings or decoration.
- **Don't** invent screenshots or imagery that does not exist.
- **Don't** use a second type family, or bold weights without the width axis doing the hierarchy.
