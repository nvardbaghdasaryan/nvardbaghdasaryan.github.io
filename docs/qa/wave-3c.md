# QA & Accessibility Report: Wave 3c

- Branch: `feature/wave-3c`. The changes are uncommitted in the working tree and were compared with `main` at `7dc38a9`.
- Task: P4-31 (responsive and cross-browser pass)
- Date: 2026-12-22
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome and headless Microsoft Edge, driven over the DevTools protocol with the Python client from earlier waves. Used for: element boxes, computed styles, `Log`/`Runtime`/`Audits` events, a `securitypolicyviolation` listener added before page scripts, `Network` events, a `PerformanceObserver` for CLS, disabled scripts, `prefers-reduced-motion` emulation, touch emulation with real touch events, real `Tab`/`Enter`/`Escape` key events, and `Page.setFontSizes` for text-only zoom.
  - Frozen copies in a scratchpad folder (`qa-3c/`): the working-tree `site/` (port 9120) and `main` (`git archive HEAD site`, port 9121). Browser debug ports 9520–9530. Ports 8640 and 8765 were not used. Both servers and every browser were stopped at the end.
  - The repo guard script `.github/scripts/pr-checks.sh` on the working tree: PASS.
  - Not run: Lighthouse, axe, the W3C validator (release checks), Safari (Nvard's manual check), Firefox (not installed) and real phones. Nothing was downloaded or sent to an outside service.
- Scratch work: scripts `t1.py` to `t5.py` and `diff.py`, with output in `t*-chrome.*` and `t*-edge.*`.
- This report is the only repo file I changed. Nothing was committed.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-31 Responsive and cross-browser pass | **PASS** | AC1 met in Chrome and Edge at all 7 widths, with JS on and off. There is no horizontal scroll, no element past the viewport, no clipped text and no overlapping text. The section layouts match §7. The Contact heading gap is now 48 px at every width, the same as the other 7 sections (it was 64 to 72 px). An element-box diff against `main` (all elements × 7 widths × JS on/off × 2 browsers) found no change at normal size outside Contact. The only other changes are the height of `main` and a uniform shift of the footer by the size of the Contact gap reduction. AC4 and AC5 are met. CLS is 0 at all 7 widths. There are 0 console, CSP or Audits errors. A first load makes 16 requests. Reduced motion works. AC2 and AC3 are PARTIAL by agreement: Safari is Nvard's manual check, and Firefox and real phones are not available. The CSS overrun (29,361 B) is allowed by Nvard. |

**Wave 3c: 1 PASS, 0 FAIL.** There are no Critical, Major or Minor defects. Observations O1 to O4 are below.

## Budgets and cross-cutting checks

| Check | Result | Status |
|---|---|---|
| CSS total (`wc -c`) | 29,361 B (+159 B: `sections.css` +118, `components.css` +41). 689 B over the 28,672 B target and 1,359 B under the 30,720 B cap. Allowed by Nvard (2026-12-22) for P4-30/P4-31 fixes. RAID R33 is updated in the working tree | PASS (overrun noted) |
| JS | Unchanged from `main` (no diff under `assets/js/`) | Unchanged |
| HTML | 32,170 B (+8 B: ` contact` class) | PASS |
| Requests, first load | **16** with a fresh profile (Chrome and Edge, at 375 mobile and at 1440). All same-origin, all 200, 0 third-party. Later loads in the same profile make 15 because the browser caches the favicon outside the page cache, the same as in earlier waves | PASS |
| Transfer, first load | 144.0 KB at 1440 (budget ≤ 200 KB) | PASS |
| Console / CSP / exceptions / Audits issues | 0 on load at 1440, 375 and 320. 0 after scrolling the whole page at all 7 widths. 0 in every layout run (7 widths × JS on/off × 2 sites × 2 browsers), every landscape menu run and every reduced-motion run. The CSP listener recorded 0 events | PASS |
| CLS (whole page scrolled, default motion) | 0 at 320, 375, 768, 1024, 1280, 1440 and 1920 (Chrome and Edge) | PASS |
| `pr-checks.sh` | PASS | PASS |

## P4-31: acceptance criteria

### AC1 Widths, JS on and off: MET (Chrome, Edge)
Method: load, scroll the whole page so every reveal runs, wait 1.8 s, then measure. JS off means scripts were disabled for the load.

| Width | Page scroll width (JS on / off) | Elements past viewport | Clipped text (`overflow` ≠ visible and `scrollWidth` > `clientWidth`) | Overlapping text boxes | §7 spot check |
|---|---|---|---|---|---|
| 320 | 320 / 320 | 0 | 0 | 0 (see note) | toggle; hero 1 col; stats 2; relay 1 |
| 375 | 375 / 375 | 0 | 0 | 0 (see note) | as 320 |
| 768 | 768 / 768 | 0 | 0 | 0 | toggle; hero 2 cols; stats 3; relay 1 |
| 1024 | 1024 / 1024 | 0 | 0 | 0 | inline nav; hero 2 cols; stats 6; relay 8 |
| 1280 | 1280 / 1280 | 0 | 0 | 0 | as 1024; container 1152 px (72rem) |
| 1440 | 1440 / 1440 | 0 | 0 | 0 | as 1280 |
| 1920 | 1920 / 1920 | 0 | 0 | 0 | as 1280 |

Note: with JS off at 320 and 375, my pairwise check flagged 2 nav links that pass under the Contact pill. This is a false positive, and `main` shows the same. The links are inside the no-JS nav row's horizontal scroller (`overflow-x: auto`, right edge 212 px), which clips them before the pill starts (216 px). A hit-test at the pill returns the pill.

### Contact gap and no change outside Contact: MET
Heading bottom to the next element top, in every section:

| Width | About … How it's built (7 sections), branch and `main` | Contact, `main` | Contact, branch |
|---|---|---|---|
| 320 / 375 | 48 | 64 | **48** |
| 768 | 48 | 67.7 | **48** |
| 1024 | 48 | 70.2 | **48** |
| 1280 / 1440 / 1920 | 48 | 72 | **48** |

The results were the same with JS on and off and in both browsers.

Box diff: every element in `body` (same element count on both sites) was compared by document-relative left, top, width and height at 0.1 px, at 7 widths, JS on and off, in Chrome and Edge. In every one of the 28 comparisons:
- 17 changed boxes are inside `#contact`.
- 1 changed box is `main` (its height).
- 12 changed boxes are the footer and its children. Each one only moves up, by the exact Contact reduction: 16 px at 320/375, 19.7 px at 768, 22.3 px at 1024, and 24 px at 1280 and up. Left, width and height are identical.
- **0 other differences.** Hero and timeline boxes are identical, so F2 and F3 do not change anything at normal size.

### AC4 Long words at 320 px: MET (Chrome, Edge)
- Hero name "Nvard Baghdasaryan": 1 line, text right edge at 289 px inside a 304 px content box. At 375: 1 line, 303 px.
- Header brand: 1 line, right edge at 191 px.
- Email: 2 lines at 320 (right edge 299.6 px, box 304 px, `scrollWidth` = `clientWidth`), and 1 line at 375. Neither one overflows.

### AC5 Landscape menu: MET (Chrome, Edge emulation)
I used 568 × 320 and 640 × 360 at DPR 2 with mobile and touch emulation, and opened the menu with a touch tap, both from the top of the page and from mid page.

| Check | 568 × 320 | 640 × 360 |
|---|---|---|
| Panel bounds | 128–320 (top), 64–256 (mid). It never goes past the viewport bottom | 128–360 / 64–296 |
| Panel scrolls itself | `overflow-y: auto`, content 324 px in 191 px | 324 px in 231 px |
| Touch swipe up | Panel `scrollTop` 133, page moved 0 px. "Projects" to "How it's built" are each the topmost element at their centre | `scrollTop` 93, page 0 px. Same result |
| Touch swipe back | `scrollTop` 0. "About" to "AI" reachable | `scrollTop` 0. "About" to "Work with me" reachable |
| Tap the last link after the swipe | `#how-built`, menu closed | same |
| Keyboard (`Enter` on Menu, then `Tab` × 7) | `aria-expanded="true"`. All 6 links, then Contact. Each link is focus-visible and inside the visible part of the panel | same |
| `Esc` | Closes the menu (`false`), focus returns to the toggle | same |

All 6 links can be reached by touch and by keyboard.

### AC6 Fixes in owning blocks and screenshots linked: MET
- `git diff` confirms each fix is in its owning block. F1 is in `index.html` `region:contact` (class only) and `sections.css` `block:contact`. F2 is in `block:hero`. F3 is in `block:timeline`. No token or other block changed. The new selector uses a class hook, not an ID.
- All 19 screenshots linked from `docs/qa/P4-31.md` exist.

### AC2 and AC3 Browsers and console: PARTIAL by agreement (not a FAIL)
Chrome and Edge, on desktop and with phone emulation, are covered above. Desktop Safari is Nvard's manual check (see below). Firefox and real phones are untested, as Nvard decided on 2026-12-22. Emulation uses the same Blink engine, so iOS WebKit behaviour is not covered.

### Reduced motion: PASS
With `prefers-reduced-motion: reduce` emulated at 1440 and 375, in Chrome and Edge:
- 0 running animations on load and while scrolling the whole page.
- 0 elements with a transition or animation.
- All 24 `[data-reveal]` elements have opacity 1 without scrolling.
- The relay shows all 8 steps at opacity 1.
- `scroll-behavior` is `auto`, and the progress bar has no animation.
- 0 errors.

### Routed item: text-only 200% at phone widths (re-test)
Page scroll overflow, `main` → branch: 88 → 61 px at 320, 33 → 6 px at 375, and 0 → 0 at 768 and 1280. The remaining overflow comes only from the header brand (RAID I5, accepted). The hero name now breaks inside the column. Timeline rows passed the viewport edge by 12 px on `main` at 375 and now sit 32 px inside it.

## Spot-check of `docs/qa/P4-31.md`
- The fix log, the byte counts (sections +118, components +41, HTML +8, CSS total 29,361 B), the gap values, the AC4 numbers (289 / 299.6 px) and the AC5 numbers (scrollTop 133 / 93, panel 64–256, 324 in 191) all match my independent measurements.
- The statement "no change at normal size outside Contact" is confirmed, with the footer and `main` noted correctly.
- The doc contains no absolute local paths and no local username. It refers only to "a scratchpad folder".
- Screenshots: I opened `top-320`, `contact-1440` and `textzoom200-320-hero-after`. They show page content only (public name and approved email) with no browser chrome. A `strings` scan of all 19 PNGs found no text chunks, paths or username. The largest file is 134 KB.
- See O1 and O2 for two small number mismatches.

## Safari layout add-on in `docs/qa/P4-30.md`: clear
The 4 steps are short and in plain language, and each one says what she should see. They use the same local URL as the main checklist, and they cover AC1 widths, AC4 (name and email), the relay and the menu. The note about the progress bar correctly sets the expectation (R14). One limit is in O3.

## Observations (no action required for PASS)
- **O1 (doc accuracy, P4-31.md F3 row):** the doc says the timeline rows were "33 px wider than the viewport at 375". I measured the rows' right edge 12 px past the viewport on `main`. The 33 px is the whole-page overflow, which the hero name causes. The fix works either way. The PM may correct the wording.
- **O2 (doc accuracy):** the 19 PNGs total 998,617 bytes (about 975 KiB). The doc and the task log say 947 KB. This is cosmetic.
- **O3 (Safari add-on coverage):** a macOS Safari window normally cannot be made as narrow as 320 px. Step 1's "as narrow as it goes" therefore checks Safari's minimum window width, not 320 or 375. This is acceptable because AC4 at 320 is covered in Chrome and Edge. Nvard could optionally use Safari's Responsive Design Mode if she already has the Develop menu on. Agents must not change that setting.
- **O4 (carry-over):** RAID I5 (the header brand at text-only 200% on 320/375) stays open as an accepted limitation. It is outside WCAG's required cases.
