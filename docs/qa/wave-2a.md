# QA & Accessibility Report: Wave 2a

- Branch: `feature/wave-2a` (uncommitted changes in the working tree, compared with `main`)
- Tasks: P4-09 Hero, P4-10 About, P4-11 Expertise, P4-12 Experience timeline, P4-13 Projects, P4-14 AI & Automation
- Date: 2026-12-21
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol by the Python client from wave 2a0. It gave computed styles, real `Tab`/`Shift+Tab`/`Enter` key events, screenshots, `Log`/`Audits`/`Network` events, the accessibility tree, `prefers-reduced-motion` emulation, disabled scripts, CPU and network throttling, and `PerformanceObserver` for LCP and CLS.
  - A Python PNG decoder for pixel reads, and a WCAG contrast function.
  - Two threaded local servers: port 8851 for **after** (a frozen copy of the working-tree `site/`) and port 8852 for **before** (`git archive main site`). Port 8640 was not touched. Both servers and every browser were stopped at the end.
  - Lighthouse was not run (not approved). LCP and CLS come from local Chrome with mobile emulation instead (see Budgets).
  - Nothing was sent to external services.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-2a/`: scripts `t1.py` to `t7.py`, raw output `t1.out` to `t4.out`, and screenshots in `shots/`.
- Between the two frozen copies, only `index.html`, `components.css` and `sections.css` differ. The JS files are byte-identical.
- No repo files were changed except this report. Nothing was committed.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-09 Hero | **FAIL** (one Minor defect, D1) | **AC6 fails at exactly 768 px:** the two CTAs wrap onto two rows (sub-pixel overflow), although they should sit side by side from 30em. Every other check passes. Monogram above the text below 48em; 7fr/5fr columns at 48em and up. The name stays on one line at 320. Accent text measures at least 6.55:1 and the sub-line at least 8.36:1 on the brightest motif or halo pixel. LCP on mobile is the hero sub-line. CLS is 0. CSS is 2,184 B against a 1,000 B allowance (see Budgets). |
| P4-10 About | **PASS** | 3 paragraphs, 102 words. The prose stays within 65ch (693–697 px). The fact list is 1 column below 48em and 2 columns (term \| description) from 48em. `data-reveal` is on the header and on `dl.facts`. |
| P4-11 Expertise | **PASS** | Cards are 1-up, then 2-up from 768, then 3-up from 1024. Cards in a row are equal height. The chips wrap with 0 overflow at 320. The chip outline is visible at 320 and 1440. No own chip styling (0 B CSS). |
| P4-12 Experience | **PASS** (Minor finding D2) | 6 items, and the accessibility tree announces a 6-item list. The rail is a border, so it is not announced. Single column below 64em; 11rem (176 px) date column at 64em and up. Dates measure 5.27:1 and the `time` elements are `tabular-nums`. No overflow at 320. D2: from 64em up, the item is capped at 65ch (697 px), so the content column is only 489 px wide on a 1,088 px container. |
| P4-13 Projects | **PASS** | 1-up below 48em, 2-up from 48em, equal height. Both links are at least 44 px tall (59.6 px when wrapped at 320). No `target` attribute. Link text is descriptive. Every `#how-built` link lands at 80 px. |
| P4-14 AI & Automation | **PASS** | 1 column below 64em (including 1023 px) and 2 columns from 1024, equal height. The chip list wraps with no overflow at 320. `data-reveal` is on the header and both blocks. |

**Wave 2a: 5 PASS, 1 FAIL (P4-09, D1, Minor, a one-line fix).** No Critical or Major defects. Content integrity and evidence wording are left to the Code Review. This report checks layout, accessibility and performance only.

## Budgets and cross-cutting checks

### CSS (§8.2, `wc -c`)

| File | Before (`main`) | After (branch) | Delta |
|---|---|---|---|
| `tokens.css` | 4,061 | 4,061 | 0 |
| `base.css` | 4,240 | 4,240 | 0 |
| `layout.css` | 5,231 | 5,231 | 0 |
| `components.css` | 6,606 | 8,681 | +2,075 |
| `sections.css` | 644 | 2,118 | +1,474 |
| `motion.css` | 717 | 717 | 0 |
| **Total** | **21,499** | **25,048** | **+3,549** |

