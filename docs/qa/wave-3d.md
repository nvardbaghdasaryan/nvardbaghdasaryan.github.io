# QA & Accessibility: wave 3d

- Branch: `feature/wave-3d` (working tree, uncommitted), compared with `main` at `2b0ace0`
- Date: 2026-12-22
- Agent: QA & Accessibility
- Task in wave: **P4-32** Performance and budget pass
- Method: frozen copies of `site/` from `main` and from the branch in a scratchpad folder, served by Python `http.server` on 127.0.0.1 (ports 9130 and 9131; a third copy with deliberate mutations on 9132 for a sensitivity check). Headless Google Chrome driven over the DevTools protocol, debug ports 9530–9556. No Lighthouse, axe, W3C validator, downloads or outside services. All servers and browsers were stopped at the end.

## Verdict

| Task | Verdict |
|---|---|
| P4-32 | **PASS** |

The trims change nothing on screen or in behaviour, the JS diff is comments only, and AC2/AC3 numbers match the record exactly. AC1 re-measured within budget on the median. The longest load task is still over the 50 ms target and under the 150 ms cap (PM decision already recorded). Two notes and one nit below, none blocking.

## Test matrix

### 1. No visual change: boxes and computed styles (base vs branch)

Every element (`html`, `body` and all 426–427 descendants), plus `::before`/`::after` where they exist and `::marker` on list items, compared on box (x, y, width, height) and every computed property except custom properties.

| State | 320 | 768 | 1024 | 1440 |
|---|---|---|---|---|
| JS off | 0 diff | 0 | 0 | 0 |
| JS off + `aria-current` on first nav link and Contact | 0 | 0 | 0 | 0 |
| JS on, at load (reveal pending, relay idle) | 0 | 0 | 0 | 0 |
| JS on, after full scroll | 0 (see note 1) | 0 | 0 | 0 |
| JS on, back at top (active-section state) | 0 | 0 | 0 | 0 |
| Reduced motion, load and after scroll | 0 | 0 | 0 | 0 |
| Print media, JS off and JS on | 0 | 0 | 0 | 0 |
| Menu panel open | 0 | 0 | n/a (≥ 64em) | n/a |
| Forced `:hover`, `:focus`+`:focus-visible`, `:focus-within`, `:active`+`:hover` on each of 41 targets (links, buttons, cards, header, nav, contact links, service cards) | 375: 0 of 164 | | | 1440: 0 of 164 |

- Page scroll width equals client width in every state. Page heights identical (14,926 / 10,197 / 8,769 / 8,929 px).
- Custom properties: the only differences are `--fs-name` added and `--monogram-halo-spread` removed (B4), as claimed.
- Forced states were compared with transitions and animations switched off in both copies (CSP bypassed in the test browser only). Without that, mid-transition values (for example a box-shadow at 0.998 px instead of 1 px) produced false differences.
- Sensitivity check: a mutant copy (`.card__title` weight 500, `.button--ghost:hover` selector broken) was caught: 9 elements at load, 10 with forced hover.

### 2. No visual change: screenshots (base vs branch)

| Screenshot | 320 | 768 | 1024 | 1440 |
|---|---|---|---|---|
| Full page, JS off | identical | identical | identical | identical |
| Full page, JS on after full scroll | identical | identical | identical | identical (note 2) |
| Full page, reduced motion | identical | identical | identical | identical |
| Full page, print media | identical | identical | identical | identical |
| Viewport, menu open | identical | identical | n/a | n/a |
| Viewport, keyboard focus on tab stops 1–9 (375 and 1440) | | | | identical (note 2) |
| Viewport, hover on a ghost button (375 and 1440) | | | | identical |

"Identical" means byte-identical PNGs.

### 3. JS features still meet their ACs (same script on both copies, output identical)

