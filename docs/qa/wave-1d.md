# QA & Accessibility Report: Wave 1d

- Branch: `feature/wave-1d` (uncommitted working tree, compared with `main`)
- Tasks: P4-07 (site header and primary nav), P4-08 (footer)
- Date: 2026-12-20
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol by a small Python client. This gave computed styles, real `Tab`/`Shift+Tab` key events, the accessibility tree, screenshots, `Log`/`Audits`/`Network` events, emulation of `prefers-reduced-motion`, and disabled scripts.
  - A Python PNG decoder that reads pixels from the screenshots.
  - A WCAG contrast function.
  - Threaded local HTTP servers on ports 8823 and 8824.
  - Lighthouse was not run because it is not approved.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-1d/`. It holds the scripts `t1.py` to `t9.py` and the screenshots in `shots/`.
- Two frozen copies were tested:
  - **v1** (`qa-1d/site/`) is the tree as it stood when this review started.
  - **v2** (`qa-1d/site-v2/`) is the tree after the Coding Agent's fix for code-review M-07.1, which landed during this review. It changes `layout.css` lines 161-177 (a `:has()` pin) and the footer comment and token in `index.html`/`layout.css`. `components.css` is unchanged between v1 and v2. At the end of the review, v2 was byte-identical to the repo `site/`.
- No repo source files were modified. The servers and browsers were stopped at the end.

## Verdicts

| Task | Verdict | Summary |
|---|---|---|
| P4-07 Header and primary nav | **FAIL** | **AC8 fails** (D1): when `aria-current="true"` is set on the Contact pill, nothing visible changes. The bar's offset rule loses on specificity, so the bar is painted inside the pill in the pill's own color. **AC7 failed in v1** (D2, the same issue as code-review M-07.1): Shift+Tab or wrap-around Tab focused the brand link while it was off-screen. **D2 is fixed in v2** (verified). Every other AC passes at all widths, with JS on and off. |
| P4-08 Footer | **PASS** | All 5 ACs pass. The GitHub link is **pending rename** (RAID D5), not broken. |

Wave verdict: **FAIL (P4-07 only)**. P4-08 can proceed. P4-07 needs one specificity fix (D1), then a re-check of AC8.

## Budgets and cross-cutting checks

| Metric | Measured (v1 and v2) | Target / cap | Result |
|---|---|---|---|
| Requests (first load, cache off) | **16**: HTML, 2 fonts, 6 CSS, `main.js`, 5 modules, `/favicon.ico`. 0 third-party. | ≤ 12 / 15 | Over the cap by 1. **Unchanged** by this wave (R22, O1 of wave 1b/1c). |
| CSS total (uncompressed) | v1 23,102 B; **v2 23,790 B** (wave 1c was 16,040 B) | ≤ 20 KB (20,480 B) / 30 KB | **Over the target** by 3,310 B. Under the cap. See O2. |
| HTML | v2 7,707 B | ≤ 45 KB | PASS |
| JS | 1,701 B (unchanged) | ≤ 8 KB | PASS |
| Console messages, CSP violations, exceptions, Audits issues (1440, JS on, 6 s wait) | 0 / 0 / 0 / 0 (v1 and v2) | 0 | PASS |
| JS off (`Emulation.setScriptExecutionDisabled`) at 320, 375, 768, 1024, 1440 | The header, all 7 links, the 8 sections and the footer render. The toggle stays hidden. The layout is identical to JS on, because `nav.js` is still a stub. | readable | PASS |
| `prefers-reduced-motion: reduce` | `matchMedia` true. No transition or animation is left on any header or footer element. Without the preference, only the Contact pill has `color, background-color, box-shadow 0.15s` (from `.button`). | off/minimal | PASS |
| Horizontal page overflow | `scrollWidth == clientWidth` at 320, 375, 768, 1024 and 1440, with JS on and off. 0 elements extend past the viewport (the nav scroller's own children are excluded). | none | PASS |

### Measured anchor landing offset (R24)

Each nav link was clicked from `scrollY = 0` (v1 and v2 give identical results, with JS on and off):

| Width | Pinned band | Target section top | Gap below band | Notes |
|---|---|---|---|---|
| 320 | 0–64 | 143.6–144.4 px | **80 px** | `#about` starts at y 64 (near top) and also lands at 144 |
| 768 | 0–64 | 143.8–144.3 px | 80 px | For `#about` the header is only partly stuck (bottom 87): gap 57 |
| 1440 | 0–64 | 143.2–144.3 px | 80 px | |