- **Against the target of 28,672 B:** 3,624 B under. **Against the hard cap of 30,720 B:** 5,672 B under.
- **Against the §8.2 running-total line after P4-14 (24,872 B):** 176 B over. The PM accepted a wave 2a running total of 25,048 B, so this is not a FAIL. The wave 2a0 reclaim left 1,023 B of slack, and this wave used it all plus 176 B.

### CSS delta per task

Measured as the bytes inside each task's block markers, after minus before.

| Task | Blocks | Delta (B) | Allowance (B) | Over / under |
|---|---|---|---|---|
| P4-09 | `monogram` +1,003, `hero` +1,181 | **2,184** | 1,000 | **+1,184 (+118%)**, beyond the 20% rule. The PM's acceptance covers it. Flagged for P4-32. |
| P4-10 | `facts` +231, `about` +60 | 291 | 250 | +41 (+16%), within the 20% rule |
| P4-11 | `expertise` 0 | 0 | 100 | −100 |
| P4-12 | `timeline` +600, `experience` +133 | 733 | 650 | +83 (+13%), within the 20% rule |
| P4-13 | `project-card` +241, `projects` 0 | 241 | 250 | −9 |
| P4-14 | `ai` +100 | 100 | 100 | 0 |
| **Sum** | | **3,549** | 2,350 | +1,199 |

### Other budgets

| Metric | Measured | Target / cap | Result |
|---|---|---|---|
| HTML `index.html` | 22,275 B (was 7,707 B) | ≤ 45 KB / 60 KB | PASS |
| HTML per region | top 1,092; about 1,730; expertise 2,472; experience 6,920; projects 2,713; ai 1,943 | Experience ≤ 12 KB (P4-12) | PASS |
| Requests (first load, cache off) | **16** at 1440: 1 HTML, 2 fonts, 6 CSS, 6 JS, `favicon.ico`. 15 at 375 with mobile emulation (no favicon fetch). 0 third-party. | ≤ 16 / cap 18 | PASS |
| Total first-load transfer | **123,243 B** (about 120 KB) at 1440 | ≤ 200 KB / < 500 KB | PASS |
| JS total | 2,091 B | ≤ 8 KB | PASS, unchanged |
| Fonts | 70,656 B (22,288 + 48,368) | ≤ 110 KB | PASS, unchanged |
| Console messages, CSP violations, exceptions, Audits issues (1440 and 375, JS on, 5 s wait) | 0 / 0 / 0 / 0 | 0 | PASS |
| LCP element, local Chrome with mobile emulation (not Lighthouse) | `p.hero__sub` in every mobile run, JS on and off: 412×823 with 4× CPU and slow 4G (900 ms JS on / 780 ms JS off); 320×640 with 4× CPU and slow 4G (764 / 744 ms); 375×812 unthrottled (48 / 56 ms) | Hero text (P4-09 AC7); ≤ 1.8 s | PASS |
| LCP element at desktop 1440×900 (for information) | The first About paragraph, which is partly visible above the fold and larger than the hero sub-line. 48 ms. | No AC (AC7 is mobile) | Info |
| CLS | **0**: no `layout-shift` entries in any of the 8 runs | 0 | PASS |
| Horizontal overflow | `scrollWidth == clientWidth` at 320, 375, 768, 1024 and 1440, JS on and off. 0 elements extend past the viewport, not counting the scrollable nav row, which is by design. | none | PASS |

## Cross-cutting accessibility