| Feature | Checked | Result |
|---|---|---|
| nav (P4-21) | toggle shown, `.is-enhanced`, `aria-controls` points to an existing id; opens and closes by click, Enter, Space; Escape from a panel link closes and returns focus to the toggle; a link click closes and navigates (`#experience`); outside click closes; ≥ 64em resets (toggle hidden, list visible) | PASS |
| active-section (P4-22) | hero none; About, Experience, Projects, AI, Services, How-built, Contact each mark their own link `aria-current="true"`; Expertise none; back at top none | PASS |
| reveal (P4-23) | 23 of 24 pending at 1440, none in the viewport; focus inside a pending card reveals it at once (opacity 1); 0 pending after a scroll; 0 under reduced motion | PASS |
| relay (P4-24) | `idle` → `run` → `done`, no replay after scrolling away and back; fresh deep load of `/#how-built` has no attribute (lit); no attribute under reduced motion | PASS |
| copy-email (P4-25) | button shown; click → "Email copied" and the clipboard holds the address from the Contact link; cleared after 3 s; rejected write → "Copy failed" | PASS |
| Console, exceptions, DevTools issues | 0 | PASS |

### 4. AC1 re-measured (375 × 812, DPR 2, mobile, Fast 4G 165 ms RTT / 8.1 Mbps / 1.35 Mbps, 4× CPU, cache disabled, fresh profile per load)

Recorded series, interleaved branch/main to cancel drift:

| Metric | Branch run 1 / 2 / 3 | **Branch median** | Main run 1 / 2 / 3 | Main median | Target / cap | Result |
|---|---|---|---|---|---|---|
| (a) LCP | 744 / 620 / 612 ms | **620 ms** | 944 / 620 / 660 ms | 660 ms | 1.8 s / 2.5 s | met |
| LCP element | `p.hero__sub` (all runs) | hero text | same | | hero text | met |
| (b) CLS, load + scroll to footer | 0 / 0 / 0 | **0** | 0 / 0 / 0 | 0 | 0 / 0.01 | met |
| (c) longest main-thread task to `load` | 147.0 / 56.5 / 56.6 ms | **56.6 ms** | 186.5 / 62.5 / 55.9 ms | 62.5 ms | 50 / 150 ms | over target, under cap |
| (d) console, exceptions, issues, non-200, third-party | 0 | 0 | 0 | 0 | 0 | met |

- The long task is the first style recalculation + layout (about 26 ms + 20 ms in normal runs), no script, same as the record says and the same on main.
- Earlier exploratory series (15 branch loads, 11 main loads in total) gave branch medians of 56–95 ms and main 57–58 ms. Single cold or host-load spikes above 150 ms happened on **both** copies (branch 162.8 and 413.5 ms during a period with host load average about 20 from other processes; main 121.5 and 186.5 ms). Interleaved warm runs show no difference between branch and main (53–57 ms vs 56–58 ms). P4-32 did not cause the task, and removing CSS declarations cannot make it longer. The record's figures (median 73.3 ms, one cold run at 186 ms) are plausible.
- (e) spot-checked: `/`, `/robots.txt`, `/sitemap.xml` all 200. (f): both preload hrefs equal the two `@font-face` `src` files; `font-display: optional` (ADR 0004, PM decision recorded); no `<img>` on the page.

### 5. AC2 sizes (uncompressed, `wc -c`)

| Group | Main | Branch | Target / cap | Result |
|---|---|---|---|---|
| CSS (6 files) | 29,361 | **28,670** | 28,672 / 30,720 | met (2 B spare) |
| JS (6 files) | 8,389 | **7,337** | 8,192 / 15,360 | met |
| `index.html` | 32,170 | 32,170 | 45 KB / 60 KB | met |
| Fonts (2 woff2) | 70,656 | 70,656 | 110 KB / 140 KB | met |
| Images loaded | 389 (`favicon.svg`) | 389 | 10 KB / 30 KB | met |

Per-file sizes match the record table exactly.

### 6. AC3 requests (first load, cache disabled)

