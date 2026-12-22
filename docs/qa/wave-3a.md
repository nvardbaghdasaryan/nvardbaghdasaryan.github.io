# QA & Accessibility Report: Wave 3a

- Branch: `feature/wave-3a`. The changes are uncommitted in the working tree and were compared with `main` at `4c1222b`.
- Tasks: P4-21, P4-22, P4-23, P4-24, P4-25, P4-26, P4-29, P4-41
- Date: 2026-12-22
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol with the Python client from earlier waves. It gave computed styles, real `Tab`, `Enter`, `Space` and `Escape` key events, mouse and wheel events, screenshots, `Log`/`Audits`/`Network` events, the accessibility tree, `prefers-reduced-motion` emulation, disabled scripts, `Animation.setPlaybackRate` (10%) and a `PerformanceObserver` for CLS.
  - A Python PNG decoder for pixel reads and a WCAG contrast function.
  - A frozen copy of the working-tree `site/`, served on port 9101. A copy of `main` (`git archive main site`) on port 9102 was used only for the byte comparison. Chrome's debugging port was 9510. Ports 8640 and 8765 were not used. Both servers and every browser were stopped at the end.
  - The repo's guard script `.github/scripts/pr-checks.sh`, run on the working tree. Result: PASS.
  - Lighthouse, the axe extension and the W3C validator were not run, because they are not approved (RAID I3). VoiceOver was not run (see P4-21 AC9). Nothing was sent to outside services, nothing was downloaded, and no external link was opened.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-3a/`. The scripts are `t1.py` to `t10.py`, the output is in `t*.out` and the screenshots are in `shots/`.
- This report is the only repo file I changed. Nothing was committed.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-21 Mobile menu | **PASS** | The toggle's accessibility-tree entry is button, name "Menu", `expanded` false/true, `controls` → `site-nav-menu`. Click, Enter and Space toggle it. Escape closes it and returns focus to the toggle. A click outside or a link click closes it, and the link still navigates. There is no focus trap or scroll lock. Two rows are kept with JS. The panel is limited to 192 px at 568×320. The no-JS row has the fade cue. Focus order is correct at every width. +420 B of 450. AC7 and AC14 are partial, as the PM accepted (RAID I4). |
| P4-22 Active nav | **PASS** | The nav link for every section is marked current, and only one link at a time. The hero and Expertise clear the mark. The Contact pill bar at 1440 is accent-colored, 2 px tall and 1 px clear of the progress line. It behaves the same under reduced motion. Without `IntersectionObserver` the module does nothing and logs nothing. 0 B CSS. |
| P4-23 Scroll reveal | **PASS** | Only elements below the fold become pending (0 visible at load). `#how-built` header has `data-reveal` and reveals over 0.6 s with `--ease-out`. Focus never lands on a hidden element. Deep links and in-page jumps show their content. Reduced motion, JS off and no `IntersectionObserver` hide nothing. CLS was 0 at 5 widths. +250 B of 250. |
| P4-24 Relay animation | **PASS** | At 1024 the relay starts at `idle` and goes `run` → `done` in 1.78 s. At 10% speed no node lit before its step. The run does not replay. With a deep link it is lit at once. Reduced motion and JS off show it lit. The signal goes left to right at ≥ 64em and top to bottom below. +875 B of 900. `relay.js` is 1,320 B (the PM accepted this). |
| P4-25 Copy email | **PASS** | The button shows only when the Clipboard API exists. Enter, Space and click copy the address. The status reads "Email copied" (or "Copy failed"), is polite and atomic, and clears after 3 s. The status fits on one line at 320 px with 0 px height change at 320, 375, 768 and 1440. There are no console errors. |
| P4-26 Scroll progress | **PASS** | The bar fills 0 → 100% with `--gradient-signal`, driven by CSS only. It sits at the bottom of the pinned band, has no `z-index` and is `aria-hidden`. Under reduce there is no bar and no smooth scroll. Anchors land at 80 px ±0.5. Budget: **+446 B vs the 300 B allowance, accepted by Nvard** (2026-12-22). |
| P4-29 OG image | **PASS** | The PNG is 1,200×630 and 36,237 B. The SVG has 0 `<text>` elements. Content sits at least 96 px from every edge. Contrast: name 17.65:1, accent 7.06:1, URL 9.02:1. There is no phone number or email. The 5 tags are in order with absolute https URLs. The page does not load the image (still 16 requests). The og:image:alt wording is **pending Nvard**. |
| P4-41 AI tools | **PASS** | All 8 chips and all 8 list items are present, in order and spelled exactly. At 320 every chip is on one line inside the card. The Expertise and AI cards keep equal heights per row. There is no overflow and 0 B CSS. In the accessibility tree they read as 8 list items. The list wording is **pending Nvard** (AC12). |