| Test | Measured | Result |
|---|---|---|
| Headings | Exactly one `h1`. Its accessible name is "Nvard Baghdasaryan Technical Program Manager & Applied AI Solution Builder". Order: h1, then h2 About ("Program delivery, now with applied AI"), then h2 Expertise with 3 h3s, then h2 Experience with 6 role h3s and an h3 "Education", then h2 Projects with 2 h3s (card 1 has 2 h4s), then h2 AI with 2 h3s, then h2 Work with me, How this site was built and Contact. **No skipped levels** at any width. | PASS |
| Landmarks (accessibility tree) | banner, navigation "Primary", main, contentinfo. 9 regions, each named by its `aria-labelledby` heading. The monogram "NB" is not in the tree (`aria-hidden`). | PASS |
| Lists | `role="list"` keeps list semantics on `list-style: none` lists. The timeline is 6 items. The chip lists have 12, 7, 4, 4 and 9 items. | PASS |
| Tab order (all 5 widths, JS on and off) | Skip link → brand → 6 nav links → Contact → **Email me → See how this site was built (hero) → See how this site was built (project card) → View the repository on GitHub** → LinkedIn → GitHub → Email → Built by… → wraps around. The order is logical, and there are no traps. | PASS |
| Visible focus | Every stop shows `2px solid rgb(79,216,235)` with a 3 px offset and matches `:focus-visible`. (When focus wraps to `body` between cycles, that stop has no ring. This is expected.) | PASS |
| Focus not obscured (2.4.11) | Forward `Tab` walk from the top, and a `Shift+Tab` walk from the page bottom, at all 5 widths with JS on and off. **No focused element in `main` or the footer was ever under the pinned header band.** The only automated flag was the skip link at y 8–52. It is painted above the header (z 1000 against 100), so this is a false positive, already verified in wave 2a0. | PASS |
| Targets (2.5.8) | Every link and button in `main` is at least 44 px. Hero CTAs: 44 px tall at every width (full width, 288 × 44, at 320). Project links: 238 × 59.6 at 320, 293 × 61.9 for "View the repository" at 768 (wrapped), and 44 px tall everywhere else. Chips are not interactive: `tabIndex` −1 and `cursor: auto`. | PASS |
| Anchor landing (P4-39 AC6, re-checked with real content) | 220 `Enter` activations: every `#…` link (nav, brand, skip link, hero CTA, project link, footer "Built by…"), each starting from `scrollY` 0 and from 1500, at all 5 widths, JS on and off, with a 700 px viewport. **All targets land at 79.5–80.4 px except:** (a) `#top` and `#main` at 1024 and up land at 64 px with `scrollY` 0, which is the top of the document (wave 2a0 N1); (b) **`#contact` lands at 221–267 px**, because the page is already at its maximum scroll. Contact is the last section and is still empty until P4-19, so there is not enough content below it. Its h2 is fully visible at 361–399 px (see N2). `#how-built` now lands at 80 px from all 4 links that point to it. | PASS (N2) |
| No-JS | Full-page screenshots with JS off are **byte-identical** to JS on at all 5 widths (SHA-1 for 320 `4ad5a656c6ba`, 375 `89ab07adfa7f`, 768 `ea1730b826b6`, 1024 `60d161993ff2`, 1440 `f44603f3a029`). With JS off, 0 `.js` resources load. All 19 `[data-reveal]` elements compute to `opacity: 1`, `visibility: visible`, `transform: none`, with JS on and off. Nothing is hidden. | PASS |
| Reduced motion | Under `reduce`, 0 elements have a transition or animation. Under `no-preference`, only `.button` and `.card` have the existing hover transition (12 elements). The hero background, the monogram and its `::after` node have `animation: none` in both modes. The grid motif is a static background. | PASS |

## Contrast (pixel-measured)

Method: the text of each element was made transparent through the CSSOM, the viewport was captured, and the **brightest** background pixel inside the element's box was taken as the worst case. Text color comes from the computed style.

