# Code Review: wave 3d (P4-32)

| Field | Value |
|---|---|
| Wave | 3d, branch `feature/wave-3d` from `main` `2b0ace0`, working tree (uncommitted) |
| Reviewer | Code Reviewer |
| Date | 2026-12-22 |
| Inputs | `CLAUDE.md`; `docs/architecture.md` (§4.3, §4.8, §5.1 comment rule, §8, §8.2 rules 1 and 3 as amended 2026-12-22, B3/B4 notes); spec `docs/backlog/P4-32-performance-pass.md` (with the 2026-12-21 amendments); agent record `docs/qa/P4-32.md` and `docs/qa/P4-32/` (2 PNGs); RAID R33; PM brief for wave 3d |
| Method | `git diff main` of `site/` and docs, read declaration by declaration against the full cascade (`base.css`, `layout.css`, `components.css`, `sections.css`, `motion.css`) and the markup in `index.html`. Byte counts with `wc -c`. Block markers counted before and after. Independent check: frozen copies of `site/` (`main` and branch) in a scratchpad folder, served on 127.0.0.1:9000 / :9001, headless Chrome `--dump-dom` with a same-origin dump script that records every element's box and every computed property of the element, `::before`, `::after` and `::marker` (426–427 elements). Widths 500 (headless minimum), 768, 1024, 1440; states: JS off, JS off with `aria-current` on Contact, JS on at load, JS on after a full scroll, menu opened by a click on the toggle. Servers stopped afterwards. No outside services, no Lighthouse, no axe, no W3C validator, no Safari automation |

## Verdicts

| Task | Verdict |
|---|---|
| P4-32 Performance and budget pass | **PASS** (minors m1, m2) |

---

## P4-32

Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 (amended) manual measurement, 3 fresh loads, median | MET, with (c) and (f) settled by PM decision | `docs/qa/P4-32.md` §AC1. (a) LCP 636 ms median, LCP element `p.hero__sub` (hero text). (b) CLS 0 in all runs, load plus full scroll. (c) longest load task 73.3 ms median: over the 50 ms target, under the 150 ms cap. The trace breakdown (style and layout of the first render, no script) is plausible, and `main` shows the same task (57.3 ms), so this wave did not cause it. The PM accepted it with a re-measure at release, so it is not a finding. (d) 0 console, CSP, exception and DevTools-issue events, 0 non-200 responses. (e) P4-27 AC6 checklist (a)–(j) PASS, and `index.html` is byte-identical to `main`. (f) preload hrefs equal the `@font-face` URLs (`index.html:16-17`, `base.css:11,20`). `font-display: optional` follows ADR 0004 over the `swap` wording, per the PM decision. The page has no `<img>` |
| AC2 file sizes | MET | Re-measured with `wc -c`. CSS total **28,670 B** (tokens 4,069 + base 4,373 + layout 4,913 + components 10,291 + sections 2,487 + motion 2,537), 2 B under the 28,672 B target. JS total **7,337 B** (562 + 921 + 1,592 + 1,590 + 1,295 + 1,377), under 8,192 B. `index.html` 32,170 B. Fonts 70,656 B. `favicon.svg` 389 B. All match the agent's tables |
| AC3 (amended) requests, transfer, third-party | MET | `docs/qa/P4-32.md` §AC3: 16 requests, which is the §8.1 planned set, 142,235 B uncompressed, 0 third-party. No file was added or removed in this wave, so the request set cannot have changed. The reasoning for not applying `modulepreload` holds: the modules finish after LCP and do not block rendering |
| AC4 overage listed with a proposed fix | MET | `docs/qa/P4-32.md` §AC4 lists the long-task overage, three options and a recommendation. The single cold-start 186 ms run is disclosed openly |
| AC5 (amended) record with table and screenshots | MET (m1) | Measurement table (3 runs plus median, a second series, and `main`), AC2/AC3 numbers, and both PNGs linked (`P4-32/network-375.png`, `P4-32/performance-375.png`); both files exist |

