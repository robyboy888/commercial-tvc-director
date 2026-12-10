# Edit Pack 03 — Craft & Engineering Storytelling (`19s`, `9:16` + Companion Scroll Web)

Adapts interactive tactile scroll-storytelling design (curved SVG Arc Dialect Wheel, 8-step `THE METHOD` engineering/craft bar, CSS 3D packaging box, and printed Spec Receipt End KV) into a deterministic `1080×1920` (`30 fps`) HyperFrames commercial—and shares the exact same Layer 1 transparent studio cutouts with an optional interactive scroll-storytelling web showcase (`web/index.html`). Ideal for precision coffee gear, mechanical hardware, artisanal food/pastry, and flagship gift editions.

## Variables (`index.html` `<html>`)

Declare editable brand variables on `<html>`:
- `heroTitle`: Opening Poster Cover & hero model headline (`<= 10` Chinese chars)
- `brandSeries`: Brand + series lockup
- `skuA`: Primary finish / edition name
- `skuB`: Secondary finish / spec tagline

## Core Modular Components

1. **Tactile Floating Top Bar (`data-layout-ignore`)**: Styled after a physical signature tool (wood-and-steel portafilter, rolling pin, walnut tamper) pinned unobtrusively near `top: 230px` during non-cover narrative beats.
2. **Curved SVG Arc Wheel (`S2`)**: Circular segment dial (`3–4` finishes/modes) driving synchronized `#HEX` backdrop palette transitions via smooth `scale` / circular wipe reveals and hero cutout swaps.
3. **8-Step Horizontal `THE METHOD` Engineering Bar (`S3`)**: Deep studio backdrop (`#11241B` forest or `#181310` obsidian matte) with an 8-node progress indicator stepping smoothly through key craft/engineering stages paired with crisp side callouts (`>= 28px`) and layered transparent detail cutouts.
4. **Macro Craft / Flow Beat (`S4`)**: Dedicated sensory proof window—either a verified Google Flow macro clip (e.g., naked portafilter extraction / milk microfoam after Gate 1) or a CSS-3D / exploded internal component stack (`boiler / grouphead / pump`) when running 0-credit Layer 1 mode.
5. **CSS 3D Packaging & Paper Spec Receipt End KV (`S5`)**: Textured kraft/ashwood box + crisp printed paper spec receipt (`left: 192px; width: 696px`) listing itemized engineering specs / tasting notes, signature stamp, and launch callout.

## Beat Timeline (`19.0s`)

| Act | Time Window | Duration | Visual Layer (Track 0 / Cutouts / Flow) | Graphics Layer (Track 1 / Sub-Comp) | Motion & Transition |
| --- | --- | --- | --- | --- | --- |
| **S1 Cover Poster Hook** | `0.0s – 3.0s` | `3.0s` | Studio radial backdrop + hero product cutout (`z-mid`) + floating detail prop | **Frame 0 (`0.000s`) all cover copy `opacity: 1`**: brand pill, `heroTitle`, subtitle, twin SKU/edition pills (`left: 192px; width: 696px`) | Zero fade-in delay on Frame 0; gentle dolly-in (`1.0 -> 1.04`) and exit wipe at `2.75s` |
| **S2 Finish / Mode Arc Dial** | `3.0s – 6.4s` | `3.4s` | Variant A → Variant B hero cutouts over synchronized `#HEX` radial stages | Tactile floating prop rule + curved SVG arc dial rotating across 3 finishes/modes (`OPPOSITION / TITANIUM / COPPER`) | Circular mask reveal + crisp badge cross-dissolve (`autoAlpha`) |
| **S3 `THE METHOD` 8-Step Bar** | `6.4s – 11.4s` | `5.0s` | Deep studio stage + 4 synchronized detail/exploded cutout reveals (`grind → tamp → 9-bar → PID 93°C`) | Horizontal 8-node progress timeline (`#1`–`#8`) stepping in sync with large serif stage title + spec callout (`>= 28px`) | Progress rail `scaleX` sweep + staggered node glow + vertical layer stack settle |
| **S4 Craft / Extraction Proof** | `11.4s – 14.8s` | `3.4s` | Google Flow macro clip (after Gate 1) OR exploded internal cutaway CSS-3D parallax showcase (0 Flow credits) | Top dark gradient scrim + serif craft proof headline + subtle telemetry/bar pill | Blur-to-sharp entrance (`power4.out`) + CSS 3D tilt (`rotateY/X`) on non-clip wrapper |
| **S5 Spec Receipt End KV** | `14.8s – 19.0s` | `4.2s` | Warm tactile backdrop + hero cutout / packaging corner frame | Centered Lockup (`left: 192px; width: 696px`): brand pill, `brandSeries`, printed Paper Spec Receipt card (`skuA / skuB`, 4 spec rows, studio stamp) | Paper slide-up (`expo.out`) + line-by-line spec reveal + final stamp `back.out(1.4)` |

## Safe-Zone & Quality Rules
- Keep all readable text inside `x: 120..888` (`x: 120..780` below `y = 840`) and `y: 288..1248`, `>= 28px`; mark delicate micro-dial labels (`16–22px`) and tactile props with `data-layout-ignore`.
- Never animate `.clip` elements directly; apply transforms only on inner non-`.clip` wrappers with `data-layout-allow-overflow` when `scale > 1`.
- Export `out/<brand>-cover.jpg` and embed `attached_pic` stream (`-disposition:v:1 attached_pic -movflags +faststart`).