| Text | Background (worst pixel) | Ratio, worst | Required | Result |
|---|---|---|---|---|
| Hero accent "Applied AI Solution Builder" `#9D8CFF`, 20–28 px bold | motif/halo, max `(21,22,27)` | **6.55** (320) to 6.73 | 4.5 (P4-09 AC8) | PASS |
| Hero sub-line, muted `#A9B1C1`, 18–20 px | motif, max `(21,22,27)` | **8.36** (320) to 8.46 | 4.5 (AC8) | PASS |
| Hero eyebrow, muted, 13 px mono | motif | 8.58 | 4.5 | PASS |
| Hero name and role, text color | motif | 16.41 or more | 4.5 | PASS |
| Monogram halo over the text column | At 768 the halo (box-shadow) reaches no text pixel brighter than `(21,22,27)`, the same as the motif lines | n/a | | PASS |
| No gradient text | `--gradient-signal` is used only on the monogram border | | AC8 | PASS |
| Timeline dates, subtle `#828A9C`, 14 px, on surface | `(18,21,28)` | **5.27** | 4.5 | PASS (matches §4.2) |
| About `dt` and section labels, muted on surface | `(18,21,28)` | 8.48 | 4.5 | PASS |
| Project card h4s and the "Private repository…" note, muted on surface-2 | `(26,30,39)` | **7.74** | 4.5 | PASS (matches §4.2) |
| Chip text on accent-tint (expertise, projects, AI, "Contract Based") | `(28,28,46)` | 15.20 | 4.5 | PASS |
| Chip outline `#494377` | against surface-2 (in cards) and surface (timeline tag) | 1.87 / 2.05, visible at 320 and 1440 | decorative (§4.2) | As designed |
| Primary CTA, on-accent text on accent | `(157,140,255)` | 7.06 | 4.5 | PASS |
| Ghost CTAs, text on bg or surface-2; muted border | | 17.65 / 15.15; border 9.02 / 7.74 | 4.5 / 3 | PASS |

All values are within 0.1 of the §4.2 table, so nothing is raised to the Architect.

## Test matrix per task

### P4-09 Hero

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Structure | Eyebrow `p.section__label` in mono, "Yerevan, Armenia". One `h1` holding `span.hero__name` and `span.hero__role`, with `span.hero__accent` around "Applied AI Solution Builder". The sub-line text matches the AC. | PASS |
| AC2 | CTAs | `button--primary` "Email me" → `mailto:…?subject=Portfolio%20inquiry`; `button--ghost` "See how this site was built" → `#how-built`. It lands at 80 px. | PASS |
| AC4 | Monogram | `div.monogram[aria-hidden]` "NB". 112 × 112 (font 44 px) below 48em; 160 × 160 (64 px) at 48em and up. Gradient border, signal node dot top-right, halo visible. No image request (16 requests, unchanged). | PASS (see N3 on how the halo is built) |
| AC5 | Grid motif | Visible as faint lines (bg pixels 9–21 against bg 11). Radial fade. `animation: none` in both motion modes. | PASS |
| AC6 | Below 48em | Monogram above the text at 320, 375, 479, 480 and 767. Name on one line at 320 (31.3 px tall at a 28.45 px font size, line height 1.1). CTAs stacked at 320–479 and side by side at 480–767. | PASS |
| AC6 | 48em and up | Columns `400.7px 286.2px` at 768 (7:5). Monogram in column 2. **At exactly 768 px the CTAs wrap onto two rows (D1).** Side by side at 769–1440 (a 1 px sweep from 480 to 1440 found only 768). | **FAIL (D1)** |
| AC7 | LCP and CLS | LCP is `p.hero__sub` in every mobile run. CLS is 0. | PASS |
| AC8 | Contrast | Accent at least 6.55, sub-line at least 8.36. No gradient text. | PASS |
| AC3, AC9 | Evidence comment; sprint review | The evidence comment is present after the sub-line. The copy review belongs to the sprint review. | n/a for QA |

### P4-10 About

| AC | Measured | Result |
|---|---|---|
| AC1 | Label "01 About", an h2, 3 paragraphs of 40 + 30 + 32 = **102 words** (120 or fewer) | PASS |
| AC3 | `dl.facts` has 4 pairs in the AC order | PASS |
| AC5 | Paragraph widths: 288 at 320, 343 at 375, 693 at 768 and 697 from 1024 up. `--measure` is 65ch, which is about 697 px. Facts: `display: block`, with each term stacked over its description, at 767 px and below. From 768: a grid `89.5px \| 1fr`, with each term on the same row as its description. | PASS |
| AC6 | `data-reveal` on `header.section__header` and `dl.facts`. Both are visible with JS off. | PASS |

