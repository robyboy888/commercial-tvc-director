# Edit Pack 01 — 8-Act Fast-Cut Brand TVC (`22–23s`, `9:16`)

Brand-neutral template modeled on top-performing Chinese new-style tea / coffee / dessert vertical commercials (`1080×1920`, `30 fps` or `50 fps`, `0` voiceover, kinetic bilingual editorial typography + native ASMR foley + upbeat commercial BGM).

## Variables (`index.html` `<html>`)

Declare editable brand variables on `<html>`:
- `heroTitle`: Opening hook headline (<= 10 Chinese chars)
- `brandSeries`: End-card brand + series headline
- `skuA`: Primary SKU name
- `skuB`: Secondary SKU name

## Beat Timeline (23.0s)

| Act | Time Window | Duration | Visual Layer (Track 0 / Base) | Graphics Layer (Track 1 / Sub-Comp) | Motion & Transition |
| --- | --- | --- | --- | --- | --- |
| **S1 Hero Hook (Cover Poster)** | `0.0s – 2.8s` | `2.8s` | Dual-SKU sunlit hero shot (`clip1` slow dolly-in) | Top scrim + centered Poster Cover Hook (`left: 192px; width: 696px`): brand pill, `heroTitle`, subtitle, hairline rule, twin SKU pills above cups | **Frame 0 (`0.000s`) all cover copy `opacity: 1`** (zero fade-in delay); subtle rule expand + micro-scale settle, clean exit at `2.55s` |
| **S2 Ingredient 1** | `2.8s – 5.0s` | `2.2s` | 90° overhead flat-lay on matte stone + brand geometric color block (`clip2`) | Frosted editorial card (`border-left: 6px solid <accent>`) | 3-frame warm cream dip-flash (`0.16s`) + left-to-right card slide (`expo.out`) |
| **S3 Ingredient 2 (Flow)** | `5.0s – 7.4s` | `2.4s` | Google Flow 1000fps macro plunge/crown splash (`clip3`, native foley) | High-contrast dark-tinted top scrim + ivory serif title | Kinetic blur-in (`blur(8px) -> 0`, `scale: 1.07 -> 1`, `power4.out`) synced to splash impact |
| **S4 Ingredient 3 (Flow)** | `7.4s – 9.6s` | `2.2s` | Google Flow backlit floating tea/crunch macro (`clip4`, native foley) | Deep botanical scrim + pale mint/gold eyebrow + serif title | Upward drift (`y: 22 -> 0`, `expo.out`) + subtle ambient ring |
| **S5 Texture Wave (Flow)** | `9.6s – 11.8s` | `2.2s` | Google Flow cream/sauce/solid-scoop macro (`clip5`, native foley) | Warm sandstone scrim + dark espresso serif title | Smooth horizontal wave glide (`x: -40 -> 0`, `power2.inOut`) |
| **S6A / S6B Morph Stage (Flow)** | `11.8s – 16.4s` | `4.6s` | Google Flow `Frames` Start->End morph (`clip6`, `playbackRate: 1.35`): ink clouds swirl into marbled waves as SKU A morphs to SKU B on static 90° tabletop | Left `SIGNATURE 01/02` caption card + right vertical `NEW` + SKU badge (`writing-mode: vertical-rl`) | At `t = 2.0–2.15s`, dark SKU A cards blur-swap (`autoAlpha`) to cream-coral SKU B cards matching background flood |
| **S7 3-Column Montage** | `16.4s – 18.8s` | `2.4s` | 3 parallel muted `<video>` strips (`clip2`, `clip3`, `clip4`) inside `scene-montage.html` | Centered frosted editorial ribbon (`REAL FRUIT · PURE CRAFT` / headline) at `left: 192px; width: 696px` | Staggered opposite vertical shutters (`-90`, `+90`, `-90` -> `0`, `0.06s` stagger) + ribbon `back.out(1.4)` |
| **S8 Dual-SKU End KV** | `18.8s – 23.0s` | `4.2s` | Dual-SKU hero tail (`clip1`, `media-start: 3.0`, `playbackRate: 0.75`) | Warm bloom wipe + centered lockup (`left: 192px; width: 696px`): pill tag, serif series title, launch stamp, EN rule + horizontal twin SKU capsules cleanly above both cup rims | Light bloom (`0.32s`), blur-to-sharp headline, `back.out(1.4)` launch stamp, staggered SKU capsules (never touching cups) |

## Safe-Zone Rules (1080×1920)
- Keep all readable text inside `x: 120..888` (`x: 120..780` below `y = 840`) and `y: 288..1248`.
- For visually centered lockups (`S7` ribbon, `S8` End KV) on `1080px` width, use **`left: 192px; width: 696px;`** (`(192 + 888) / 2 = 540px` exact center, staying within `<= 888px`).
- Set reading text `>= 28px`; mark delicate uppercase English micro-eyebrows (`18–24px`) with `data-layout-ignore`.