### CSS diff, declaration by declaration

Every removal was checked against the full cascade, including specificity and source order, the markup, and the hover, focus, `aria-current`, menu-open and reduced-motion rules. There is no `@media print` or `forced-colors` block in the CSS, and no removed declaration is a vendor prefix or an `@supports` fallback, so no Safari-relevant fallback is affected.

| # | Removed / changed | Where it now comes from | Redundant? |
|---|---|---|---|
| T2 | `.container { box-sizing: border-box }` (`layout.css:4`) | `*, *::before, *::after { box-sizing: border-box }` (`base.css:24-28`) | Yes |
| T5 | `.site-nav__list { margin: 0 }` (`layout.css:110`) | `* { margin: 0 }` (`base.css:30`). It was written before `margin-inline`, so it only ever set the block margins. The menu-open rule still sets `margin: 0` itself (`components.css:202`, specificity (0,3,0)), so the open panel is unchanged | Yes |
| T6 | `.site-header__inner { align-items: center }` inside `@media (min-width: 64em)` (`layout.css:133`) | Same selector outside the media query (`layout.css:74-79`) already sets `align-items: center`. The value means the same in grid and in flex | Yes |
| T7 | `.site-footer__links { margin: 0 }` (`layout.css:184`) | `* { margin: 0 }`. No other rule sets a margin on this `ul` (`index.html:560`) | Yes |
| T8 | `.button { cursor: pointer }` (`components.css:6`) | Every `.button` in `index.html` is an `a` with an `href` (UA `cursor: pointer`) or the copy-email `button` (`base.css:78-80`) | Yes |
| T9 | `.button--ghost { background-color: transparent; color: var(--color-text) }` (`components.css:41`) | Identical values on `.button` (`components.css:17-18`). Every ghost button is also a `.button`. No rule of specificity (0,1,0) between the two matches a ghost button. `a:hover` (0,1,1) was already beaten only by `.button--ghost:hover` (0,2,0), which stays (`components.css:46-50`) | Yes |
| T10 | `.card { color: var(--color-text) }` (`components.css:53`) | Inherited from `body` (`base.css:49`). Cards are `article` elements inside `section`/`main`, and neither sets a colour (`.section` sets only a background). The `.card` colour transition in `motion.css:7` had no colour change to animate anyway | Yes |
| T11 | `.card__title` font-family, font-size, font-weight, line-height, color (`components.css:66`) | All 9 `.card__title` are `h3` (`index.html:151…419`), and `base.css:91-108` sets exactly `--font-display`, `--fs-xl`, `--fw-semibold`, `--lh-snug`. The colour is inherited. No CSS rule targets `h3`/`h4` outside `base.css`, so no rule of specificity between (0,0,1) and (0,1,0) can now take over | Yes |
| T12 | `.chip-list { margin: 0; padding: 0 }` (`components.css:71`) | `* { margin: 0 }`. `ul.chip-list` padding comes from `:where(ul, ol)[class] { padding: 0 }` (`base.css:83-86`). `div.chip-list` (`index.html:542`) has no UA padding. Chip lists inside `.project-card` also get `.project-card > * { margin: 0 }` | Yes |
| T13 | `.nav-toggle { color: var(--color-text) }` (`components.css:149`) | `button { color: inherit }` (`base.css:75`). `.site-header` sets no colour, so it inherits `--color-text` from `body`. The icon uses `currentColor` | Yes |
| T14 | `.service-card > :nth-last-child(2)` → `.service-card > ul + p` (`components.css:342`) | Both service cards are `h3, p, h4, ul, p, p` (`index.html:405-428`), so both selectors pick the same `p`. The new selector has specificity (0,1,2) and still beats `.service-card > * { margin: 0 }` (0,1,0) | Same element, same declaration. It also resolves 3b m1 |
| T15 | B4: `--fs-name: calc(var(--fs-3xl) * .78)` added (`tokens.css:40`); `.hero__name { font-size: var(--fs-name) }` (`sections.css:21`); `--monogram-halo-spread` deleted | Same value as before. `--monogram-halo-spread` has no reference left in `site/`. It matches the "How to build B4" note in architecture §4.3, and the one-line "why" comment is kept (`sections.css:19`) | Yes, as specified |
| T1, T3, T4 | Comment trims in `layout.css` `primitives` | §5.1 comment rule: one line, at most 100 characters, § references kept (`§3.3`, `§7`) | No code change |
| T16 | Blank line removed inside 4 empty blocks in `sections.css` | Whitespace only. The markers are unchanged | No code change |

