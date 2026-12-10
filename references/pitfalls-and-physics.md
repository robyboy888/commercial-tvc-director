# Pitfalls & Physical Rules for Commercial TVCs

Lessons distilled from multi-brand production runs (HEYTEA, Chagee, Chabaidao, Luckin, Holiland, Manner). Apply before generating a single image or video prompt.

## 1. Google Flow 5-Part Prompt Formula

Every video prompt must cover these 5 blocks in order:

```text
[1. Camera & Framing: 1000fps macro slow-motion + 9:16 (or 16:9) + high-contrast matte backdrop + clean uncluttered top 26% for typography]
+ [2. Subject & Authentic Morphology/Texture (see 4-tier table below)]
+ [3. Single Unbroken Action within 8s (one continuous motion only; no multi-cut scripts)]
+ [4. Hard Exclusions: ZERO bare hands/nails, ZERO unwanted bottles/cups/text/watermarks, NO white-on-white]
+ [5. ASMR Foley Control Suffix: "Pure close-up dry ASMR foley ONLY: <exact sound>. Strictly NO background music, NO piano, NO voices."]
```

### Example A — Beverage Milk/Cream Wave (`9:16`, `x1`)
> Commercial 1000fps macro slow-motion beverage shot, 9:16 vertical. Warm muted cream-sandstone matte backdrop with 45-degree side light, clean uncluttered top 26% for typography. A massive, glossy pure ivory fresh milk wave surges smoothly upward from a continuous bottom milk base under real gravity, filling 70% of the frame with crisp droplets. STRICTLY NOT white-on-white, ZERO bottles, ZERO cups, ZERO hands, no text, no watermarks. Pure close-up dry ASMR foley ONLY: lush thick milk wave surge and soft droplets, strictly NO background music, NO piano, NO voices.

### Example B — Solid Dessert Knife Slice (`9:16`, `x3` parallel)
> Single unbroken 1000fps macro slow-motion food shot, 9:16 vertical. Deep crimson matte backdrop, clean top 26% for text, 100% bone-dry pale maple wood board. A whole red Fuji candied apple with perfectly smooth mirror-glossy ruby hard sugar glaze on a long wooden stick. A hand wearing a clean food-grade disposable glove grips ONLY the very top end of the stick with a 6cm air gap — ZERO contact with the apple. A stainless-steel chef knife makes ONE clean off-center vertical slice, shattering the thin glass sugar shell and revealing pure white seedless apple flesh. ZERO bare skin, ZERO nails, ZERO apple seeds, ZERO bumpy glaze, no text. Pure close-up ASMR foley ONLY: loud glassy sugar crack and crisp fresh apple slice, strictly NO music, NO piano, NO voices.

---

## 2. The 4-Tier Texture Matrix

Never apply beverage liquid templates to solid desserts, thick pastes, or baked pastries:

| Tier | Typical Ingredients | Correct Visual & Motion | Never Generate As |
| --- | --- | --- | --- |
| **1. Thin Liquid** | Fresh milk, tea soup, espresso, cold-pressed juice | Continuous bottom wave surge, glossy liquid crown splash, backlit underwater macro | Frozen mud/sludge clumps |
| **2. Thick Sauce / Cream** | Cheese foam cap, salted caramel, mango/berry puree | Slow viscous wall-coating pour, silky ribbon pull | Thin watery mist spray |
| **3. Solid Thick Yogurt / Cheese / Gelato** | Ganbaoluo dry yogurt, cheesecake, dense gelato | Matte solid mass, silver spoon scooping a smooth clean concave dimple | Thin milk splash waves or piped soft-serve swirl rings |
| **4. Whipped Cream / Mousse** | Snow-top whipped cream, airy mousse | Fluffy cloud soft peaks holding shape | Runny liquid droplets |

**Contrast Law**: White/ivory foods (milk, coconut cream, thick yogurt, whipped cream) MUST NEVER sit on a pure white backdrop. Always specify warm sandstone (`#EEDCC8`), matte terracotta, or deep mocha/espresso contrast backgrounds.