- **16 requests** in every run, exactly the §8.1 set: `/`, 6 stylesheets, 2 woff2, `main.js` + 5 modules, `favicon.svg`. No `favicon.ico`, no extra file. Met.
- **Transfer 142,235 B** on the branch (main 143,979 B), uncompressed local server. Met.
- **Third-party 0.** Met.

### 7. Code-level checks of the trims

| Check | Result |
|---|---|
| JS diff is comments only | PASS: all 6 files identical after stripping comments and blank lines |
| Block markers kept | PASS: the 62 `== block:` / `== /block:` lines are identical in content and order |
| Contrast ratios, WCAG SC numbers, ADR/AC/P4 references in CSS comments | PASS: identical sets; the only reference lost is one `§4.4` (in the deleted `.container` comment, as the record says) |
| P4-30 / P4-31 fixes untouched | PASS: none of the changed lines belong to them; box/style comparison confirms no state change |
| Each removed declaration redundant | PASS: confirmed by the cascade reading below and by the zero-diff comparison in all states above |
| `.service-card > ul + p` selects the same element as `:nth-last-child(2)` | PASS (both service cards, box comparison identical) |
| `--fs-name` resolves the same as the old inline value | PASS: `--fs-3xl` is defined only on `:root`, so substitution at `:root` gives the same value |
| `pr-checks.sh` | PASS |

Cascade reading: `box-sizing` and `margin: 0` come from `base.css` universal rules; `button { cursor: pointer }` and UA link cursor cover `.button`; all 9 `.card__title` are `h3` with the same values from `base.css`; `.button--ghost` colours equal `.button`'s; `.card` and `.nav-toggle` inherit `--color-text`; `:where(ul, ol)[class]` resets list padding. No `@supports` fallback or Safari-specific declaration was removed.

### 8. Accessibility regression scope

Nothing that affects accessibility changed: same DOM, same computed styles in focus, hover, `aria-current`, menu-open, reduced-motion and print states, same tab order and focus visuals (screenshots identical). No new contrast pair, no ARIA change. Responsive: no horizontal scroll at 320, 768, 1024, 1440 (and 375 for forced states).

## Notes (not defects)

1. **320 px, fast scripted scroll:** in one run, one tall timeline item (921 px at 320 px) stayed `is-reveal-pending` on **main** after a 200 px / 40 ms scripted scroll, and revealed later. On a slower scroll (150 ms steps) both copies end with 0 pending. The element is off screen whenever it is still pending (the 15% threshold fires as soon as it is visible), so no content is ever shown hidden. Same JS on both copies; a timing artifact of the test, not a P4-32 issue.
2. **Three screenshot pairs differed in the first pass** (1440 JS on after scroll: 14 header rows; 375 tab stops 7 and 8: smooth-scroll position and scrollbar). Both copies were captured one after the other while smooth scroll or a transition was still running. Re-captured with a 2–3 s settle: byte-identical, with the same `scrollY`, focused element and `aria-current` on both.
3. AC1(c) stays over target and under cap. This is the PM decision already recorded (accept, re-measure at release). Note that one cold or busy-host run can go over 150 ms on main as well. The release re-measure should use a quiet machine and report the median.

## Nits on the P4-32 record

- "74 marker lines before and after": the file set has **62** block-marker lines. 74 is the count of lines containing `block:`, which also matches `padding-block:` and `margin-block:`. The markers themselves are unchanged, so the claim of substance holds.
- Everything else I spot-checked matches: per-file byte counts, request set and transfer bytes (142,235 B exactly), LCP element, CLS 0, the long task's makeup (style + layout, no script), the font preloads, and the "0 box / 0 computed-style differences" and "byte-identical screenshots" claims.

## Evidence

Scripts, JSON results and screenshots are in a scratchpad folder (not committed): box/style comparison, forced-state comparison, screenshot comparison with a pixel-diff fallback, JS functional script, perf runs with traces.