- `#contact` lands lower (gap 158–202 px) only because the page ends there (`scrollY = max`). This is stub content, not a defect.
- No target is ever under the header.
- R24 is unchanged: `scroll-padding-top: 64px` plus `scroll-margin-top: 80px` gives 144 px, against the ~80 px intended. This needs the Architect's decision.

## Test matrix: P4-07

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | DOM and AX tree | `header` > brand `a[href="#top"]` "Nvard Baghdasaryan" (`#top` = hero section, exists). `nav.site-nav[aria-label="Primary"]` > `ul#site-nav-menu[data-js="nav-menu"]` with 7 links in order: About, Experience, Projects, AI, Work with me, How it's built, Contact → `#about #experience #projects #ai #services #how-built #contact`. AX tree: `banner`, `navigation "Primary"`, `list`, 7 named links, `main`, `contentinfo`. The P4-26 slot comment is present. | PASS |
| AC1 | Each link lands on its section | All 8 header links (including the brand) set the correct `location.hash` and scroll the matching `<section>` into view (see R24 table). | PASS |
| AC2 | Contact style | `.button.button--primary.site-nav__cta`: bg `rgb(157,140,255)`, text `rgb(11,13,18)` = 7.06:1, `border-radius: 999px` (= `--radius-pill`), 87.6×44. Hover: bg `rgb(183,170,255)` = 9.45:1. | PASS |
| AC3 | Height and sticky (scrolled to 1500 and to the end) | **≥ 64em (1024, 1440):** one row, header 64 px, `position: sticky; top: 0`, stays at 0–64. **< 64em (320, 375, 768):** two rows of exactly 64 px (header 128), `top: -64px`. Once scrolled, the header rect is −64…64: the brand row scrolls away and only the 64 px link row stays pinned. bg `rgb(11,13,18)` (`--color-bg`), z-index 100. | PASS (the two-row variant was accepted by code review, D1. The pinned band is exactly `--header-h`.) |
| AC3 | Contrast | Brand 17.65:1; links (muted) 9.02:1; link hover 17.65:1; brand hover (accent-strong) 9.45:1; Contact 7.06 / hover 9.45:1. Focus ring signal on bg 11.43:1. | PASS |
| AC4 | Toggle markup | `button.nav-toggle[type=button][data-js=nav-toggle][aria-expanded=false][aria-controls=site-nav-menu][hidden]`. SVG has `aria-hidden="true" focusable="false"`. Name "Menu" comes from a `.u-visually-hidden` span. | PASS |
| AC4 | Toggle hidden with JS off and on (stub) | `display: none` at all 5 widths. `.focus()` fails: activeElement unchanged, 0 client rects. **Not in the AX tree** (no `button` node). Never reached by Tab. | PASS |
| AC5 | 320 and 375, JS off | All 7 links sit in one row (top 74, height **44**) inside `ul` with `overflow-x: auto` (scrollWidth 642 > clientWidth 304 / 359). Page has no horizontal scroll. Tabbing scrolls the row (scrollLeft 0 → 210 → 338) so every link is reachable. | PASS (see O3, O4) |
| AC6 | 1024, 1440 | Brand left and links inline right on the same 64 px row. List `overflow: visible`, all 7 links fully visible. Toggle hidden. | PASS |
| AC7 | Forward Tab, whole page (5 widths × JS on/off) | Skip link → brand → About → Experience → Projects → AI → Work with me → How it's built → Contact → LinkedIn → GitHub → Email → Built-by. The toggle is skipped. Every stop has `:focus-visible` with `2px solid rgb(79,216,235)`, offset 3px. No stop is hidden behind the pinned band. No traps. | PASS |
| AC7 | Shift+Tab from About while scrolled (y = 1500), and Tab wrap-around from the footer, < 64em | **v1:** the brand gets focus at **top −54, bottom −10**, fully off-screen, at 320, 375 and 768, with JS on and off. Chrome scrolls 1500 → 1086 but the stuck row does not move. **v2:** brand at top 10, bottom 54, visible; the header pins at `top: 0` only while the brand has focus. Leaving the header returns it to −64 (LinkedIn then at 571–615 in a 700 px viewport, clear of the band). | **v1 FAIL (D2) → v2 PASS** |
| AC8 | `aria-current="true"` set by hand on Experience | Text goes muted → `rgb(242,244,248)`, and a 2 px × 75 px bar in accent (7.06:1 on bg) appears 4 px under the link. Pixel check at 1440: the bar is at y 48–49. Distinct by more than color. | PASS |
| AC8 | `aria-current="true"` set by hand on Contact | Text color unchanged. The `::after` computes `bottom: 4px` (not the intended −8px), so the accent bar is painted **inside** the accent pill (1.00:1). Pixel column x = 1220: y 44–53 is pill fill, y 54–61 is bg. No bar is visible. Screenshot `shots/aria-current-1440.png`. | **FAIL (D1)** |
| 2.5.8 | Target sizes | Brand 175–194 × 44; links 37.8–115.7 × 44 (the narrowest, "AI", is 37.8 wide, but its spacing from neighbours meets 2.5.8). Contact 87.6 × 44. Toggle (when shown) 44 × 44. | PASS |

