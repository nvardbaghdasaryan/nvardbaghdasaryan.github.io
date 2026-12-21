# QA & Accessibility Report: Wave 2c

- Branch: `feature/wave-2c`. The changes are uncommitted in the working tree and were compared with `main` at `7069768`.
- Task: P4-18 Build stats
- Date: 2026-12-21
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol with the Python client from earlier waves. It gave computed styles, real `Tab` key events, screenshots, `Log`/`Audits`/`Network` events, the full accessibility tree, `prefers-reduced-motion` emulation, disabled scripts, and a `PerformanceObserver` for CLS.
  - A Python PNG decoder for pixel reads, and a WCAG contrast function.
  - Two local servers, each on a frozen copy of the site. Port 8871 served **after** (a copy of the working-tree `site/`). Port 8872 served **before** (`git archive main site`). Ports 8640 and 8765 were not used. Both servers and every browser were stopped at the end.
  - The repo's guard script `.github/scripts/pr-checks.sh`, run on the working tree.
  - Lighthouse was not run because it is not approved. Nothing was sent to outside services and no external link was opened.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-2c/`. It holds scripts `t1.py` to `t4.py`, their output in `t1.out`, `t2.out` and `t4.out`, and screenshots in `shots/`.
- The two frozen copies differ only in `index.html` and `components.css`.
- This report is the only repo file I changed. Nothing was committed.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-18 Build stats | **PASS** | `h3` "Build stats" sits under the how-built `h2`, followed by "As of `<time datetime="2026-12-21">`". The `dl.stats` has 6 term/definition pairs, and each value is in a `<data>` element. The layout is 2 columns below 48em, 3 from 48em and 6 from 64em, with the breakpoints checked at 767/768 and 1023/1024. In every row the numbers line up top and bottom, including rows where a label wraps. Nothing overflows at any width, with JS on or off. Contrast: numbers 10.75:1, labels 8.48:1. The block adds no focus stops, no motion and no JS. There were 0 console errors, 0 CSP errors, 0 issues and 0 layout shifts. Requests: 16. CSS total: 26,669 B. The wording of the h3 and of the "As of" line is **pending Nvard** (Sprint 2 review). |

**Wave 2c: 1 PASS, 0 FAIL.** There are no Critical, Major or Minor defects. Three cosmetic notes (N1 to N3) are at the end. Whether the numbers match the task log (AC2) and the PR description (AC6) are Code Review and PR checks, so they are not verified here. This report covers rendering, behavior, accessibility and performance.

## Budgets and cross-cutting checks

### CSS (§8.2, `wc -c`)

| File | Before (`main`) | After (branch) | Delta |
|---|---|---|---|
| `tokens.css` | 4,061 | 4,061 | 0 |
| `base.css` | 4,240 | 4,240 | 0 |
| `layout.css` | 5,231 | 5,231 | 0 |
| `components.css` | 9,722 | 10,036 | +314 |
| `sections.css` | 2,384 | 2,384 | 0 |
| `motion.css` | 717 | 717 | 0 |
| **Total** | **26,355** | **26,669** | **+314** |

- The `stats` block grew from 33 B to 347 B between its markers, so it is **+314 B**. That matches the file delta, and the PM granted it (300 B allowance plus 14 B from the reserve, AC4 amendment).
- The total is **2,003 B under the 28,672 B target** and **4,051 B under the 30,720 B hard cap**.
- The §8.2 running-total line after P4-19 is 26,422 B. The total is **247 B over that line**: 233 B was carried in from earlier waves (see the wave 2b report) and 14 B is the granted reserve. This matches the PM figure of 26,669 B.
- Gzip of all six CSS files together is 6,876 B (for information).

### Other budgets and checks

| Metric | Measured | Target / cap | Result |
|---|---|---|---|
| HTML `index.html` | 31,290 B (was 30,216, +1,074 B), 7,173 B gzip | ≤ 45 KB / 60 KB | PASS |
| Requests on first load, cache off | **16** at 1440 (1 HTML, 2 fonts, 6 CSS, 6 JS, the favicon SVG). **15** at 375 with mobile emulation. 0 third-party requests, every response is 200. | ≤ 16 / cap 18 | PASS |
| Total transfer on first load | 133,713 B at 1440, 133,135 B at 375 | ≤ 200 KB | PASS |
| Console messages, CSP violations, exceptions, Audits issues (1440 and 375, JS on, 5 s wait) | 0 / 0 / 0 / 0 | 0 | PASS |
| CLS (scrolled from top to bottom, 375×812 mobile and 1440×812) | 0 `layout-shift` entries | 0 | PASS |
| Horizontal overflow, whole page | `scrollWidth == clientWidth` at 320, 375, 768, 1024 and 1440, JS on and off. 0 elements extend past the viewport. 0 descendants of `dl.stats` extend outside it or clip. | none | PASS |
| PR guard script | All 6 checks pass | pass | PASS |
| Markup | 0 duplicate IDs | | PASS |

## Cross-cutting accessibility (whole-page regression)

| Test | Measured | Result |
|---|---|---|
| Headings | One `h1`. In the how-built section the order is `h2` "How this site was built", then `h3` "Build stats", then `h2` "Let's talk". There are **no skipped levels** anywhere on the page, at every width, JS on or off. The rest of the outline is the same as in wave 2b. | PASS |
| Landmarks | The stats sit inside the `region` "How this site was built". No new landmark was added. | PASS |
| Tab order | Before and after have the same stop sequence: 21 unique stops at 320 and 22 at 1440, JS on and off. The stats block adds no focusable elements. The next stops after the relay are still "View the repository on GitHub" and then "See the full task log". No focus traps. | PASS |
| Visible focus and focus not obscured | Every stop in `main` and the footer matches `:focus-visible` with a solid outline. None is under the pinned header or below the viewport (700 px tall viewport, 320 and 1440). | PASS |
| No-JS | Full-page screenshots with JS off are **byte-identical** to JS on at all 5 widths (SHA-1: 320 `011a25d1b94a`, 375 `2831a5877b81`, 768 `acaa74c4082b`, 1024 `13fe2484c90f`, 1440 `ec57ca03887d`). With JS off, 0 `.js` files load. The stats have no `data-reveal` and no `data-js` attribute. | PASS |
| Reduced motion | Under `reduce`, **0** elements on the page have a transition or animation. Under `no-preference`, 24 elements do: the same hover transitions as in wave 2b. In both modes the h3, the "As of" line, `dl.stats` and its descendants have **0** transitions or animations. | PASS |

## Contrast (WCAG 2.2 AA)

How-built is an even section, so its background is surface `#12151C` (18,21,28). I confirmed this as the main pixel color around the block in screenshots at 320 and 1440. No gradient or image sits behind the stats.