**Wave 3a: 8 PASS, 0 FAIL.** There are no Critical, Major or Minor defects. Observations O1 to O3 and cosmetic notes N1 to N4 are at the end.

## Budgets and cross-cutting checks

### CSS (§8.2, `wc -c`)

| File | Before (`main`) | After (branch) | Delta |
|---|---|---|---|
| `tokens.css` | 4,061 | 4,061 | 0 |
| `base.css` | 4,240 | 4,240 | 0 |
| `layout.css` | 5,231 | 5,265 | +34 |
| `components.css` | 10,036 | 10,173 | +137 |
| `sections.css` | 2,384 | 2,384 | 0 |
| `motion.css` | 717 | 2,537 | +1,820 |
| **Total** | **26,669** | **28,660** | **+1,991** |

Deltas per task, measured between the block markers:

| Task | Blocks (delta) | Task delta | Allowance | Result |
|---|---|---|---|---|
| P4-21 | `header-nav` +34, `nav-toggle` +4, `nav` (motion) +382 | **+420** | 450 | Within |
| P4-22 | none | 0 | 0 | Within |
| P4-23 | `reveal` (motion) +250 | **+250** | 250 | Within (exact) |
| P4-24 | `relay` (motion) +919, `relay` (components) −44 | **+875** | 900 | Within |
| P4-25 | none | 0 | 0 | Within |
| P4-26 | `scroll-progress` +177, `scroll` (motion) +269 | **+446** | 300 | Over by 146 B: **accepted by Nvard** (2026-12-22), not a FAIL |
| P4-29 | none | 0 | 0 | Within |
| P4-41 | none | 0 | 0 | Within |

The block deltas add up to the file delta (+1,991). The total of **28,660 B is 12 B under the 28,672 B target** and 2,060 B under the 30,720 B cap.

### Other budgets

| Check | Result | Budget | Status |
|---|---|---|---|
| Requests (fresh load at 1440, cache disabled) | **16**: `index.html`, 2 fonts, 6 CSS, `main.js` + 5 modules, `favicon.svg` | Target ≤ 16, cap 18 | PASS. The new modules were stubs already imported by `main.js`, so there are no new files. `og-image.png` is not requested. |
| Requests at 375/320 (second load) | 15 (favicon cached) | | Info |
| Transfer (first load) | 143,263 B | ≤ 200 KB | PASS |
| Third-party requests / non-200 responses | 0 / 0 | 0 | PASS |
| HTML | 32,155 B (+865) | ≤ 45 KB | PASS |
| JS total (`main.js` + modules) | **8,389 B** | Target ≤ 8 KB, cap 15 KB | **Over the target by 197 B** (if 8 KB = 8,192 B), under the cap. See O1. |
| Console, CSP violations, exceptions, Audits issues | **0** at 1440, 375 and 320, and 0 after a full scroll at 5 widths | 0 | PASS |
| CLS (fresh load, full scroll to the footer, `PerformanceObserver`) | **0** at 1440, 1024, 768, 375 and 320 | 0 | PASS |
| Horizontal overflow | `scrollWidth == clientWidth` at 320, 375, 768, 1024, 1280 and 1440, with JS on, with JS off and under reduce | none | PASS |
| Heading order | No skipped levels in any mode | | PASS |
| PR guard script | PASS | | PASS |

### Mode matrix (whole page)

| Mode | 320 | 768 | 1024 | 1440 |
|---|---|---|---|---|
| JS on, no-preference | toggle + Contact row, 24 reveal pending (0 visible), relay `idle`, bar animates, smooth scroll | same, 23 pending | inline nav, toggle hidden | inline nav |
| JS off | no-JS row with fade mask, Contact outside the list, all content visible, relay lit, copy button hidden | same | no mask | no mask |
| JS on, reduce | menu works with no transition, 0 pending, no `data-relay` (lit, no glow), no bar animation, `scroll-behavior: auto` | same | same | same |

## P4-21 Mobile menu