### P4-21 enhanced state (simulated: `.is-enhanced` added, `hidden` removed, `aria-expanded` toggled)

| State | Measured |
|---|---|
| Collapsed, 320 and 768 | One 64 px row, `top: 0`. The toggle is 44×44 at the right with a 1px `--color-border-strong` border. The list is `display: none`, so **the Contact CTA is not rendered (0 client rects)**. This confirms **RAID R26**: the story says "Contact always visible", but below 64em with JS the CTA hides inside the closed panel. Screenshot `shots/enh-collapsed-320.png`. |
| Expanded, 320 and 768 | A full-width panel under the header (0–320 × 64–445). bg `--color-surface-2` `rgb(26,30,39)` with `--shadow-2`. Links are stacked, each 44 px tall, at a 48 px pitch. The Contact pill sits last, with an 8 px top margin. Text 15.15:1, muted 7.74:1 (§4.2). No horizontal scroll. Tab order: skip → brand → Menu → 7 links → footer. Looks tidy (`shots/enh-expanded-320.png`). |
| Expanded, 568×320 (landscape phone) | Panel bottom is 445 against a viewport height of 320, and the panel is `overflow: visible` inside a sticky header. **Contact (376–420) and "How it's built" are below the viewport and cannot be scrolled into view.** Focusing Contact leaves it at top 376 (`shots/enh-landscape-568x320.png`). See O6: this is for P4-21. |

## Test matrix: P4-08

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Content | "© 2026 Nvard Baghdasaryan"; LinkedIn `https://www.linkedin.com/in/nvard-baghdasaryan` (matches brief §8 line 140); GitHub `https://github.com/nvardbaghdasaryan`; Email `mailto:…?subject=Portfolio%20inquiry` (ADR 0006); "Built by a 10-agent AI SDLC, directed by Nvard" → `#how-built`. | PASS. **GitHub link: pending rename** (RAID D5, P4-36). Not broken; not opened from here. |
| AC2 | Attributes and targets | 0 `target=` in the whole `index.html`. Every link has visible text. LinkedIn 55.7×44, GitHub 45.7×44, Email 44×44, Built-by 288×44.8 (two lines at 320) / 307.6×44. | PASS |
| AC3 | 320 | The items stack: copyright (y 2208), the link row (y 2239, 3 links on one row), then built-by (y 2291, wraps to 2 lines). No overflow. `shots/footer-320-js1.png`. | PASS |
| AC3 | ≥ 48em | At 768: copyright, then links at the right on row 1, and built-by on row 2. At 1024 and 1440: one row (copyright · links · built-by), `space-between`. `shots/footer-1440-js1.png`. | PASS |
| AC4 | grep of the footer region | No `tel:`, no `nanchik`, no 6+ digit run, no `+374`. | PASS |
| AC5 | Contrast | Muted `rgb(169,177,193)` on `rgb(11,13,18)` = 9.02:1 (copyright and links). Hover `--color-text` 17.65:1. Links are underlined (base). Focus ring 11.43:1. | PASS |
| Keyboard | Tab | All 4 footer links reachable in DOM order, each `:focus-visible`, 2px signal ring, not obscured (pinned band 0–64, links at 570+). | PASS |