### P4-11 Expertise

| AC | Measured | Result |
|---|---|---|
| AC1 | 3 `article.card`s with h3s in the AC order | PASS |
| AC5 | No bars, percentages or ratings | PASS |
| AC6 | Columns: 1 at 767 and below, 2 at 768–1023, 3 at 1024 and up. Equal height per row: 446.8/446.8 at 768, 522 × 3 at 1024, 452.3 × 3 at 1440. At 320, **0 chips overflow their card**. Long chips wrap inside themselves (11 chips are 2 lines, 46.4 px tall), and the lists wrap to 11/5/3 rows. The outline is visible at 320 and 1440 (`shots/expertise-320.png`; computed `1px rgb(73,67,119)`). The `expertise` block is empty, so the task adds no chip styling of its own. | PASS |
| AC7 | `data-reveal` on the header and on all 3 cards | PASS |

### P4-12 Experience timeline

| AC | Measured | Result |
|---|---|---|
| AC1 | `ol.timeline[role=list]` with 6 `li.timeline__item`s, each with an h3, the employer, and 2 `<time datetime="YYYY-MM">` elements | PASS |
| AC6 | An h3 "Education", then a `dl` with 2 entries, then the E28 comment | PASS |
| AC7, below 64em | `li` is `display: list-item`, single column. Rail: `border-inline-start: 1px rgb(58,65,80)` (`--color-border-strong`). No overflow at 320 (items 263 px wide). | PASS |
| AC7, 64em and up | `li` is `display: grid` with `176px 489px`: a 11rem date column, a 32 px gap and the content. The date spans 3 rows. **D2:** the item is capped at 697 px by the global prose `max-inline-size: 65ch` on `li`, so the content column stays at 489 px from 1024 to 1920 while the timeline is 960–1088 px wide (`shots/experience-1440.png`). | PASS (D2) |
| AC7, dates | `--color-text-subtle` `rgb(130,138,156)`, 14 px. The `time` elements compute to `font-variant-numeric: tabular-nums`. 5.27:1 on surface. | PASS |
| AC8 | The accessibility tree shows a list with **6 listitems**. The rail is a CSS border and is not announced. There are no dots in this build, so there is nothing to hide. | PASS |
| AC9 | `data-reveal` on the header and on all 6 items | PASS |
| Tag | "Contract Based" reuses `.chip`: 129.3 × 28.2, outline visible, 15.20:1 text | PASS |

### P4-13 Projects

| AC | Measured | Result |
|---|---|---|
| AC1 | 2 `article.project-card`s with the AC h3s. Card 1 has h4s "Components" and "Design principles", so the heading order is valid. | PASS |
| AC3 | Card 1 has no link and shows "Private repository, walkthrough on request" (muted, 7.74:1) | PASS |
| AC4 | Card 2 links to `#how-built` (lands at 80 px) and to the GitHub repository URL. The URL is marked **pending rename** until P4-36, as the spec asks. Nvard reports the account rename is done; QA did not check this, because no external requests were made. | PASS |
| AC5 | 1-up at 767 and below; 2-up from 768, equal height (794.6 × 2 at 768, 630.9 × 2 at 1024, 545.8 × 2 at 1440). No overflow at 320. | PASS |
| AC6 | Descriptive text. No `target` attribute anywhere in `index.html`. Heights 44–61.9 px. | PASS |
| AC7 | `data-reveal` on the header and both cards | PASS |

### P4-14 AI & Automation

| AC | Measured | Result |
|---|---|---|
| AC1 | "05 AI & Automation", an h2, and 2 cards with h3s "What I use" and "Skills I've gained". 1 column at 1023 and below; 2 columns at 1024 and up, equal height (431.4 × 2 at 1024, 379.9 × 2 at 1440). | PASS |
| AC5 | "What I use" is a plain `ul`. "Skills" is a `ul.chip-list` of 9 chips, with 0 overflow at 320 (long chips wrap inside themselves). | PASS |
| AC6 | `data-reveal` on the header and both cards | PASS |

