---
name: commercial-tvc-director
description: >-
  End-to-end 3-layer hybrid commercial TVC production workflow combining AI keyframes/cutouts,
  Google Flow (Veo / Omni / Nano Banana via Chrome DevTools MCP) targeted motion clips with native ASMR foley,
  and deterministic HyperFrames + FFmpeg composition. Use when the user asks to create a brand commercial,
  product TVC, beverage/food/retail ad from a reference video or a one-sentence brand/SKU brief,
  or when adding a new edit pack from a reference ad.
---

# Commercial TVC Director

Produce 4A-grade vertical (9:16, 1080×1920) brand commercials without After Effects by splitting work into three specialized layers—letting each tool do only what it scores 100% on:

1. **Layer 1 — Stills & Cutouts (0 Flow credits)**: Lock brand logo, cup/product geometry, typography, and 90° full-bleed overhead tabletops using high-res stills (`image-generator` or Google Flow `Nano Banana 2.1` at 0 credits) + clean alpha cutouts.
2. **Layer 2 — Google Flow Targeted Action Clips (~50–150 credits)**: Generate only 5 short dynamic macro/fluid/interaction clips (`2s` usable window each from `5–8s` generations) in Google Flow via `chrome-devtools` MCP (`Frames` or text-to-video), capturing pure dry ASMR foley in-clip.
3. **Layer 3 — Deterministic Code Assembly (`HyperFrames` + `FFmpeg`)**: Assemble scenes, beat-synced transitions, kinetic bilingual editorial typography, split-screen montages, and audio mixing into a deterministic MP4.

## Prerequisites & Environment

- **Google Flow Browser Control**: Drive the user's authenticated Chrome session (`flow.google.com`) via `chrome-devtools` MCP (`list_pages` → `select_page` / `new_page`). Do not attempt region-block workarounds in isolated webviews.
- **Composition Engine**: Use `hyperframes` + `ffmpeg` (see `/hyperframes`, `/hyperframes-core`, `/hyperframes-studio`, `/hyperframes-cli`).
- **Fonts**: Copy verified local/TTF fonts into `assets/fonts/` with `@font-face` inside every sub-composition `<template>`.

## Pluggable Edit Packs (`packs/`)

- **`pack_01_8act_fastcut`**: [packs/pack_01_8act_fastcut.md](packs/pack_01_8act_fastcut.md) — Proven 22–23s 8-act fast-cut product TVC (Cover Poster Hook → Ingredient Flat-Lay & Flow Macros → 50/50 Dual-SKU Morph Stage → 3-Column Split Montage → Dual-SKU End KV).
- **`pack_02_25d_parallax_depth`**: [packs/pack_02_25d_parallax_depth.md](packs/pack_02_25d_parallax_depth.md) — 16s 2.5D three-layer RGBA parallax depth TVC (`z-scene` backdrop → sandwiched editorial headline → `z-mid` hero SKU cutouts → `z-near` fast-drifting ingredients + Flow macro/morph clips).
- **`pack_03_craft_storytelling`**: [packs/pack_03_craft_storytelling.md](packs/pack_03_craft_storytelling.md) — 19s craft & hardware engineering TVC + companion interactive scroll web showcase (SVG Arc Finish Dial → 8-step `THE METHOD` horizontal progress bar → CSS 3D / Flow extraction proof → Paper Spec Receipt End KV).
- **Adding `pack_04+`**: To learn a new reference style without breaking core rules:
  1. **Analyze first (read-only)**: Sample frames (`ffmpeg` 12-frame / transition zoom), document act count, beat durations, and pure-code transitions without modifying existing packs.
  2. **Add brand-neutral pack**: Write `packs/pack_0N_<style>.md` using variables (`heroTitle`, `skuA`, `skuB`), register it above, and test once with `hyperframes check --strict --json`.

## 5-Step Production Pipeline & 3 Anti-Failure Gates

Follow this sequence strictly. Never skip **Gate 1** before spending Google Flow video credits.

### Step 1 — Reference Breakdown (If a Reference Video Is Provided)
- Extract a full-film storyboard strip and transition zoom strips (`ffmpeg`).
- Identify which shots need **Google Flow motion** (`S3–S5` + `S6` morph/fluid) vs. **stills + code** (`70%` of runtime).
- Map target brand + SKUs into a shot replacement table.

### Step 2 — Brand Research, Palette Lock & Stills (0 Video Credits)
1. **Verify real brand & product specs**: Research official ingredients, physical state (thin liquid / thick sauce / solid dessert / pastry), official cup/packaging markings, and seasonal campaign poster palette. **Never inherit the reference ad's palette or corporate app UI colors** (e.g., avoid electric blue on a warm caramel coffee spot).
2. **Generate Layer 1 stills & cutouts (single-hop branching)**:
   - Lock one sharp 1K–2K master keyframe first (`9:16`), then branch color swaps, split views, and cutouts in **1–2 hops** from that master (never chain 4–5+ edits); apply `Keep the architecture, lighting, and camera angle unchanged. Change nothing else.` for locked-frame edits, and upscale final images with zero prompt text.
   - **90° vertical overhead full-bleed tabletop** with oversized ingredients (~20% frame width) arranged directly beneath the product zone (never eye-level wooden tables that crop empty in 50/50 split-screens).
   - **Transparent product cutouts**: Prompt `isolated on a transparent background. No cast shadow.` (never write `checkerboard`, `floor`, or `tabletop`), and fall back to edge-seeded flood-fill alpha matting if JPEG output is returned; lock `Frames` morph Start/End pairs deterministically in code to prevent `0.53×–1.08×` AI layer drift.
