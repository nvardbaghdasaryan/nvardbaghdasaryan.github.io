# QA & Accessibility Report: Wave 1c

- Branch: `feature/wave-1c` (uncommitted working tree, compared with `git diff main`)
- Tasks: P4-04, P4-05, P4-06, P4-38
- Date: 2026-12-20
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol by a small Python client. This gave computed styles, focus and hover states, screenshots, `Log`/`Audits`/`Network` events, `DOMSnapshot`, and emulation of `prefers-reduced-motion`, device scale and disabled scripts.
  - A Python PNG decoder that reads pixels from the screenshots.
  - A WCAG contrast script.
  - A threaded local HTTP server on port 8817 with a listen backlog of 128.
  - The P4-38 fixture harness.
  - Lighthouse was not run because it is not approved.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-1c/` (scripts, layout dumps, screenshots in `shots/`). A copy of `site/` was served from there. The throwaway demo page `qa-demo.html` exists only in that copy. No repo source files were modified, and the server and browsers were stopped at the end.

## Verdicts

| Task | Verdict | Summary |
|---|---|---|
| P4-04 Base styles | **PASS** | Focus ring is 2px signal with a 3px offset on every focusable element. The skip link becomes visible (155×44) and moves focus to `main`. Prose links are underlined with a 0.2em offset. Heading scale matches §4.3 and prose is capped at exactly 65ch. No horizontal scroll at 320 px, at 200% zoom, or with text-only enlargement to 200% (two methods). The carried-over P4-03 AC4 and P4-20 AC4 re-tests now pass. |
| P4-05 Layout primitives | **PASS** | No horizontal overflow at 320 through 1920 px, under any zoom mode. The container caps at 1152 px and is centered. Even sections get `--color-surface`. Grid columns are 1, then 2 at 48em, then 3 at 64em. |
| P4-06 Shared components | **PASS** | Measured on a rendered demo: all text pairs match §4.2. Every button is at least 44×44, including a 1-character button. The focus ring sits outside the primary button with a 3px gap, at 10.5:1 against the pixels next to it. Hover states work. Under reduced motion, transitions are `all 0s` and states change instantly. |
| P4-38 Guard follow-ups | **PASS** | The real tree gives `RESULT: PASS`, exit 0. The harness gives 49/49 on new fixtures (the original 44 plus 5 added during review) and 66/66 on regression fixtures in two consecutive clean runs. See note N1 about one transient mismatch. |

Wave verdict: **PASS**. No blocking defects were found. The request-count budget is still over the hard cap (16 against 15), which was already logged as O1 in wave 1b. The other observations are for the Architect and PM.

## Carried-over re-tests from wave 1b

Method: a fresh Chrome profile with the cache disabled. Each load waited 8 s, which is longer than Chrome's "preloaded but not used" window. The run was repeated 3 times. `Log`, `Runtime`, `Audits` and `Network` events were captured.

| Check | Result |
|---|---|
| P4-03 AC4: no "preloaded but not used" warnings | **PASS**. 0 log entries in 3 runs. `document.fonts` reports `Space Grotesk loaded` and `Inter loaded`, and `h1` computes to Space Grotesk. |
| P4-03 AC4: exactly one request per font | **PASS**. Server log over 3 runs shows 3 GETs per woff2 file, so 1 per load. Both are initiated by the parser preload and the `@font-face` reuses them. |
| P4-20 AC4: 0 console errors, 0 CSP violations, 0 exceptions (Chrome) | **PASS**. 0 `Log.entryAdded`, 0 `consoleAPICalled`, 0 `exceptionThrown`, 0 `Audits` issues. |
| Third-party requests | 0. All 16 requests go to `127.0.0.1:8817`. |

Note: the first two attempts used plain `python3 -m http.server` (Python 3.9, listen backlog 5). Chrome got `ERR_CONNECTION_RESET` / `ERR_SOCKET_NOT_CONNECTED` on random assets. This is a limit of the test server, not a site defect. It went away with a threaded server and a backlog of 128, and all later runs were clean.

## Request count and budgets (R22)

| Metric | Measured | Target / cap | Result |
|---|---|---|---|
| Requests (first load) | **16**: HTML, 2 fonts, 6 CSS, `main.js`, 5 modules, `/favicon.ico` | ≤ 12 / 15 | **Over the cap by 1.** Unchanged from wave 1b (O1). Wave 1c adds no requests. |
| CSS total (uncompressed) | 16,040 B | ≤ 20 KB / 30 KB | PASS. This leaves about 4 KB of headroom for the remaining section and component tasks, so watch it. |
| HTML + JS | 7,447 B (HTML 5,746 + JS 1,701) | ≤ 45 KB, ≤ 8 KB | PASS |
| Fonts + favicon | 71,213 B | fonts ≤ 110 KB | PASS |
| Total first load (uncompressed) | about 94.7 KB | ≤ 200 KB | PASS |

## Test matrix

### P4-04: base styles

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Read `@font-face` rules | 2 rules (Space Grotesk, Inter), `font-weight: 300 700`, `font-display: optional`, Fontsource Latin `unicode-range`, `src` = `../fonts/*.woff2` (the same files as the preloads) | PASS |
| AC2 | `body` computed at 320 / 1440 | bg `rgb(11,13,18)`, text `rgb(242,244,248)`, Inter, 16 / 17 px, line-height 1.6 | PASS |
| AC2 | `h1`/`h2`/`h3` computed at 320 → 1440 | h1 36.48 → 72 px, 700, lh 1.1, -0.02em, Space Grotesk; h2 30 → 44 px, 600, lh 1.1; h3 20.16 → 28 px, 600, lh 1.3 (§4.3 clamps) | PASS |
| AC2 | Prose measure | `p` max-width = 65ch (656.09 px at 320, 697.1 px at 1440; matches a 65-zero probe to within 0.02 px). Rendered width at 1440 is 697.1 px. | PASS |
| AC3 | Tab through the index and the demo | Skip link, prose link, primary `<a>`, ghost `<a>`, primary `<button>`, ghost link in a card: all `:focus-visible`, `solid 2px rgb(79,216,235)`, offset `3px` | PASS |
| AC3 | Ring visible on the primary button (pixel scan of the screenshot, middle row) | x 91–92 = signal (2px ring); x 93–95 = dark gap with glow tint `(23,22,37)`; button fill starts at x 96. Ring against the gap is 10.49:1 and against the outer pixel 10.67:1. The ring never touches the accent-strong fill (1.21:1 if it did). | PASS |
| AC3 | `outline: none` / `outline: 0` anywhere in CSS | none | PASS |
| AC4 | Prose link | `underline`, offset 3.2 px at a 16 px font (0.2em), thickness `from-font`, accent 7.06:1 on bg / 6.64:1 on surface; hover = accent-strong 9.45:1 | PASS |
| AC5 | `html` / `[id]` | `scroll-padding-top: 64px`; `#about` `scroll-margin-top: 80px`; no `scroll-behavior` in `base.css` (computed `auto`) | PASS (see O3) |
| AC6 | Skip link when not focused | 1×1 px, `clip-path: inset(50%)`, `position: fixed`, present in the DOM snapshot text | PASS |
| AC6 | Skip link when focused (1280 and 320) | at (8, 8), 155.5×44 (148.2×44 at 320), on-accent on accent 7.06:1, z-index 1000, ring visible (`shots/skip-focus-320.png`) | PASS |
| AC6 | Enter on the skip link | `location.hash = #main` and `document.activeElement = main` (tabindex -1) | PASS |
| AC7 | Utilities | Only `.u-visually-hidden` and `.u-nowrap`; `!important` appears only on `base.css:195-203` (inside `.u-visually-hidden`) | PASS |
| AC8 | `::selection` | `background-color: var(--color-accent); color: var(--color-on-accent)` at 7.06:1 | PASS |
| AC9 | grep of `base.css` | no raw hex, no `transition`/`animation`, no component classes | PASS |
| AC10 | 320 px | `scrollWidth` 320 = `clientWidth` on the index and the demo; 0 elements past the viewport; 0 clipped elements | PASS |
| AC10 | 200% browser zoom (a 640 px window at 200% = 320 CSS px at DPR 2) | no horizontal scroll, 0 overflowing, 0 clipped | PASS |
| AC10 | Text-only 200%, method A: Chrome "Font size" preference `default_font_size` 16 → 32, set in the profile `Preferences` before launch (this is the closest Chrome gets to text-only zoom) | root 32 px, body 32 px, `em` media queries scale with it (grids stay 1-up until 1536 px). No horizontal scroll at any of the 8 widths. 0 clipped. | PASS |
| AC10 | Text-only 200%, method B: `html { font-size: 200% }` through the CSSOM | same, no horizontal scroll at 320 to 1920, 0 clipped | PASS |
| AC10 | Readability at text 200% and 320 px | h1 is 72 px, so "Baghdasaryan" breaks mid-word over 3 lines (`overflow-wrap: break-word`). Nothing is clipped or hidden (`shots/demo-fontpref-320.png`). | PASS (see O4) |

### P4-05: layout primitives

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | `.container` at 320 / 768 / 1024 / 1280 / 1440 / 1920 | width 320 / 768 / 1024 / 1152 / 1152 / 1152; `max-width: 1152px`; padding 16 / 30.72 / 32 / 32 px (`--gutter`); left offset 0 / 0 / 0 / 64 / 144 / 384 (centered) | PASS |
| AC2 | `.section` padding | 64 → 128 px (`--section-pad` clamp) | PASS |
| AC2 | Alternating backgrounds on `index.html` | `about`, `experience`, `ai`, `how-built` = `rgb(18,21,28)` (surface); `expertise`, `projects`, `services`, `contact` are transparent; the hero is `<section>` #1, so the even/odd count is as the comment describes | PASS |
| AC3 | `.section__label` / `.section__num` | ui-monospace, 13 px, uppercase, letter-spacing 1.04 px (0.08em), muted (9.02:1 on bg, 8.48:1 on surface); num is accent (7.06 / 6.64) | PASS |
| AC4 | `.grid`, `.grid--2`, `.grid--3` columns (demo) at 320 / 375 / 768 / 1024 / 1280 / 1440 / 1920 | g1: 1 at all widths; g2: 1, 1, 2, 2, 2, 2, 2; g3: 1, 1, 2, 3, 3, 3, 3. Gap 16 → 24 px (`--grid-gap`). Queries are `48em`/`64em`. | PASS |
| AC5 | Overflow at 320, 375, 768, 1024, 1280, 1440, 1920 (index and demo) | `scrollWidth == clientWidth` everywhere, 0 elements past the edge, including a 76-character unbroken word in prose and a long chip | PASS |
| Scope | `git diff main -U0` | Insertions only, inside `block:primitives` (`layout.css` @@ -7,0 +8,61) | PASS |

### P4-06: shared components (rendered demo, AC6)

The demo is `qa-demo.html` in the scratch copy. It uses the real CSS files and the same CSP, and contains a primary `<a>`, a ghost `<a>`, a primary `<button>`, cards in `.grid--3`, a ghost link inside a card, and `ul.chip-list` with 5 chips. Contrast was measured from the computed colors of the rendered elements and from the background pixels sampled in the screenshots.

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | `.button--primary` at rest | bg `rgb(157,140,255)`, text `rgb(11,13,18)` = 7.06:1, radius 10px, 169.5×44 | PASS |
| AC1 | Hover and focus (after settling) | bg `rgb(183,170,255)` = 9.45:1, `box-shadow` = `--shadow-glow` (1px accent 0.45 + 8/32 glow) | PASS |
| AC1/2 | 44×44 targets | primary 169.5×44, ghost 154×44, `<button>` "Btn" 77.6×44, injected 1-character "X" button 62.2×44, ghost `<button>` in a card 44 tall | PASS |
| AC2 | `.button--ghost` | transparent fill, 1px `rgb(169,177,193)` border (9.02:1 on bg, 8.48 on surface, 7.74 on surface-2), text 17.65 / 16.59 / 15.15; hover fill surface-2, text 15.15:1 | PASS |
| AC3 | `.card` | bg surface-2, 1px border `rgb(38,43,54)`, radius 16px, `--shadow-1`; hover / focus-within → `--shadow-2`; `.card__title` 20.16 → 28 px, lh 1.3, 15.15:1 | PASS |
| AC4 | `.chip` | bg `rgb(28,28,46)`, text `--color-text` 15.20:1, 14 px, radius 6px. At 320 the 5 chips wrap to 4 rows inside the card, with no overflow. A 45-character chip wraps (`overflow-wrap: anywhere`). | PASS (see O2) |
| AC5 | Transitions with no reduce preference | `.button`/`.card`: `color, background-color, box-shadow 0.15s`; chip has none. 0 ms after hover the bg is mid-transition `rgb(168,153,255)`. | PASS |
| AC5 | `prefers-reduced-motion: reduce` (emulated, `matchMedia` true) | `.button`/`.card` transition `all 0s`; 0 ms after hover the bg is already `rgb(183,170,255)` (instant). Focus ring is the same. | PASS |
| AC6 | All rendered text pairs against §4.2 | on-accent/accent 7.06, on-accent/accent-strong 9.45, text/bg 17.65, text/surface 16.59, text/surface-2 15.15, text/tint 15.20, muted/bg 9.02, muted/surface 8.48, accent/bg 7.06, accent/surface 6.64. All equal §4.2 and all are ≥ 4.5:1. | PASS |
| AC6 | Focus ring against neighbouring colors | bg 11.43, surface 10.75, surface-2 9.81 (button inside a card), measured gap pixel 10.49. All ≥ 3:1. | PASS |
| Scope | `git diff main -U0` | Insertions only, inside `block:button-card-chip` and `block:hover`; no transitions in `components.css` | PASS |

### P4-38: guard follow-ups

| AC | Test | Result |
|---|---|---|
| AC10 | `bash .github/scripts/pr-checks.sh .` on the real tree (script sha256 `e71cb57c…dd810d`, mtime 00:34:09) | 6 sections OK, `RESULT: PASS`, exit 0. The section 5 message names the `OFL.txt` exemption. |
| AC1–AC7 | `p438-harness.sh` with `p438-cases.txt` | **49/49 OK**, 0 mismatches. 44 were run before the 00:34 update and again after it. The 5 new cases are M1a–M1d and M1A: a file name with a newline that contains `.png`/`.woff2`, an upper-case `.PNG` that is allowed, and `UPPER.HTML`, which is blocked. Spot check: the B4a fixture ends in `\0`, as specified. |
| AC9 | Same harness with `p437-regress.txt` (P4-34 + P4-37 + wave 1b sec table) | **66/66 OK** in two consecutive runs. One earlier run showed 65/66 (see N1). |
| AC8 | Message on line 137 | "site/ does not exist yet: checks 2-6 skipped" matches sections 1–6 | PASS |
| AC11 | `grep -E '[0-9]{7,}'` | 0 matches | PASS |
| AC12 | Tools and workflow | only bash, git, grep, sed, tr, find (`npm` appears only in the header comment "No npm"); `git diff main -- .github/workflows/` is empty | PASS |

### Cross-cutting checks

| Test | Result |
|---|---|
| JS off (`Emulation.setScriptExecutionDisabled`) | All content renders: the DOM snapshot text runs are the skip link, the h1, and all 8 section labels and h2s. 0 hidden or zero-opacity nodes in the content. Screenshots: `shots/index-js-off-320.png`, `shots/index-js-off-1280.png`. |
| Keyboard order (index) | Skip link, then (no other focusables yet). After skip, focus is on `main`. No traps. |
| Landmarks / headings (index) | `main` with one `h1` and 8 `h2`s in order. The `header` and `footer` regions are empty until P4-07 and P4-08. |

## Defects

None that block the wave.

## Observations (non-blocking)

- **O1 (Medium, Architect/PM, carried over): request count is 16 against a hard cap of 15 (R22).** Wave 1c does not change it. To reproduce, serve `site/`, load `/`, and count the GETs: 16. This needs an Architect decision (revise the budget, or merge or `modulepreload` the 5 JS modules) before the release Lighthouse run. P4-27 icons could add more.
- **O2 (Medium, Architect, design token): chips are not visible as shapes inside cards.** `--color-accent-tint` `#1C1C2E` against the card's `--color-surface-2` `#1A1E27` is 1.00:1, and 1.09:1 against surface. §3.3 puts the Expertise chips inside cards, so they will read as plain bold text with no pill (see `shots/bp-focus-motion.png`, card 1). Chips are not interactive, so WCAG 1.4.11 does not apply and text contrast is 15.2:1. This is not a P4-06 defect because the code follows AC4. Suggest a 1px `--color-border-strong` border on `.chip`, or a lighter tint, before P4-11 builds Expertise.
- **O3 (Low, Architect, spec): fragment targets land 144 px below the top, not 80.** `scroll-padding-top: 64px` on `html` and `scroll-margin-top: 80px` on `[id]` add up. Steps: viewport 320×400, load `index.html#experience`, and `#experience` top = 143.8 px. Focus is never hidden (2.4.11 is still met), but there is an 80 px empty band under the future sticky header. P4-04 does what AC5 asks. The spec should use one mechanism, for example `scroll-margin-top: var(--space-4)` with the padding kept.
- **O4 (Info): at text-only 200% on a 320 px screen, the h1 name breaks inside the word "Baghdasaryan".** This is allowed by 1.4.4 and 1.4.10 (no loss of content, no horizontal scroll). The P4-09 hero owner may want a smaller fluid h1 minimum, or `hyphens: manual`, if Nvard dislikes the break.
- **O5 (Info):** after the skip link is used, `main` (tabindex -1) shows a `:focus-visible` outline, but `main` spans the full viewport width, so the ring falls off-screen and is not seen. This is harmless and gives no clutter.

## Test-environment notes

- **N1: one transient harness mismatch (not a defect).** The first regression run reported `R7c exp=1 got=2`. Exit 2 in `pr-checks.sh` only comes from the `cd` guard. That run overlapped with an update to `pr-checks.sh` (mtime 00:34:09) and `p438-cases.txt` (00:34:21) made by another agent during review. The harness fixture directory `scratchpad/p438-fixtures/` is also shared with the other reviewers. Running R7c on its own 5 times gave exit 1 each time, and two full runs gave 66/66. All P4-38 results above are from the current script version (sha256 `e71cb57c494ced92f40e2a767d41569af8ae9de1144effd9ea8ec637c9dd810d`). If the script changes again before the merge, re-run both harness files.
- Firefox and Safari were not tested (none available headless here). The P4-20 AC4 check in those browsers is still open for the sprint review, as in wave 1b.
