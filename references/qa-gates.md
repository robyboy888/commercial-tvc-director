# Three Anti-Failure Quality Gates

Enforce all three gates in order. Each gate allows **at most 1 fix round** before proceeding or escalating to the user, preventing infinite retry loops.

---

## Gate 1 — Pre-Shoot Blind Review (0 Flow Credits Spent)

**When**: Immediately after generating Layer 1 stills, cutouts, font specimen sheet, and Layer 2 Veo prompt drafts—**before** opening Google Flow video generation.

**How**: Invoke an independent read-only review (`research` or fresh `self` subagent) passing ONLY:
1. Target brand + SKU brief (official ingredients, physical form, seasonal campaign palette)
2. All Layer 1 stills + the **Font Specimen Card** + **Dark-Backdrop Cutout Sheet**
3. All drafted Google Flow English prompts

**Checklist (Reject & Fix Before Spending Credits)**:
- [ ] **No reference bleed**: Palette and props match the target SKUs, not the reference video or unrelated corporate app colors.
- [ ] **No leftover template artifacts**: Zero stray pearls/sago/berries/text carried over from an earlier brand template.
- [ ] **Texture tier match**: Solid desserts use solid/spoon cues; dry beans/nuts/pastries stay 100% dry; white foods sit on high-contrast matte grounds.
- [ ] **Cutout integrity**: Dark-backdrop check shows zero white halos, zero missing straws/lids, and accurate ingredient geometry.
- [ ] **90° Tabletop**: Lower-half split-screen tabletop is 90° top-down with large full-bleed ingredients (~20% frame width), never bare wood.
- [ ] **Typography fit**: Chosen font from specimen card matches brand tone and stays >= 28px for readable lines.

---

## Gate 2 — Post-Flow 12-Frame & Audio Purity Audit

**When**: Immediately after downloading the 5–6 Google Flow clips into `assets/clips/`.

**How**:
1. Run [scripts/extract_12frames.ps1](../scripts/extract_12frames.ps1) against `assets/clips/` to output 12-frame contact strips (`4×3` grid across `0s–8s`) and FFmpeg stream/volume reports.
2. Inspect every 12-frame strip via `read_file` alongside the foreground hero stills.

**Checklist**:
- [ ] **Window selection & zero-credit truncation**: Identify the cleanest `2.0s–4.5s` window. If late frames (`5s+`) hallucinate extra seeds, warped fingers, or morphing cups, truncate `data-media-start` + `data-duration` before the defect rather than burning credits to regenerate.
- [ ] **Foreground consistency**: Product proportions, glaze/foam texture, and lighting match Layer 1 cutouts.
- [ ] **Hand hygiene**: Zero bare skin or fingernails in frame.
- [ ] **Audio purity**: Verify native audio contains crisp foley (`splash`, `pour`, `crunch`, `fizz`) with **no unwanted background piano/music/voice bleed**. If a clip has music bleed, set `muted` on that `<video>` and rely on clean foley + BGM.

---

## Gate 3 — Pre-Render Machine Check & 9-Grid Final Visual Review

**When**: After assembling the HyperFrames composition (`index.html` + `compositions/*.html`) and before/around final MP4 delivery.

**Checklist**:
1. **Automated Strict Gate**: Run `hyperframes check --strict --json` (`--no-cache`). Must return:
   - `lint`: 0 errors, 0 warnings (`@font-face` resolved, unique IDs, no `.clip` GSAP transforms)
   - `runtime`: 0 errors
   - `layout`: 0 errors, 0 warnings (TikTok/Reels/Shorts 9:16 safe zones: `x: 120..888`, narrowing to `780` below `y: 840`; `y: 288..1248`)
   - `contrast`: 100% WCAG AA pass
   - `craft`: 0 errors, 0 warnings (`>= 28px` reading type, no `line_unread`, no `dead_stretch`)
2. **9-Grid Contact Sheet Review**: Run `hyperframes snapshot --at 0,...` covering Frame 0, every act midpoint, and morph/transition seams, then inspect the contact sheet + full-res key frames via `read_file`:
   - [ ] **Frame 0 Poster Cover Hook**: `t = 0.000s` is immediately complete, sharp, and gripping at `opacity: 1` (brand pill, headline, subtitle, and SKU badges visible with zero fade-in delay and zero cup overlap).
   - [ ] All headlines, center ribbons, and end-card lockups are geometrically centered (`x = 540px` for symmetric layouts) and never obscure hero drinks/products.
   - [ ] Split-screen columns align symmetrically with crisp gutters.
3. **Final Artifact & Cover Verification**:
   - Export standalone Frame 0 cover (`out/<brand>-cover.jpg`, `1080×1920`) and embed it into the final MP4 (`-disposition:v:1 attached_pic -movflags +faststart`).
   - Confirm output MP4 via `ffprobe` (`1080×1920` `h264`, target duration, `aac` audio stream, and `mjpeg` `disposition:attached_pic=1` cover stream).
   - Run `hyperframes audio <out.mp4> --json` to verify measured loudness/peaks (and explicitly note in `REVIEW.md` that audio was measured programmatically, not heard).
   - Decode Frame 0 + key frames from the rendered MP4 via `ffmpeg` and inspect via `read_file`.