| Pair | Foreground | Background | Ratio | Required | Result |
|---|---|---|---|---|---|
| Stat numbers (`--color-signal`, 32–48 px) | `#4FD8EB` | surface | **10.75** | 3 (large) / 4.5 | PASS |
| Stat labels (`--color-text-muted`, mono 13 px, uppercase) | `#A9B1C1` | surface | **8.48** | 4.5 | PASS |
| h3 "Build stats" and the "As of" line (`--color-text`) | `#F2F4F8` | surface | 16.59 | 4.5 | PASS |

## Test matrix: P4-18 Build stats

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Structure and labels | `dl.stats.grid` holds 6 `div` wrappers, each with one `dt` and one `dd`. The labels in the source are, in order: "AI agents", "Gates approved", "Tasks done", "Review reports", "Changes requested", "Logged handoffs". That is the ADR 0005 list with Nvard's A1 rename. The values are `<data value="N">N</data>` for 10 / 6 / 30 / 21 / 5 / 165, and each `value` equals its text. The `dd` margins are 0. | PASS |
| AC1 (screen reader) | Accessibility tree | The tree reads: heading level 3 "Build stats"; paragraph "As of", `time` "21 Dec 2026"; `DescriptionList` with 6 pairs of `term` "AI AGENTS" and `definition` "10", and so on to "LOGGED HANDOFFS" and "165". The term/definition pairs come in the right order, so each label is read before its number. `<data>` adds no role, and its text equals its value, so nothing is lost. See N3 on the uppercase labels. | PASS |
| AC2 | Counts match the logs | This is a Code Review check, so it was not verified here. | n/a (Code Review) |
| AC3 | "As of" line | `<p>As of <time datetime="2026-12-21">21 Dec 2026</time></p>`. The `datetime` uses the YYYY-MM-DD format and matches the PR date. The tree exposes it as a `time` node with the visible text. | PASS |
| AC4 | Columns | 2 columns at 320 (136 + 136 px), 375 (163.5 × 2) and 767. 3 columns at 768 (222.4 × 3) and 1023. 6 columns at 1024 (141.5 × 6) and 1440 (161.3 × 6). | PASS |
| AC4 | Numbers and labels styling | Numbers use `--fs-stat`: 32 px at 320, 33.1 at 375, 40.96 at 768, 46.08 at 1024 and 48 at 1440. They are `rgb(79,216,235)` (`--color-signal`) with `font-variant-numeric: tabular-nums`. Labels are 13 px mono in `rgb(169,177,193)` (`--color-text-muted`), from `.section__label`. | PASS |
| AC4 | Numbers line up per row (`align-items: end`) | In every row the numbers have the same top and bottom at every width. A label wraps to 2 lines in two cases: "Changes requested" at 320 and at 1024. In those rows the numbers still line up: 5 and 165 at 320, and all six numbers at 1024 (7862.1 / 7918.1 px). | PASS (see N1) |
| AC4 | No overflow | 0 overflow at all 5 widths. The longest value, 165, is 62–64 px wide in a 136 px column at 320. | PASS |
| AC5 | JS off | All 6 values, the h3 and the "As of" line are visible. The JS-off screenshots are identical to JS on. | PASS |
| AC6 | PR description shows the counting method | There is no PR yet (local merge). This is a PR check for Code Review and CI/CD. The methods are recorded in the ADR 0005 Amendment A2–A3. | n/a |
| Wording | h3 "Build stats" and the "As of" line | | **Pending Nvard** (Sprint 2 review) |

## Notes (cosmetic, no action needed for this wave)

- **N1. Label tops in a row are uneven when a label wraps.** At 320 the "Changes requested" label wraps to 2 lines, so the label next to it ("Logged handoffs") starts 20.8 px lower. At 1024 the same label starts 20.8 px higher than the other five. This is the intended result of `align-items: end`, which lines up the numbers rather than the labels. I only mention it for Nvard's visual review.
- **N2. No gap between the h3 and the "As of" line.** The bottom of the h3 and the top of the "As of" paragraph meet with 0 px between them (for example, at 1440 both are at 7836.8 px). It reads as a subtitle, so this is acceptable. If Nvard wants more space, it can go to P4-30 polish.
- **N3. Uppercase labels in the accessibility tree.** `.section__label` applies `text-transform: uppercase`, and Chrome exposes the labels as "AI AGENTS", "GATES APPROVED" and so on. Every section label on the site already works this way. Common screen readers read these as words, and "AI" is read as letters either way. No change is needed.