| AC | Test | Result |
|---|---|---|
| AC1 | 320/375/768 with JS: toggle visible, `.is-enhanced` set, list `display: none`, `aria-expanded="false"`, `aria-controls="site-nav-menu"`; 6 links in the list | PASS |
| AC2 | Enter → `true`, Space → `false`, Space → `true`, click toggles | PASS |
| AC3 | Escape with focus inside the panel (on "Experience") → closed, focus on the toggle | PASS |
| AC4 | Click outside at (160, 500) → closed. A pointer click on "Projects" in the panel → closed, `#projects`, target at 80 px | PASS |
| AC5 | No trap: Tab goes from the 6 links → Contact (panel stays open, Contact is in the header) → "Email me" (panel closes on focusout). No scroll lock: a wheel over the header with the panel open scrolls the page 200 px. The panel never covers the focused element. | PASS |
| AC6 | Panel open at 320, resize to 1100 → toggle hidden, `aria-expanded="false"`, inline list, no `.is-enhanced`. Back to 320 → closed | PASS |
| AC7 | No-preference: `transition: opacity, transform 0.25s` with `@starting-style` (fade in on open). Reduce: `transition: all 0s`, opens instantly | PARTIAL, accepted by the PM (the close is instant) |
| AC9 | Accessibility tree (Chrome): role **button**, name **"Menu"**, `expanded: false` → `true` after Enter, `controls: site-nav-menu`, focusable. VoiceOver was not run. Chrome's tree gives the role, name and state that VoiceOver announces ("Menu, button, collapsed/expanded"). A VoiceOver spot check fits P4-30. | PASS (by accessibility tree) |
| AC10 | `.site-nav__cta` is the last child of `nav`, outside the `ul`. The list has 6 links. `.site-nav a[href^="#"]` gives 7 | PASS |
| AC11 | Scrolled to 1500 at 320/375/768: header top −64, bottom 64, height 128 | PASS |
| AC12 | 320: toggle 44×44 at x 16, Contact 87.6×44 at x 216–304, both inside the viewport, list takes no space | PASS |
| AC13 | Open panel: `position: absolute`, `top: 128px` (100%), `inset-inline: 0`, `overflow-y: auto`, `overscroll-behavior: contain`, `z-index: auto`. At 568×320, at the top and at scroll 1500: **192 px** tall with a 324 px scroll height. Tab reaches all 6 links. The panel scrolls itself (scrollTop 0 → 21 → 133). The focused link is always inside, at least 9 px clear of the panel edge, so the ring is not clipped (`shots/menu-landscape.png`). The page scrolls behind the panel. | PASS |
| AC14 | No-JS at 320/375: nav grid `minmax(0,1fr) auto` (188/96 px at 320), mask `linear-gradient(to left, transparent, black 32px)`, `padding-inline-end` and `scroll-padding-inline-end` 32 px. Scrolled to the end, the last link's right edge is at 180 = the fade start (fully clear). With Tab, Chrome does not always scroll a partly visible link clear of the fade. At 320, "How it's built" stays partly under the fade and the list edge (`shots/nojs-320-lastlink.png`), so 2.4.11 AA is met and 2.4.12 AAA is not. No mask with `.is-enhanced` or at ≥ 64em. | PARTIAL, accepted by the PM (RAID I4) |
| AC15 | Focus order: skip → brand → toggle → Contact (JS, closed) at 320/768; skip → brand → 6 links → Contact at 1024/1440 and with JS off at 320–1024. The focus ring is a 2 px solid signal ring and `:focus-visible` everywhere. The Contact pill bar and the link underline are in the P4-22 section below. M-07.1 at 320/768: scrolled 1500, toggle → Shift+Tab → the brand is fully visible (header top 0) → Tab → header back to −64. Anchors land at 79.5–80.5 px at 320/768/1024/1440. | PASS |
| AC16 | Code Review's check. From reading the diff: no `innerHTML`, `eval` or `preventDefault` | Code Review |
| AC17 | +420 B ≤ 450 | PASS |

Contrast in the open panel: text on surface-2 15.15:1, muted links 7.74:1, current-link bar 6.06:1, focus ring 9.81:1.