- **Block markers:** 62 marker lines in the 6 CSS files on `main` and on the branch.
- **Contrast and WCAG notes:** no removed line contains a contrast ratio or a WCAG SC.
- **P4-30 and P4-31 fixes:** untouched. The `html:has(...)` scroll padding, the header `:has()`/`@supports not selector(:has(*))` fallback, the no-JS nav fade, the contact gap and `overflow-wrap` are all unchanged.
- **Rule count:** no rule was deleted (§8.2 rule 1). `.card__title`, `.chip-list` and `.button--ghost` each keep at least one declaration.

**Independent rendering check.** 20 width/state pairs. 19 were identical on the first run: 0 box differences and 0 computed-property differences, and `scrollWidth` was equal. The 1024 px JS-on pair differed only in motion properties caught mid-animation (reveal `opacity`, relay keyframe colours, `transition-*`), with **no box difference**. Re-run twice, it was identical once. The difference was a timing race in the harness, not the CSS. Hover and focus states were not forced in my harness. They are covered by the cascade analysis above and by the agent's forced-state comparison.

### JS diff: comments only, confirmed
- **Changed lines:** every changed line in `main.js` and the 5 modules starts with `//`. No added or removed line outside a comment, and no blank-line change inside code. The only non-header comment change is `copy-email.js:19`, a two-line comment made into one line.
- **References kept:** the ADR 0006 and ADR 0007 references, S-2b-2, the AC numbers and the § references are kept.
- **Lost content:** the textContent-only constraint survives (`copy-email.js:1`). The only content lost is descriptive prose that also lives in architecture §6.

### Content integrity
No visible text, markup or career claim changed: `index.html` is byte-identical to `main`. The new JS comments make no career claims. Nothing in `private/` is tracked. **PASS.**

### Progressive enhancement
No markup or JS logic changed. With JS off (main.js removed in the harness), boxes and computed styles are identical to `main` at all widths. **PASS.**

### Findings

- **[minor] m1, AC5 screenshots are renderings, not DevTools captures.**
  - **Where:** `docs/qa/P4-32/network-375.png`, `docs/qa/P4-32/performance-375.png`.
  - **Issue:** the amended AC5 asks for "DevTools screenshots of the Network summary and Performance panel". Both images are DevTools-style views drawn from the CDP events and trace, because headless Chrome has no DevTools window. The record says so openly (`docs/qa/P4-32.md`, §AC5). Both images also come from series B run 3, while the series-A medians are the record.
  - **Required fix:** none for this wave. The PM may accept the method or ask for real DevTools captures in the release re-measure (P4-36), which the PM already plans for the long-task check.
- **[minor] m2, a comment is over the length limit.**
  - **Where:** `site/assets/js/modules/active-section.js:1`.
  - **Issue:** the new header comment is 101 characters. The §5.1 comment rule (one line, at most 100 characters) is written for CSS, and this wave applies it to JS by analogy.
  - **Required fix:** at the next touch of the file, drop one character, for example "mid-viewport" → "mid-view". Not worth a separate change.

No blocker or major findings.

**Informational:** `.service-card > ul + p` now relies on "the first paragraph after the list starts the button group". This is documented in `docs/qa/P4-32.md` (routed items) and is more robust than the old position-based selector.