---

## 3. Ingredient Morphology & Dry-vs-Wet Redlines

- **Specify real botanical/physical morphology**: Never just write `"tea leaves"` or `"ingredients"`. Specify `"unfurled serrated dark black tea leaves drifting in backlit golden amber tea underwater"` so AI does not cluster them into blobs or sprout chili-like stems.
- **Dry ingredients stay 100% dry**: Whole roasted coffee beans, hazelnuts, pistachios, cocoa nibs, and flaky croissants MUST be filmed **100% dry tumbling or crisp surface macro**—NEVER submerged in bubbling water columns even when used in an iced drink ad.
- **Special 3D shapes lock via First Frame**: Croissants, cheesecakes, candied fruit on sticks, and branded packaging MUST first be generated as verified 4K/9:16 keyframe stills and passed into Google Flow's **`Frames` mode** (Start Frame / Start+End Frame), never pure text-to-video.

---

## 4. Food Hygiene & Hand Redline

- **Default: 0 bare hands, 0 fingernails, 0 wrists**. Drive spoons, skewers, or knives with handles extending cleanly off-frame.
- **When stabilization is physically required** (e.g., slicing a whole fruit on a skewer): Explicitly mandate a **clean food-grade disposable glove** gripping ONLY the extreme upper tip of the stick with an explicit air gap (e.g., `6cm air gap, ZERO skin, ZERO nails, ZERO contact with the food`).

---

## 5. Brand Palette & 90° Tabletop Redlines

- **Campaign-true palette**: Derive colors from the SKU's actual flavor ingredients and current official campaign posters—never inherit corporate app UI colors (such as electric blue) or the reference video's palette. Lock explicit `#HEX` values and real font names directly in asset/layout specs.
- **90° Overhead Full-Bleed Tabletop**: For split-screen lower-half tables (`S6`) and ingredient flat-lays (`S2`), strictly prompt **90-degree vertical top-down overhead** framing with **oversized hero ingredients (~20% of frame width per nut/fruit chunk)** packed edge-to-edge under the cup footprint. Eye-level wooden tables get cropped into blank boards behind the cup.

---

## 6. Layer 1 Transparency, Single-Hop Branching & Anti-Drift Rules

- **Transparent cutout prompt hygiene**:
  - **NEVER** include `checkerboard`, `grid`, `floor`, or `tabletop` in cutout prompts (`checkerboard` renders actual gray-white squares; surfaces leave fringe halos).
  - For zero-shadow cutouts (drinks, floating nuts, icons): end with `isolated on a transparent background. No cast shadow.`
  - For grounded cutouts needing contact occlusion: specify `soft, semi-transparent contact shadow`.
  - If the image backend returns opaque JPEG instead of 4-channel RGBA PNG (`background="transparent"` unsupported), fall back to edge-seeded flood-fill + Gaussian feather + white decontamination verified on a dark `#21120B` QA sheet (`cutout_qa.png`) so bright whipped-cream highlights stay intact.
- **Single-hop branching (never long edit chains)**:
  - Lock **one sharp 1K–2K master still** first. Run every color variant, layer split, or prop swap as a **1–2 hop branch from that master**—never chain 4–5+ sequential edits (quality goes soft and proportions drift).
  - If upscaling (`task="upscale"`), pass **image only with zero prompt text** (prompts trigger `400` errors on upscale endpoints) after finalizing all edits.
- **Preservation clause & deterministic pixel lock**:
  - When generating Start→End pairs or localized scene swaps (`S6`), append the preservation clause: `Keep the architecture, lighting, and camera angle unchanged. Change nothing else.`
  - Never rely on AI-split layers or separate generations for pixel-locked `Frames` morphs (`0.53×–1.08×` scale drift occurs naturally). Composite clean verified PNG cutouts at identical center X / base Y coordinates over one identical locked 90° tabletop raster in code before uploading Start & End to Google Flow.