**Safari and the new CSS (from documentation; nothing was downloaded or run in Safari):**
- Unprefixed `mask-image` is supported from Safari 15.4 (March 2022). Before that only `-webkit-mask-image` works. On Safari 15.3 or older the fade cue is simply missing. The row still scrolls, Contact stays visible and nothing is hidden, so this degrades safely. It conflicts with no evergreen-browser assumption (architecture AA-1), so I do **not** recommend adding the `-webkit-` prefix.
- `@starting-style` is supported from Safari 17.5 (May 2024). Older Safari ignores the at-rule, so the panel appears without the fade. That matches the reduced-motion behavior and is not a defect.
- These features need the same Safari 15.4 baseline: `100dvh` (panel max height) and `:has()` (the M-07.1 pin, with a `:focus-within` fallback already in place). `animation-timeline: scroll()` (P4-26) is guarded by `@supports`. Safari only recently added it, and Firefox still lacks it by default. Without support the bar stays at `scale: 0 1`, which is invisible (P4-26 AC3).
- **Not a concern for this wave.** A real-Safari check of the fade and the panel fits P4-30/P4-31.

## P4-22 Active section highlight

| AC | Test | Result |
|---|---|---|
| AC1 | Each section scrolled across the middle (1440 and 375): About, Experience, Projects, AI, Work with me, How it's built and Contact each marked alone, `aria-current="true"`. The page bottom keeps Contact | PASS |
| AC2 | Hero (top, and back at the top again): no link current | PASS |
| AC3 | `IntersectionObserver` deleted before load: 0 `aria-current`, 0 log entries, 0 exceptions | PASS |
| AC4 | Expertise in the middle: no link current, no error | PASS |
| AC5 | Reduce: Projects is marked the same way | PASS |
| AC6 | List link: text `#F2F4F8` (brighter than muted) plus a 2 px accent bar. **Contact pill at 1440:** `::after` content `""`, `bottom: -8px`, height 2 px, `#9D8CFF`. In pixels the bar is at rows 59–60, there is 1 px of background at row 61, and the scroll-progress line is at rows 62–63 (`shots/contact-current-1440.png`). The bar is visible and is not merged into the progress line. Accent on bg 7.06:1 | PASS (see N1) |

## P4-23 Scroll reveal

| AC | Test | Result |
|---|---|---|
| AC1 | Load at 320: 24 of 24 `[data-reveal]` pending, 0 of them inside the viewport. At 1440: 23 pending, 0 visible | PASS |
| AC2 | `#how-built` header on scroll: `.is-revealed`, animation `reveal` 0.6 s `cubic-bezier(0.2,0.8,0.2,1)` (opacity 0.72 mid-run), opacity 1 afterwards. Keyframe instead of a transition: accepted by the PM | PASS |
| AC3 | Reduce: 0 pending | PASS |
| AC4 | JS off: 0 pending. No `IntersectionObserver`: 0 pending | PASS |
| AC5 | The rules are inside `@media (prefers-reduced-motion: no-preference)` and animate only opacity and transform. There is no stagger | PASS |
| AC6 | Deep link `/#contact`: header revealed, opacity 1. Nav jump to `#services`: the 3 visible blocks are revealed, opacity 1. Real-focus test: Tab into a link in a pending card → class removed at once, opacity 1. 60 Tab stops through the page: 0 stops on a pending or opacity-0 element | PASS |
| AC7 | CLS 0 at 5 widths after a full scroll | PASS |
| AC8 | `#how-built .section__header` has `data-reveal`, and the relay list does not | PASS |

## P4-24 Agent Relay animation

| AC | Test | Result |
|---|---|---|
| AC1 | 1024, load at the top: `data-relay="idle"`. Idle look: border `#3A4150`, box-shadow at zero/transparent, gate muted | PASS |
| AC2 | **Run at 1024, 10% speed, sampled every 0.9 s:** nodes light one after another (border → accent, glow, gate → signal). The connector goes from the grey border to the transparent border over the gradient. Full speed: `run` at 2,228 ms, `done` at 4,008 ms = **1.78 s** (8 × 220 ms). The gate ticks within its node's step instead of after it (partial, accepted by the PM). | PASS |
| AC3 | `done` after the last `animationend`. Scrolling away and back: still `done`, no replay | PASS |
| AC4 | Deep link `#how-built` at 1024 and 375: no `idle` applied, lit at once | PASS |
| AC5 | Reduce: no attribute, all lit (accent border, gate signal, no glow; accepted by the PM). JS off: all lit with glow and gradient connectors. No `IntersectionObserver`: no attribute | PASS |
| AC6 | Inside no-preference. The keyframe animates `border-color` (accepted by the PM), `box-shadow` and `color`. Delays use `:nth-child()`. One step per node, played once, so nothing flashes more than 3 times a second | PASS |
| AC7 | ≥ 64em left to right; at 375 top to bottom (node 0 → 1 → 2 at 10% speed) | PASS |
| AC8 | The list text does not change and there is no live region | PASS |
| AC9 | `relay.js` 1,320 B (the PM accepted this). Motion CSS: see the budget table | PASS |
| AC10 | The `components.css` block has no `li` type selector and no unscoped `[data-relay]` | PASS |
| AC11 | At 10% speed no node was lit before its step. The not-yet-reached nodes kept `#3A4150` | PASS |