## Defects

### D1 (Medium, blocking P4-07 AC8): the Contact pill shows no current-state indicator

- **File:** `site/assets/css/components.css`, block `nav-toggle`, the rule `.site-nav__cta[aria-current="true"]::after { inset-block-end: calc(-1 * var(--space-2)); }`.
- **Cause:** that selector has specificity (0,2,1). It loses to `.site-nav a[aria-current="true"]::after` at (0,2,2), so `inset-block-end` stays `var(--space-1)` (4 px). The 2 px accent bar is drawn inside the accent pill and cannot be seen. The text color does not change either, because `.site-nav__link[aria-current]` does not match the CTA.
- **Steps to reproduce:**
  1. Serve `site/` and open it at 1440×400.
  2. In the console, run `document.querySelector('.site-nav__cta').setAttribute('aria-current','true')`.
  3. Nothing changes visually. `getComputedStyle(cta,'::after').bottom` is `4px`.
- **Expected:** a visible bar 8 px below the pill.
- **Fix:** raise the specificity, for example `.site-nav .site-nav__cta[aria-current="true"]::after` or `.site-nav a.site-nav__cta[…]::after`.
- **Re-check after the fix:** at 320 the bar must stay inside the nav scroller. The link bottom is 118 and the list bottom 128, so a bar at 118 + 8 = 126 fits.

### D2 (Major, P4-07 AC7, v1 only, FIXED in v2): brand link focused while off-screen below 64em

- **Steps to reproduce (v1):**
  1. At 320 (or 768), scroll to 1500.
  2. Focus About.
  3. Press Shift+Tab. The brand gets focus at top −54, bottom −10, off-screen, with JS on or off. The same happens on Tab wrap-around from the footer.
- **v2 result:** `layout.css:161-177` (`.site-header:has(.site-header__brand:focus) { inset-block-start: 0 }`, with a `:focus-within` fallback) gives brand top 10 at 320, 768 and 1024. The header returns to −64 when focus leaves.
- **Status:** closed. This is the same issue as code-review M-07.1.

## Observations (non-blocking)

- **O1 (Medium, Architect/PM, carried over): 16 requests against a cap of 15 (R22).** This wave did not change it.
- **O2 (Medium, Architect): CSS is now 23,790 B, over the 20 KB target.** This wave added 7.75 KB (16,040 → 23,790). The 30 KB cap still has 6.9 KB of headroom, and about 10 section and component tasks remain (Hero, Expertise, Experience, Projects, Services, Contact, motion). Re-budget now, or plan a trim, before the Sprint 1 review.
- **O3 (Medium, PM/Nvard, related to R26): no visual cue that the no-JS nav row scrolls at 320 and 375.**
  - "AI" ends at x 307.8, and the next link starts at 311.7, against a clip edge of 312. So nothing is partly cut off to hint that more links follow, and no scrollbar is drawn (`scrollbar-width: thin` with overlay scrollbars; `shots/top-320-js0.png`).
  - "Work with me", "How it's built" and **Contact** are off-row on first paint. The story's "always-visible Contact button" is therefore not met below 64em without JS (and with JS until P4-21 ships).
  - AC5 is met as written, because the row is scrollable.
  - Suggestion: an edge fade mask, or a slight peek of the next item.
- **O4 (Low): a focused nav link can be partly clipped inside the scroller.** Chrome does not scroll a link that is already partly visible.
  - At 320, "How it's built" is at 221–332 against a row edge of 312: 20 px is clipped, including the ring's right side.
  - At 375, "Work with me" is at 312–427 against an edge of 367: about half the label is clipped.
  - 2.4.11 (AA) is met because the link is not entirely hidden, but 2.4.12 (AAA) is not.
  - The `scroll-padding-inline` on the list does not trigger a scroll.
  - Consider adding `scroll-snap`, or a small focus handler in P4-21.