## Defects

### D1 (Minor, P4-09 AC6): the hero CTAs wrap onto two rows at exactly 768 px

- **Steps:**
  1. Open `/` at a viewport width of 768 px, with JS on or off.
  2. Look at the hero buttons.
- **Expected:** "Email me" and "See how this site was built" side by side (side by side from 30em, AC6).
- **Actual:** "See how this site was built" drops to a second row, at y 541 against 485 (`shots/top-768.png`). The text column is 400.672 px wide. The two buttons need 123.4 + 12 (gap) + 265.4 = 400.8 px.
- **Range:** a 1 px sweep from 480 to 1440 found the wrap only at 768. It is a sub-pixel fit, and it depends on font metrics, so any fallback font or a small text-size change can widen the range.
- **Impact:** layout only. Both targets stay 44 px tall and work normally. 768 is a named QA width (iPad portrait).
- **Suggested fix:** for the Coding Agent to choose. Options: reduce the CTA gap at 48em, keep the buttons from growing (for example `white-space: nowrap` on `.hero__ctas a` plus allowing them to shrink), or accept wrapping and change the AC wording. Re-test at 768–800 px.

## Findings (non-blocking)

- **D2 (Minor, P4-12): from 64em up the timeline item is capped at 65ch, which leaves the right half of the section empty.**
  - Cause: `base.css` `:where(p, li, dd, …) { max-inline-size: var(--measure) }` also applies to `li.timeline__item`, which is a grid container.
  - Effect: at 1440 the item is 697 px wide on a 1,088 px container. The bullet column is 489 px (about 45 characters per line) next to a 176 px date column.
  - No AC is broken, but it looks unbalanced at desktop widths.
  - Suggested fix: `max-inline-size: none` on `.timeline__item` (about 35 B). The bullets inside keep their own 65ch cap. Fix in this wave or in P4-31.
- **N1 (Budget):** P4-09 used 2,184 B, which is 118% over its own allowance and beyond the 20% rule. The wave total is accepted by the PM (25,048 B). It is 176 B over the §8.2 line after P4-14, but 3,624 B under the 28,672 B target. Later tasks start with no slack. Suggest the PM records the Reserve draw, and P4-32 looks at the `hero` block (for example the motif `background` shorthand).
- **N2 (Info, for P4-19):** `#contact` cannot land at 80 px yet, because it is the last section, it is empty, and the page reaches its maximum scroll with the Contact top at 221–267 px. Re-check P4-39 AC6 for `#contact` when P4-19 adds content. If Contact plus the footer is still shorter than the viewport minus 80 px, it will still land lower. Suggest wording that AC as "at 80 px, or at the maximum scroll position" (same as wave 2a0 N1).
- **N3 (Info, for Code Review):** the monogram halo is built as a `box-shadow` (blur = tile size), not as the §4.8 "radial gradient over 200% of tile size". The code comment explains why: a `::before` halo would need a raw `z-index`. The halo is visible and decorative, and it does not reduce contrast. The token `--monogram-halo-spread: 200%` in `tokens.css` is now unused.
- **N4 (Info):** at 1440×900 desktop, LCP is the first About paragraph (partly above the fold) rather than hero text. AC7 is about mobile, where LCP is the hero sub-line. This is expected to change if P4-23 hides below-the-fold reveal elements.
- **N5 (Info):** 200% zoom and text-only zoom were not part of this wave's request. They are left for P4-30/P4-31.

## Summary of results by width