**Relay at 1024:** all 8 nodes are 184 px tall with no internal overflow (`shots/relay-1024-mid.png`, `relay-1024-done.png`, `relay-1024-reduce.png`). The long-label wrap (old QA N2) is unchanged and stays routed to P4-30.

## P4-25 Copy email

| AC | Test | Result |
|---|---|---|
| AC1 | With the Clipboard API: `hidden` removed, visible. With `navigator.clipboard` undefined: stays hidden, no errors | PASS |
| AC2 | Enter (at 320/375/768/1440) and Space: the clipboard reads the address from the link. The status reads "Email copied" | PASS |
| AC3 | Cleared after 3 s. Space pressed twice: `Email copied` → empty → `Email copied` → empty (repeat is re-announced) | PASS |
| AC4 | `clipboard-write` denied: "Copy failed", 0 console entries | PASS |
| AC5 | Button 136–141×44 px, focus ring 2 px solid and `:focus-visible`. Status widths: "Email copied" 96–102 px, "Copy failed" 86–91 px, one line, 26–27 px tall. `#contact` height is unchanged with either message at 320 (561), 375 (495), 768 (531) and 1440 (625) | PASS |
| AC6 | Accessibility tree: role `status`, live `polite`, atomic `true`. One text change per activation. Screen reader not run | PASS (by accessibility tree) |
| AC7 | JS off: button `hidden` and `visibility: hidden`, address visible | PASS |
| AC8 | Code Review's check. From the diff, the status is set with `textContent` only | Code Review |

## P4-26 Scroll progress and smooth scrolling

| AC | Test | Result |
|---|---|---|
| AC1 | `<div class="scroll-progress" aria-hidden="true">` in the slot. It is ignored in the accessibility tree | PASS |
| AC2 | Width at 0 / 25 / 50 / 100% scroll: 0 / 360 / 720 / 1440 px at 1440, and 0 / 94 / 188 / 375 at 375. `--gradient-signal`, `animation-timeline: scroll()` inside `@supports`, no JS | PASS |
| AC3 | Without support the bar stays `scale: 0 1` (invisible). Checked by reading the code, since Firefox was not available | PASS (code) |
| AC4 | Reduce: `animation: none`, `scroll-behavior: auto`, no line visible (`shots/whatiuse-320.png`) | PASS |
| AC5 | Smooth scrolling is on. Anchors land at 79.5–80.5 px at 4 widths. This task adds no scroll-padding | PASS |
| AC6 | 2 px tall (`--space-1 / 2`), bottom 2 px of the header: rows 62–63 at 1440 and 126–127 at mobile before scrolling, then 62–63 in the pinned band. `z-index: auto`. CLS 0. It does not touch the Contact pill or its focus ring (the pill ends at 54) | PASS |
| Budget | +446 B vs 300 B, **accepted by Nvard** (2026-12-22) | Accepted |

## P4-29 Open Graph image

| AC | Test | Result |
|---|---|---|
| AC1 | `design/og-image.svg` is 1200×630 (the render matches the layout: monogram tile with gradient border and dot, name, two-line headline with the accent line, address, bottom gradient bar). The address is in Inter, not mono (accepted by the PM) | PASS |
| AC2 | The SVG has 0 `<text>` elements, so the text is outlined | PASS |
| AC3 | `og-image.png` is **1,200×630** (IHDR), 8-bit palette, **36,237 B** < 150 KB | PASS |
| AC4 | Contrast on `#0B0D12`: name and headline 17.65:1, accent line 7.06:1, address 9.02:1. The content box is x 96–1017, y 192–431, so it is at least 96 px from every edge (≥ 60). Only the decorative bar sits at the bottom edge (rows 624–629). There is no phone number or email | PASS |
| AC5 | Share debugger after release | Deferred to P4-36 |
| AC6 | 5 tags in §10.1 order: `og:image`, `og:image:width` 1200, `og:image:height` 630, `og:image:alt`, `twitter:image`. All use absolute `https://nvardbaghdasaryan.github.io/assets/img/og-image.png`. The placeholder comment is removed. The width and height tags match the PNG. | PASS |