- **O5 (Low, Architect): R24 anchor offset is still 144 px** (80 px empty band under the pinned bar). Measured above.
- **O6 (High for P4-21, not a P4-07 defect): the expanded mobile panel cannot be scrolled.** On short viewports (568×320 landscape), the last links, including Contact, are unreachable and stay off-screen when focused. P4-21 should give the open panel `max-block-size: calc(100dvh - var(--header-h)); overflow-y: auto;`, or an equivalent.
  - Also minor: the panel's link text starts at x 28 (12 px link padding), while the brand starts at x 16. Consider aligning them.
  - R26 is confirmed: Contact is hidden while the panel is closed.
- **O7 (Info): code-review m-07.2 (a vertical scrollbar in the nav row with classic scrollbars) could not be reproduced here.** Headless Chrome draws only overlay scrollbars, even with `--hide-scrollbars=false`. The list measured `offsetHeight = clientHeight = scrollHeight = 64` at 320, 375 and 768. The main session should check it in a real browser with macOS "Show scroll bars: Always".
- **O8 (Info):** the `.site-nav__list` `margin-inline: -8px` / `padding-inline: 8px` pair lets the focus ring show at both row edges. Verified: the About ring is not clipped at x 16 − 5.

## Test-environment notes

- The tree changed during the review (the M-07.1 fix). All P4-07 and P4-08 checks were re-run on v2: layout, Tab order (forward and reverse), landing offsets, aria-current, console/CSP and requests. The results match v1 except for D2, which is now fixed, and the CSS size.
- Firefox and Safari were not tested (none available headless). `:has()` in the D2 fix needs Firefox 121+ and Safari 15.4+. The `@supports not selector(:has(*))` fallback covers older browsers, but it was not exercised here.

## Re-check v3 (2026-12-20, P4-07 only)

**What was tested.** A frozen copy of the current `site/` (`qa-1d/site-v3/`), served on port 8825. The server and browser were stopped afterwards.

**What changed since v2.** Only `components.css` block `nav-toggle` changed: the selector is now `.site-nav a.site-nav__cta[aria-current="true"]::after` (0,3,2). CSS total is 24,022 B (O2 still applies).

| Check | Measured | Result |
|---|---|---|
| AC8: Contact, 1440 | `::after` `bottom: -8px`, 61.6×2 px, accent. The bar is at y 60–62, under the pill (pill 10–54), inside the 64 px row. Pixel column x 1220: y 59–60 accent `(157,140,255)` on bg. Bar on bg is 7.06:1. Pill text stays on-accent (7.06:1), as intended. | PASS |
| AC8: Contact, 320 (row scrolled to Contact) | Bar at y 124–126, under the pill (74–118), inside the scroller (64–128), so it is not clipped. It is visible in the pixels and in `shots/v3-current-320-contact.png`. | PASS (see note) |
| AC8: Experience, 320 / 1440 | Text muted → `rgb(242,244,248)`, plus a 75×2 px bar 4 px under the link (y 112–114 / 48–50), 7.06:1. Pixels confirmed. | PASS |
| D2 / M-07.1 | Scrolled to 1500, About focused, Shift+Tab: the brand is at top 10, bottom 54, at 320, 768 and 1024 | PASS (still fixed) |
| AC5 / AC6 regression (320, 375, 768, 1024, 1440, JS on and off) | Below 64em: header 128 (two rows), `top: -64px`, list `overflow-x: auto`. At 64em and up: header 64, list inline. All link heights are 44. The toggle is `display: none` everywhere. | PASS |
| Page overflow | `scrollWidth == clientWidth` at all 10 combinations | PASS |
| Console / CSP / exceptions / Audits | 0 / 0 / 0 / 0. 16 requests, all same-origin (R22 unchanged). | PASS |

**Note (Info).** At 320, right after the row has been scrolled, Chrome's overlay scrollbar thumb is drawn for a moment over the bottom 6 px of the scroller (y 122–128). It sits on top of the Contact bar, which shows through blended as `(206,198,255)`. The thumb then fades out. This is not a defect. The screenshot also shows that the overlay scrollbar appears only while the row is scrolling, which supports O3.

**Updated verdict: P4-07 PASS.** D1 and D2 are closed. P4-08 stays PASS. **Wave 1d: PASS.** Observations O1–O8 are unchanged and do not block.