| Width | Overflow | Hero | About facts | Expertise | Timeline | Projects | AI |
|---|---|---|---|---|---|---|---|
| 320 | none | monogram above, name 1 line, CTAs stacked | 1 col | 1-up, chips wrap | single + rail | 1-up | 1 col |
| 375 | none | same | 1 col | 1-up | single | 1-up | 1 col |
| 768 | none | 2 col 7:5, **CTAs wrap (D1)** | 2 col | 2-up, equal | single | 2-up, equal | 1 col |
| 1024 | none | 2 col, CTAs side by side | 2 col | 3-up, equal | 11rem date col (D2) | 2-up, equal | 2 col, equal |
| 1440 | none | same | 2 col | 3-up, equal | same (D2) | 2-up, equal | 2 col, equal |

The results are the same with JS on and off. The full-page screenshots are byte-identical.

## Re-check (2026-12-21, after the D1 and D2 fixes)

- **What was tested:** a new frozen copy of the working-tree `site/`, served on port 8853 and then stopped (scripts `r1.py` and `r2.py` in the scratch folder).
- **What changed since the first run:**
  - `sections.css` block `hero`: the hero grid is now `minmax(0,2fr) minmax(0,1fr)` from 48em to 63.99em, and `minmax(0,7fr) minmax(0,5fr)` from 64em.
  - `components.css` block `timeline`: `.timeline__item { max-inline-size: none }` from 64em.
  - `index.html`: one bullet in the Projects card was reworded to "Every build wave reaches the main branch only after all three review gates pass." Nvard picked this "Review gates" wording.
- **CSS total: 25,206 B** (+158 B since the first run). `components.css` is 8,708 B and `sections.css` is 2,249 B; the other files are unchanged. This is 3,466 B under the 28,672 B target and 334 B over the §8.2 line after P4-14 (24,872 B). The PM accepted 25,048 B, so the PM should note the extra 158 B. P4-09 now adds 2,315 B and P4-12 adds 760 B.

| Check | Measured | Result |
|---|---|---|
| D1: CTAs side by side | 1 px sweep from 480 to 1440: the two CTAs share the same top at **every** width, including exactly 768 (Email me 485 / See how 485). Below 480 they stack, as AC6 requires. | **Fixed** |
| Name on one line | 1 px sweep from 320 to 1440: height/font-size = 1.1 at every width, and `scrollWidth` is never larger than the box | PASS |
| Monogram vs text | No overlap at any width from 320 to 1440 (1 px sweep). At 768 the text ends at x 489 and the monogram starts at x 543. Columns at 768 are `457.9px 229.0px`, so the 160 px tile fits. | PASS |
| Hero contrast | Accent at least **6.55:1**, sub-line at least **8.36:1** on the brightest motif or halo pixel, at 320, 375, 768, 1024 and 1440. Unchanged. | PASS |
| CTA focus | Both CTAs: `:focus-visible`, 2 px `rgb(79,216,235)`, 3 px offset, fully visible below the header, at 320, 768, 1024 and 1440 | PASS |
| D2: timeline width | The item fills the timeline: 935 of 960 px at 1024, and 1,063 of 1,088 px at 1440 and 1920. Columns are `176px 727px` at 1024 and `176px 855px` at 1440. Bullet `li` elements stay at or below **697 px, which is 64.9ch** (`max-inline-size: 65ch` still applies). 0 elements overflow. See `shots/re-exp-1440.png`. | **Fixed** |
| Timeline at 320 | Item 263 px, 0 elements overflow the timeline | PASS |
| Regression: whole page | No horizontal overflow at 320, 375, 768, 1024 and 1440, JS on and off. One `h1`, 25 headings, 0 skipped levels. All `data-reveal` elements are visible. 16 requests (15 at 375 with mobile emulation). **0** console, CSP, exception or Audits messages. | PASS |

**Updated verdicts:** **P4-09: PASS** (D1 fixed). **P4-12: PASS** (D2 fixed). P4-10, P4-11, P4-13 and P4-14 stay PASS. **Wave 2a: 6/6 PASS.**

Note for the Architect and BA: between 48em and 63.99em the hero now uses 2fr/1fr instead of the 7fr/5fr written in P4-09 AC6 and §7. 7fr/5fr still applies from 64em. This layout change fixes D1, but the AC and §7 should be updated to match.
