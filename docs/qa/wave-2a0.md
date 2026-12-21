# QA & Accessibility Report: Wave 2a0

- Branch: `feature/wave-2a0` (uncommitted CSS changes in the working tree, compared with `main`)
- Task: P4-39 (Sprint 1 CSS cleanup: tokens, one scroll offset, chip border, comment trim)
- Date: 2026-12-21
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol by a small Python client (the wave 1d client). It gave computed styles, real `Tab`/`Shift+Tab`/`Enter` key events, mouse hover, screenshots, `Log`/`Audits`/`Network` events, emulation of `prefers-reduced-motion`, and disabled scripts.
  - A Python PNG decoder for pixel reads, and a WCAG contrast function.
  - Two local servers on ports 8831 (`before`) and 8832 (`after`). Lighthouse was not run (not approved).
  - Nothing was sent to external services.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-2a0/`: scripts `t1.py` to `t4.py`, raw output `t2.out`/`t3.out`, and screenshots in `shots/`.
- Two frozen copies were tested:
  - **before** = `git archive main site`
  - **after** = a copy of the working-tree `site/`
  - Only the 6 CSS files differ between them, plus a `.DS_Store` in the working tree (not tracked, no effect). `index.html` and the JS files are byte-identical.
- Scratch-only additions, which were never put in the repo:
  - a 3,000 px spacer `div`, injected at runtime over CDP, so that How-built and Contact can reach the 80 px landing position
  - a chip fixture page `qa-chip.html` inside each frozen copy
- No repo files were changed except this report. Nothing was committed. The servers and browsers were stopped at the end.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-39 Sprint 1 cleanup | **PASS** | **AC6:** every nav link now lands at 79.5 to 80.4 px (it was 143.2 to 144.4 px), at 320, 768 and 1440, with JS on and off, starting from both scrolled and top. **AC10:** all 6 full-page screenshots are pixel-identical before and after (same SHA-1). **AC7:** the chip outline measures 1.87:1. **AC2:** all targets are still 44 px. **AC11:** all keyboard checks pass, including M-07.1 and wave 1d D1. **Console/CSP:** 0 errors. **CSS:** 21,499 B, which is -2,523 B against the target of 22,522 B or less. |

**Wave 2a0: PASS.** There are no defects. Three notes follow, none of which blocks.

## Budgets and cross-cutting checks

| Metric | Before (`main`) | After (branch) | Target / cap | Result |
|---|---|---|---|---|
| `tokens.css` | 3,951 B | 4,061 B (+110) | | |
| `base.css` | 4,607 B | 4,240 B (−367) | | |
| `layout.css` | 6,410 B | 5,231 B (−1,179) | | |
| `components.css` | 7,254 B | 6,606 B (−648) | | |
| `sections.css` | 747 B | 644 B (−103) | | |
| `motion.css` | 1,053 B | 717 B (−336) | | |
| **CSS total** (`wc -c`) | **24,022 B** | **21,499 B (−2,523 B)** | AC9 ≤ 22,522 B (reclaim ≥ 1,500 B) | **PASS** |
| Requests (first load, cache off, 1440) | 16 | 16, all same-origin, 0 third-party | Cap raised at Sprint 1 review (R22, ADR 0008) | Unchanged |
| Console messages, CSP violations, exceptions, Audits issues (1440, JS on, 5 s wait) | 0 / 0 / 0 / 0 | 0 / 0 / 0 / 0 | 0 | **PASS** (AC12) |
| `.github/scripts/pr-checks.sh .` | | exit 0, "All PR guard checks passed" | exit 0 | **PASS** (AC12) |
| Horizontal page overflow | none | `scrollWidth == clientWidth` at 320, 768 and 1440, with JS on and off | none | PASS |

## Test matrix: P4-39

| AC | Test | Measured | Result |
|---|---|---|---|
| AC2 | Target sizes, before and after, at 320/768/1024/1440, JS on and off | The values are **identical before and after**. Brand 175.3–193.9 × 44. The 6 nav links are 37.8–115.7 × 44. Contact pill 87.6 × 44. Toggle (temporarily un-hidden) 44 × 44. Footer links: LinkedIn 55.7×44, GitHub 45.7×44, Email 44×44, Built-by 288×44.8 at 320 and 307.6×44 at 768 and up. Skip link (focused) 148.2–155.5 × 44. | PASS |
| AC2/3/4/5 | Greps (cross-check of the Code Review) | No `scroll-margin` anywhere. The only `outline-offset` is `var(--focus-ring-offset)`. The only `z-index` values are `var(--z-skip-link)` and `var(--z-header)`, which compute to 1000 and 100. Outside `tokens.css`, `1px` appears only in the visually-hidden technique (`base.css` 171–172 and 184–187). | PASS |
| AC6 | Each of the 7 nav links activated with `Enter`, starting at `scrollY` 1500 and at 0, at 320/768/1440, JS on and off (84 activations per copy) | **After:** the target section top is at **79.5–80.4 px** in every case. The pinned band is 0–64 (header rect −64…64 below 64em, 0…64 at 64em and up). The `h2` is at 176.4–233.1, fully visible below the band. **Before:** 143.2–144.4 px. The old partly-stuck header for `#about` at 768 (gap 57) is also gone: it now lands at 79.9 with the band at −64…64. | **PASS** |
| AC6 | Skip link: focused, then `Enter`, starting from 1500 and from 0 | **320 and 768:** `main` lands at **80 px** (`scrollY` 48), and focus moves to `main`. **1024 and 1440:** `main` lands at 64 px with `scrollY` 0, which is as far as the page can go, because `main` starts at document y 64 directly under the header (see N1). Not obscured at any width. | PASS (N1) |
| AC6 | JS off actually off | 0 `.js` resource entries with scripts disabled; 6 with scripts enabled. The landings are identical. | Valid test |
| AC7 | Chip fixture: `article.card > ul.chip-list > li.chip × 6`, at 320 and 1440 | Computed: `border: 1px solid rgb(73,67,119)` (#494377); bg `rgb(28,28,46)` (accent-tint); text `rgb(242,244,248)`; radius 6 px (`--radius-sm`); padding `4px 12px` (unchanged). Hovering changes nothing (border, bg, color and cursor stay the same, cursor `auto`). `tabIndex` −1, so the chip is not focusable. In the pixels the outline shows as a visible pill (`shots/after-chip-320.png`, `after-chip-1440.png`). | PASS |
| AC7 | Outline contrast (pixels) | Edge `(73,67,119)` against the card surface-2 `(26,30,39)` = **1.87:1**. Against the chip fill `(28,28,46)` = **1.87:1**. This matches §4.2: decorative, not a 1.4.11 failure (the chips are not controls, and the text is 15.20:1). Before the change there was no border (1.00:1). | PASS |
| AC10 | Full-page screenshots, 320/768/1440 × JS on/off, scroll 0, each taken on a second load (fonts `loaded`, 2 faces) | All 6 PNGs are **byte-identical before and after**: 320 `c4928fe9eff0`, 768 `fe297b64e078`, 1440 `1c13fd5a55f1`. Page heights are 2368 / 2686 / 3206 in both copies. As expected, there is no chip on the page yet. | **PASS** |
| AC11 | Skip link (320/768/1024, JS on and off; a fresh load, then the first `Tab`) | It is the first focus stop. It sits at (8, 8), is 44 px tall, top-left, and `elementFromPoint` returns the skip link itself, so it is above the header (z 1000 against 100). It is `:focus-visible` with a 2 px `rgb(79,216,235)` ring and a 3 px offset (ring pixel confirmed). `Enter` moves focus to `main`, and the next `Tab` goes to the first focusable element after `main`. | PASS |
| AC11 | Focus ring on every stop (a full `Tab` walk of 16 stops, 4 widths, JS on and off) | Every link and button shows `outline: solid 2px rgb(79,216,235)` with `outline-offset: 3px` and matches `:focus-visible`. No stop is hidden under the pinned band. There are no traps. (When focus wraps to the document `body` between cycles, that stop has no ring; this is expected.) | PASS |
| AC11 | Sticky header, pinned band (scrolled to 1500) | Below 64em: `sticky`, rect −64…64, so the pinned band is 64 px. At 1024 and 1440: rect 0…64. Header height 128 / 64, unchanged. | PASS |
| AC11 | M-07.1: scrolled to 1500, About focused, `Shift+Tab` (4 widths, JS on and off) | The brand has focus at **top 10, bottom 54**, fully visible, at 320, 768, 1024 and 1440. (Chrome's focus scroll now stops at 1142 instead of 1150, because the scroll padding is larger. No effect on visibility.) | PASS |
| AC11 | Wave 1d D1: `aria-current="true"` on the Contact pill | The `::after` computes `bottom: -8px`, 61.6 × 2 px, accent. Pixels at 768, 1024 and 1440 show the bar right under the pill (1024/1440: y 59–60 `(157,140,255)`; 768: y 123–124). At 320 the bar is there, blended with Chrome's overlay scrollbar thumb, which shows briefly after the row scrolls (the same effect as the wave 1d v3 note, and the same before and after). | PASS |
| AC11 | Footer links | Still 44 px or more (see AC2). Hover: `rgb(169,177,193)` (muted) → `rgb(242,244,248)` (text), at all 4 widths. | PASS |
| Motion | `prefers-reduced-motion: reduce` | 0 elements have a transition or animation (whole-DOM sweep). `scroll-behavior` is `auto`. With `no-preference`, the merged `.button, .card` rule gives the same computed `transition` as before (`color, background-color, box-shadow 0.15s cubic-bezier(0.2,0.8,0.2,1)`) on `.button`, `.button--primary` and `.card`. Chips have no transition. | PASS |
| No-JS | Scripts disabled, 320/768/1440 | The screenshots are identical to the JS-on ones (and to `before`). All content is readable, and the anchors land the same way. | PASS |

## Defects

None.

## Notes (non-blocking)

- **N1 (Info, spec wording): the skip link cannot land at 80 px at 64em and up.**
  - `main` starts at document y 64, directly under the one-row header. The page is already at `scrollY` 0, so `main` stays at 64 px and is fully visible.
  - Below 64em it lands at exactly 80 px.
  - This is a property of the layout, not a defect. Suggest wording AC6-type checks as "at 80 px, or at the top of the document when it cannot scroll that far".
- **N2 (Info, for P4-10 and other chip users): the chip border adds 2 px to each chip's width and height.**
  - A chip grows from 172.2 × 26.2 to 174.2 × 28.2. In the 320 px fixture, the 6 test chips wrapped onto 4 rows instead of 3.
  - This is expected from AC7, and no page chips exist yet. Section tasks should allow for it in their own visual checks.
- **N3 (Info): wave 1d observations O3, O4, O6 and O7 are unchanged.** They belong to the Sprint 3 mobile header work (P4-21) and are outside the scope of this wave.
