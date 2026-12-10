# Edit Pack 02 — 2.5D Three-Layer Parallax Depth TVC (`15–18s`, `9:16`)

Vertical (`1080×1920`, `30 fps`) commercial edit pack combining **3-layer RGBA spatial parallax** (`z-scene` backdrop → **sandwiched giant display headline** → `z-mid` hero SKU cutout → `z-near` fast-drifting foreground ingredients) with targeted Google Flow hero macro/morph clips and instant Frame 0 Poster Cover Hook. Inspired by `nano-banana-parallax` depth staging + HyperFrames deterministic motion.

## Variables (`index.html` `<html>`)

Declare editable brand variables on `<html>`:
- `heroTitle`: Opening Cover Poster & End KV headline (`<= 10` Chinese chars)
- `brandSeries`: Brand + series lockup
- `skuA`: Primary SKU name
- `skuB`: Secondary SKU name

## Layer Depth Architecture (`compositions/scene-parallax-*.html`)

Inside each parallax `<template>` sub-composition (zero `.clip` GSAP transforms; animate child wrappers only):
1. **`z-index: 1` (`z-scene`)**: Clean atmospheric backdrop (`scale: 1.04 -> 1.0`, `y: 0 -> -18px` gentle drift, marked `data-layout-allow-overflow`).
2. **`z-index: 2` (`z-type`)**: Editorial typography positioned in top/mid safe zone (`left: 192px; width: 696px` or `left: 120px`, `>= 28px`, WCAG AA scrim where needed) — upper cup foam/rim gently kisses or partially overlaps lower decorative flourish only while readable headline glyphs stay **100% unobstructed**.
3. **`z-index: 3` (`z-mid`)**: Pixel-locked hero SKU transparent PNG (`assets/cutouts/sku_*.png`), subtle scale/y glide (`y: 28 -> 0`, `scale: 0.98 -> 1.02`) anchored below typography (put `data-layout-allow-overflow` on any wrapper using `scale > 1`).
4. **`z-index: 4` (`z-near`)**: Oversized dry ingredients / ice cubes / crumbs (`assets/cutouts/*.png`, `opacity: 0.92`, tucked cleanly in outer corners OUTSIDE `[120..888, 288..840]` text bbox, marked `data-layout-allow-overflow`) traveling at `1.4×` vertical speed (`y: 70 -> -40`) with subtle counter-rotation (`-8deg -> +6deg`).

## Beat Timeline (`16.0s`)

| Act | Time Window | Duration | Visual & Depth Stack | Copy & Cover Role |
| --- | --- | --- | --- | --- |
| **S1 Cover Poster Depth** | `0.0s – 3.0s` | `3.0s` | Warm campaign backdrop + dual hero SKU cutouts (`z-mid`) + floating nut/ice foreground parallax (`z-near`) | **Frame 0 (`0.000s`) all cover elements `opacity: 1`**: brand pill, `heroTitle`, subtitle, twin SKU capsules (`data-var-text`) |
| **S2 Sensory Macro (Flow)** | `3.0s – 5.8s` | `2.8s` | Google Flow 1000fps liquid/dry cascade (`clip3`, native ASMR foley) | High-contrast top scrim + kinetic serif ingredient callout |
| **S3 Split-Stage Depth Reveal** | `5.8s – 9.2s` | `3.4s` | 3-layer parallax showcase for `skuA` → `skuB` swap with counter-scrolling `z-near` dry ingredients & giant background kicker (`data-layout-ignore`) | Crisp side card + vertical SKU badge (`SIGNATURE 01 / 02`) |
| **S4 Hero Morph / Cream Pour (Flow)** | `9.2s – 12.6s` | `3.4s` | Google Flow `Frames` morph or dessert pour (`clip6` / `clip7`, native ASMR foley) | Clean craft caption (`>= 28px`) in upper safe zone |
| **S5 Parallax End KV** | `12.6s – 16.0s` | `3.4s` | Bloom transition → full 3-layer depth lockup (`z-scene` + centered lockup `left: 192px; width: 696px` + `z-mid` twin cups + `z-near` corner ingredients) | Brand pill, `brandSeries`, launch stamp, twin SKU capsules |

## Safe-Zone & Cover Rules
- **No overlapping `z-near` debris over readable copy**: Place all `z-near` floating elements (`y >= 880` bottom corners or outer rim paths) so contrast & visual legibility of every text node remain 100% clean across all frames (`hyperframes check --strict --json`).
- Keep `x: 120..888` (`x: 120..780` below `y = 840`) and `y: 288..1248`.
- Export Frame 0 (`out/<brand>-cover.jpg`) and embed into MP4 via `-disposition:v:1 attached_pic -movflags +faststart`.