3. **Run Pre-Shoot QA Artifacts**:
   - Render a **Font Specimen Card** (6–8 candidate local Chinese/English faces on the exact hero headline) to pick the brand-matched typeface.
   - Render a **Dark-Backdrop Cutout Sheet** (all cutouts over dark crimson/charcoal) to verify zero white fringes and accurate ingredient morphology.
4. **GATE 1 — Pre-Shoot Blind Review (0 Credits)**: Follow [references/qa-gates.md](references/qa-gates.md) §1 using an independent subagent (`research` or fresh `self`) before opening Google Flow video generation. Max 1 fix round.

### Step 3 — Google Flow Video Generation (via `chrome-devtools` MCP)
Follow [references/pitfalls-and-physics.md](references/pitfalls-and-physics.md) for prompt structure, texture classification, and hygiene rules:
1. Create a clean project per brand in Google Flow (`flow.google.com`).
2. Select `Video`, `9:16` (or `16:9` if feeding a 50/50 upper-stage panel), `720p`, `Veo 3.1 - Fast` or `Omni 1.2 Flash`.
3. **Set parallel count by risk**:
   - `x1`: Pure liquids, waves, dry coffee beans/nuts tumbling.
   - `x2–x3`: Knife slicing, sticks, spoons, gloved hands, or delicate solid reveals (pick cleanest take immediately).
4. **Lock custom shapes with `Frames` mode**: Pastries, cakes, packaged cups, and dual-SKU transitions MUST use Start Frame (and End Frame for morphs) rather than pure text-to-video.
5. **Append ASMR foley suffix**: End every video prompt with pure dry ASMR foley instructions and `strictly NO background music, NO piano, NO voices`.
6. Download selected takes into `assets/clips/`.

### Step 4 — 12-Frame Truncation & Audio Purity Audit
1. **GATE 2 — Post-Flow Clip Audit**: Run [scripts/extract_12frames.ps1](scripts/extract_12frames.ps1) on `assets/clips/` to generate 12-frame contact strips + audio stream summaries.
   - Inspect all 12 frames against the foreground hero stills (`read_file`).
   - **Zero-credit truncation**: If frames `0s–4.6s` are crisp and hallucinations appear at `5.2s+` (e.g., extra seeds/warped fingers), keep the clip and set `data-start` / `data-media-start` / `data-duration` to end cleanly **before** the glitch—never re-roll credits for tail artifacts.
   - **Audio purity**: Verify extracted foley tracks contain only clean splash/pour/crunch SFX; mute any clip with unwanted piano/music bleed.

### Step 5 — HyperFrames Assembly, Gate 3 & Final Render
1. Scaffold modular HyperFrames project (`index.html` + `compositions/scene-*.html` inside `<template>`, variables on `<html>`, unique prefixed IDs, `data-track-index` lanes, `@font-face` in each scene).
2. **Design Frame 0 as a Poster Cover Hook**: Author `S1` (`t = 0.000s`) so the brand pill, hero headline, subtitle, and SKU badges are all `opacity: 1` immediately on Frame 0 above unobstructed product visuals (never delay subtitle/badges via `opacity: 0` fade-in).
3. Mix clean Flow native foley (`data-has-audio="true"`, `data-volume`, `data-fade-in`/`out`) + optional beat-synced commercial BGM (`<audio id="bgm">`).
4. **GATE 3 — Pre-Render Machine Check & 9-Grid Visual Review**:
   - Run `hyperframes check --strict --json` (0 errors, 0 warnings across lint, layout, TikTok/Reels/Shorts safe zones, WCAG AA contrast, craft).
   - Capture 9-frame contact sheet (`hyperframes snapshot --at 0,...`) covering Frame 0, every scene midpoint, and transition seams; inspect visually (`read_file`). Fix any P0/P1 issues (max 1 fix round).
5. Render `1080×1920` MP4 (`hyperframes render --quality delivery -o out/<brand>-tvc.raw.mp4`), export Frame 0 as standalone `out/<brand>-cover.jpg`, and embed it as `attached_pic` + `+faststart`:
   ```powershell
   ffmpeg -y -v error -ss 0 -i out/<brand>-tvc.raw.mp4 -vframes 1 -q:v 2 out/<brand>-cover.jpg
   ffmpeg -y -v error -i out/<brand>-tvc.raw.mp4 -i out/<brand>-cover.jpg -map 0:v -map 0:a -map 1:v -c copy -disposition:v:1 attached_pic -movflags +faststart out/<brand>-tvc.mp4
   ```
   Verify `ffprobe` streams (`attached_pic=1`) + `hyperframes audio --json`, inspect decoded MP4 Frame 0 + mid/end frames, write `REVIEW.md`, and start `hyperframes preview --background`.

## References

- Physics, 4-tier texture matrix, prompt formula, and 5 pitfalls: [references/pitfalls-and-physics.md](references/pitfalls-and-physics.md)
- Detailed Gate 1 / Gate 2 / Gate 3 checklists: [references/qa-gates.md](references/qa-gates.md)
- Default 8-act fast-cut edit pack: [packs/pack_01_8act_fastcut.md](packs/pack_01_8act_fastcut.md)
- Clip 12-frame + audio inspection script: [scripts/extract_12frames.ps1](scripts/extract_12frames.ps1)