**og:image:alt:** "NB monogram beside the name Nvard Baghdasaryan and the headline Technical Program Manager & Applied AI Solution Builder". It describes the card and makes no claim beyond the headline (E0, E33). The wording is **pending Nvard**.

## P4-41 AI build tools

| AC | Test | Result |
|---|---|---|
| AC1 | Chips in order: Copilot Studio, Copilot-based agents, Make.com, Claude Code, n8n, Lovable, converge.ai, OpenCode | PASS |
| AC3 | "What I use": 4 existing items unchanged, then n8n, Lovable, converge.ai, OpenCode | PASS |
| AC4 | Page grep: only the exact spellings appear (no N8N, Loveable, Converge.ai or Open Code) | PASS |
| AC6 | "Workflow automation with n8n and Make.com" is unchanged | PASS |
| AC7 | 0 B CSS | PASS |
| AC8 | **At 320:** every chip is 28 px tall on one line and fits inside the card (widest is "Copilot-based agents" at 170 px). Wrapped as 1 / 1 / 2 / 2 / 2 per line (`shots/tools-chips-320.png`). The same holds at 375, 768, 1024, 1280 and 1440. Equal heights per row: 768 → 447/447 (third card alone, as before), 1024 → 522 ×3, 1280/1440 → 452 ×3 | PASS |
| AC9 | ≥ 64em: side by side, equal heights 431 (1024) and 397 (1280/1440). Visual judgement: balanced, and neither card looks empty or overfull (`shots/ai-1440-js1.png`). Below 64em stacked: 320 → 472 / 515, 768 → 363 / 266. **At 320** the "What I use" list is readable, with one item per line and the long Copilot item wrapping inside (`shots/whatiuse-320.png`). No overflow | PASS |
| AC10 | JS off and reduce: all 8 chips and 8 items visible. No new `data-reveal` | PASS |
| AC11 | Accessibility tree: each `ul` is `list` with 8 `listitem`s in DOM order. The W3C validator is not approved, so it was not run. A screen reader was not run | PASS (tree only) |
| AC2, AC5, AC12 | The evidence comment cites E34 (from the diff). The content audit is Code Review's. The wording is **pending Nvard** at the Sprint 3 review | Pending Nvard |

## Defects

None. There are no Critical, Major or Minor defects.

## Observations for the PM

- **O1, JS target (cross-task):** JS is now 8,389 B, which is over the 8 KB target by 197 B (if 8 KB = 8,192 B) and well under the 15 KB cap. `relay.js` (+320 B over "about 1 KB", accepted) and `copy-email.js` (1,892 B) are the largest. Suggest a note in RAID R30 or P4-32. This is not a task FAIL.
- **O2, CSS headroom:** 12 B are left under the 28,672 B target before waves 3b and 3c (P4-30 alignment fix ~70 B). P4-32 trimming is likely needed.
- **O3, VoiceOver/Safari not run:** P4-21 AC9 and P4-25 AC6 were verified in Chrome's accessibility tree only. A real VoiceOver and Safari pass (mask fade, panel, announcements) fits P4-30/P4-31.

## Cosmetic notes

- **N1:** At 1440, with Contact current and the page fully scrolled, the 2 px accent bar under the pill sits 1 px above the 2 px progress line. They are distinguishable (violet vs cyan at that x, with a 1 px gap) but close together.
- **N2:** The idle relay border `#3A4150` on the page background is 1.9:1. It is a short, decorative pre-run state, and the node text stays readable (muted). The borders are not needed to understand the content, so 1.4.11 is not engaged.
- **N3:** The no-JS fade cue partial (AC14, RAID I4) is visible at 320 for "How it's built" (`shots/nojs-320-lastlink.png`). It is already routed to P4-30.
- **N4:** With the page scrolled, moving focus into the header still jumps the page (RAID I4, already on `main`). It was not caused by this wave and is routed to P4-30.
