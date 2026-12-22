# QA & Accessibility Report: Wave 3b

- Branch: `feature/wave-3b`. The changes are uncommitted in the working tree and were compared with `main` at `12d0c79`.
- Tasks: P4-30 (accessibility hardening pass), P4-33 (content integrity and privacy audit)
- Date: 2026-12-22
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol with the Python client from earlier waves. It gave computed styles, real `Tab`, `Shift+Tab`, `Enter` and `Escape` key events, mouse events, screenshots, `Log`/`Audits`/`Network` events, the accessibility tree, `prefers-reduced-motion` emulation, disabled scripts, `Page.setFontSizes` (text-only zoom), device-scale emulation (page zoom) and a `PerformanceObserver` for CLS.
  - A frozen copy of the working-tree `site/` (port 9110) and a copy of `main` (`git archive HEAD site`, port 9111) for before/after comparisons. Chrome debugging ports 9510–9519. Ports 8640 and 8765 were not used. Both servers and every browser were stopped at the end.
  - The repo's guard script `.github/scripts/pr-checks.sh`, run on the working tree. Result: PASS.
  - Lighthouse, the axe extension and the W3C validator were not run. VoiceOver and Safari were not run (Nvard's manual check, see below). Nothing was sent to outside services, nothing was downloaded, and no external link was opened.
- Scratch work is in a scratchpad folder (`qa-3b/`). The scripts are `t1.py` to `t7.py`, the output is in `t*.out` and the screenshots are in `shots/`.
- This report is the only repo file I changed. Nothing was committed. `private/` was read only, for the P4-33 spot-check.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-30 Accessibility pass | **PASS** | F1: the header-focus jump (RAID I4) is gone. Each `Tab` into the header scrolled the page by 408 px on `main` and scrolls it by 0 px on the branch, at 320, 768, 1024 and 1440, JS on and off. Anchors and the skip link still land at 80 px ±1. F2: every nav link is at least 44 × 44. Labels are centred in the row and left-aligned in the mobile panel. F3/F4: both card pairs line up at 768, 1024 and 1440, and nothing changes below 48em (0 layout differences from `main` at 320, 375 and 700). F5: the three relay names have 8 px between them at 1024 and 1440. 0 console or CSP errors, CLS 0, 16 requests, no horizontal overflow from 320 to 1440. The CSS is 29,202 B. That is over the 28,672 B target, which Nvard allowed on 2026-12-22, and under the 30,720 B cap. AC3 still needs Nvard's Safari and VoiceOver check. The checklist is usable, but step 5 should be rewritten before she runs it (C1). |
| P4-33 Claim and privacy audit | **PASS** | `index.html` changes only 2 evidence comments. The rendered page is identical to `main` (0 layout differences, same element count). The privacy greps re-run clean: no `tel:`, no country code, no local username in `site/` or `design/`. All 45 evidence comments contain IDs only. 10 claims spot-checked against `private/cv-evidence.md` all match their IDs. |

**Wave 3b: 2 PASS, 0 FAIL.** There are no Critical, Major or Minor defects. Observations O1 to O4 and checklist comments C1 to C5 are below.

## Budgets and cross-cutting checks

| Check | Result | Status |
|---|---|---|
| CSS total (`wc -c`) | 29,202 B (was 28,660 B, +542 B). `base.css` 4,240 → 4,373 (+133); `components.css` 10,173 → 10,582 (+409); others unchanged. 530 B over the 28,672 B target, 1,518 B under the 30,720 B cap. Allowed by Nvard's 2026-12-22 decision (§8.2 rule 3 as amended). **Per rule 3, QA records the overrun: PM, please log it in the RAID log (AR-11 / R28)** | PASS (overrun noted) |
| JS total | 8,389 B, unchanged since wave 3a | Unchanged |
| HTML | 32,162 B (+7 B: two comment edits) | PASS |
| Requests, first load | 16, all same-origin, all 200, 0 third-party. Later loads in the same profile make 15 requests because the favicon is cached, as in earlier waves | PASS |
| Transfer, first load | 143.8 KB (budget ≤ 200 KB) | PASS |
| Console / CSP / exceptions / Audits issues | 0 at 1440, 375 and 320 on load. 0 after scrolling the whole page at 5 widths. 0 in every other script run | PASS |
| CLS (whole page scrolled) | 0 at 1440, 1024, 768, 375 and 320 | PASS |
| Horizontal overflow | `scrollWidth − clientWidth` = 0 at 320, 360, 375, 414, 480, 600, 768, 900, 1024, 1280 and 1440, with JS on and with JS off. With JS off below 600 px, nav links extend past the viewport only inside the nav row's own horizontal scroller, which is the designed row. The page itself does not scroll | PASS |
| OG assets after the `outline.c` change | `git diff` against HEAD shows no change to `design/og-image.svg` or `site/assets/img/og-image.png`. SHA-1 `ac6a2323…` and `9d43009d…`, PNG 36,237 B | PASS |
| Code checks (AC4, AC2) | 0 raw `44px`; 0 `calc(var(--space-7) - var(--space-1))`; 0 `scroll-margin`; `z-index` only as `var(--z-header)` and `var(--z-skip-link)`; `scroll-padding-top` only on `html` (`base.css` l.38 and the F1 rule l.42–44) | PASS |
| `pr-checks.sh` | PASS | PASS |

## P4-30: re-test of the fixes

### F1: header-focus jump (RAID I4) and the 80 px landings

Method: the page was scrolled to `scrollY` 3000. Then (a) the skip link was focused without scrolling and `Tab` was pressed through every header item, and (b) a link in `main` was focused without scrolling and `Shift+Tab` was pressed back through the header. The scroll change was recorded at each stop. Each run used two motion modes: emulated `reduce`, and default smooth scrolling with 2.2 s waits. Results were the same in both modes. The same script on `main` checks that the test can detect the bug.

| Width | JS | Header stops | Scroll change per stop, branch | Same test on `main` |
|---|---|---|---|---|
| 320 | on | brand, Menu, Contact | 0, 0, 0 (both directions) | −408, −816, −1224 |
| 768 | on | brand, Menu, Contact | 0, 0, 0 | −408, −816, −1224 |
| 1024 | on | brand, 6 links, Contact | 0 at all 8 stops | −408 per stop, down to −3000 |
| 1440 | on | brand, 6 links, Contact | 0 at all 8 stops | −408 per stop |
| 320, 768, 1024, 1440 | off | brand, 6 links, Contact | 0 at all 8 stops | −408 per stop |

**The I4 jump is fixed.**

Landings (each nav link and the Contact pill activated with `Enter`, starting from `scrollY` 0 and from 3000):

| Width | JS on | JS off |
|---|---|---|
| 320 | All 7 targets 79.5–80.5 from both starts | Same |
| 768 | 79.8–80.5. `#contact` 115.6 at maximum scroll (known, wave 2b N4) | Same |
| 1024 | 79.5–80.4. `#contact` 119 at maximum scroll (N4) | Same |
| 1440 | 79.6–80.4, including `#contact` | Same |

- Skip link: `#main` gets focus. It lands at 80 px (`scrollY` 48) below 64em. At 1024 and 1440 it lands at 64 px with `scrollY` 0, which is the top of the document (wave 2a0 N1, unchanged).
- Mouse click on a nav link (1440, JS on and off): lands at 80. After activation `document.activeElement` is `body` and `scroll-padding-top` reads 80px. Chrome moves focus out of the header before it scrolls to the fragment, so F1 does not affect landings in Chrome. See O2 for other browsers.
- Tab targets in `main`:
  - Partly hidden targets: I put each focusable in `main` with its top at 40 px, under the header, then moved focus back onto it with `Shift+Tab`. **80 of 80 cases landed at 80 px ±1**: 10 targets × 4 widths × JS on/off.
  - Full `Tab` and `Shift+Tab` passes through `main`: 0 stops hidden under the header or clipped at the bottom, at every width and JS state.
  - Targets that were fully off screen are centred by Chrome (410–418 px), not placed at 80 px. The numbers are identical on `main` (O1).
- One offset mechanism (PM question): **I confirm the PM's reading.** There is one property, `scroll-padding-top` on `html`, with a conditional value of 0 while focus is inside the header. There is no `scroll-margin` anywhere. The architecture text in §3.4/§6.2.1 still names only the 80 px value. Recording the conditional value there is an optional doc follow-up for the Architect.

### F2: nav link widths

| Context | Widths | Result |
|---|---|---|
| Row, ≥ 64em, JS on (1024, 1440) | About 64.2, Experience 99.1, Projects 78.6, **AI 44.0**, Work with me 115.7, How it's built 111.0; all 44 tall | All ≥ 44 × 44. `justify-content: center`. AI label centred (15.1 px each side) |
| JS-off row (320, 375, 768, 1024, 1440) | Same widths | All ≥ 44 × 44, centred |
| Mobile panel, JS on (320, 375, 768) | Same widths | All ≥ 44 × 44. `justify-content: normal`. Every label starts 12 px from the left edge, so AI is left-aligned (12 px left, 18.3 px right). Screenshot `shots/panel-375.png` |
| Panel at 568 × 320, landscape | Tab through 6 links and Contact | Every focused link is fully in the viewport. Focus leaving the panel closes it (non-modal) |

**F2 PASS** (AC4).

### F3/F4: AC12 card alignment

| Width | Projects: card heights, distance from link row bottom to card foot | Work with me: card heights, CTA row y | On `main` |
|---|---|---|---|
| 768 | 757.5 / 757.5; 25 / 25 | 712 / 712; 7523.1 / 7523.1 (Δ 0) | Projects card 2 foot gap 99.7; services Δ 54 |
| 1024 | 647.7 / 647.7; 25 / 25 | 584.1 / 584.1; 6874 / 6874 (Δ 0) | Projects 142.1; services Δ 0 |
| 1440 | 562.6 / 562.6; 25 / 25 | 562.7 / 562.7; 6951.4 / 6951.4 (Δ 0) | Projects 54.2; services Δ 27.2 |

- Projects: the bottoms of both link rows line up. The top of card 2's row sits 56–74 px higher because that row holds two stacked buttons and card 1's holds one. **I agree with the PM's bottom-aligned reading.** Aligning the tops would leave a gap under card 1's button. P4-40 AC7 can move to MET.
- Below 48em: I compared the position and size of every element in `main` and `footer` (364 elements) with `main`. **0 differences** at 320, 375 and 700, JS on and off. The `#how-built` link row is unchanged at every width (24 px gap, `display: block` parent, not a flex column).
- At 768 only the expected 7 elements move (Projects card 2 links and services card 2 CTA). At 1024 and 1440 the extra differences are everything below the relay, which moves down by F5's 16 px.

**F3/F4 PASS** (AC12).

### F5: relay agent names

| Width | Relay height (`main` → branch) | Gap between "Code Reviewer", "Security Reviewer", "QA & Accessibility" |
|---|---|---|
| 768 (vertical relay) | 930 → 930 | 0, 0 (unchanged; one name per line) |
| 1024 | 184 → 200 | 0, 0 → **8, 8** |
| 1440 | 164 → 180 | 0, 0 → **8, 8** |

Screenshot `shots/relay-1024.png`: node 5 reads as three separate names, and no text is clipped. **F5 PASS.**

### Page-wide checks and spot-check of `docs/qa/P4-30.md`

| P4-30.md claim | My result | Agrees |
|---|---|---|
| AC1: 0 `img`; 3 inline `svg`, all `aria-hidden="true" focusable="false"` | Same | Yes |
| AC1: 0 duplicate `id`s; every `aria-labelledby`/`aria-controls` resolves; lists hold only `li`; only `main[tabindex=-1]`; `lang="en"` | Same | Yes |
| AC1: 27 links and 1 button, 0 unnamed (1440) | 27 links, 1 button, 0 unnamed at 1440; 21 links, 2 buttons, 0 unnamed at 375 | Yes |
| AC2: Tab order follows the visual order, ring on every stop, no trap | 28 stops per loop at 1440 (23 at 375): skip link, brand, nav, Contact, hero, Projects, Work with me (per card), How-built, Contact, footer, then back to the skip link. Every stop shows a 2 px solid `rgb(79, 216, 235)` ring with `:focus-visible` | Yes |
| AC3 (Chrome): 1 banner, 1 navigation, 1 main, 1 contentinfo, 9 regions, one `h1`, no skipped level, every section labelled by its `h2` | Same (30 headings) | Yes |
| AC5: subtle on surface 5.27, on-accent on accent 7.06, muted on bg 9.02, signal on surface 10.75 | 5.27, 7.06, 9.02, 10.75 | Yes |
| AC6: reduced motion: 0 animations, no transitions, `scroll-behavior: auto`, 0 pending reveals, menu opens with 0 animations | Same at 375 and 1440. `Escape` closes the menu and returns focus to the toggle | Yes |
| AC7: JS off: all content visible, 6 nav links + Contact, mailto plain links, toggle `hidden`, Copy email not focusable | Same (0 hidden text, 0 empty focusables, 5 mailto links) | Yes |
| AC8: 0 overflow at 320 reflow, 200% page zoom (640 and 720 CSS px), text-only 200% at 1280/768; 88 / 33 px at text-only 200% at 320 / 375 | Same numbers (88 / 33). Routed to P4-31 | Yes |
| AC10: mask `linear-gradient(to left, transparent, black 32px)` with JS off below 64em; none with JS on or at 1440 | Same | Yes (PARTIAL accepted) |
| AC14: Contact gap 64 / 67.7 / 72 vs 48 elsewhere | Same at 320 / 768 / 1440. I agree that it is unwanted and belongs in P4-31 | Yes |
| CSS 29,202 B, per-file deltas +133 / +409 | Same | Yes |
| OG SVG/PNG byte-identical | Same | Yes |

No P4-30.md claim I checked was wrong.

### Nvard's Safari and VoiceOver checklist (P4-30.md, end)

The checklist covers what Chrome cannot: AC3 in VoiceOver, menu states, the I4 fix, F1's residual risk and the Copy email announcement. It is mostly clear and in plain language. Before Nvard runs it, I recommend these edits. C1 matters most, because as written step 5 cannot show the bug.

- **C1 (step 5, the I4 check, rewrite).** "Scroll halfway, click an empty area, then Shift+Tab until focus reaches a header link" walks focus up through every link in `main`. Each step scrolls the page up legitimately, so the page is already near the top when focus reaches the header, and a jump cannot be seen. Suggested wording: "Scroll to the middle of the page. Click an empty spot inside the top bar, between your name and the links. Press Tab several times so focus moves along the header links. The page must not move." Keep the Return-on-"Experience" landing part. Ask her to do it once with a narrow window and once with a wide one, and to note how far the "03 Experience" label sits below the bar. The simulated worst case is 0 px at 320 (O2).
- **C2 (setup).** Say how to open the local preview: the command to start the server and the exact URL. The checklist only says "Open the local preview".
- **C3 (step 4, menu).** Pressing Esc right after Space only tests a case where focus is already on the button. Add: "Press Tab once to move into the menu, then press Esc. The menu closes and you hear 'Menu, collapsed, button' again."
- **C4 (record).** Ask her to note the Safari and macOS versions with her results.
- **C5 (optional).** If Firefox is installed, run step 5 there too (O2). If it is not, skip it.

## Observations (no defects)

- **O1. Fully hidden Tab targets are centred, not placed at 80 px.** When `Tab` reaches an element that is completely off screen, Chrome centres it (410–418 px from the top at 800 px tall). This is browser behaviour, identical on `main`, and F1 does not change it. Partly hidden targets land at exactly 80 px (80/80), and no stop is ever obscured, so 2.4.11 is met. This matches P4-30.md. I read AC2's "lands at 80 px" as applying to targets that were partly hidden.
- **O2. F1 depends on where the browser puts focus during a fragment jump.** Chrome moves focus to `body` before it scrolls (verified), so landings stay at 80. If Safari or Firefox kept focus on the header link during the scroll, that one jump would use offset 0. P4-30's simulation shows the section label would still start at or below the header's bottom edge (0 px at 320, 56 px at 1440), so nothing would be hidden, but at 320 it would touch the bar. Covered by C1/C5.
- **O3. `:has()` fallback.** Browsers without `:has()` (Safari before 15.4, Firefox before 121) ignore the F1 rule and keep the old behaviour (the jump). Nothing gets worse than on `main`.
- **O4. W3C validator.** The PM brief for this wave says the validator is not approved and has moved to the release checks, so I did not send the page. The coordinator's background notes record Nvard answering "Yes, send it" for this wave. PM, please confirm which applies, and record it for the release checks.

## P4-33: QA scope

| Check | Result |
|---|---|
| Visible change from the two comment edits | None. Element-by-element layout compare with `main`: 0 differences at 320, 375 and 700 (JS on and off). Same 364 elements. `git diff site/index.html` touches only l.126 and l.194, both `<!-- evidence: … -->` |
| Evidence comment format | 45 comments, all match `E<n>(, E<n>)*`. 0 non-conforming |
| Privacy greps (`site/`, `design/`) | `tel:` 0; `+374` / `00 374` 0; the local username 0 files |
| Claim spot-check against `private/cv-evidence.md` (read only) | E0 (8+ years, TPM), E1 (50+ teams, 100+ answer experiences), E2 ("coordinated", not "built"), E4 (95% partner-request closure), E5 (Copilot-based agents), E8 (40+ integrations), E10 (2,000+ users), E13 (20% / 15%), E15 (95% on-time delivery, a separate role from E4), E31 (target roles only, under "Open to"). All 10 match the page wording and the audit table |
| "Do not say" spot-check | `built ranking`, `trained`, `certif`, `PMP`, `SAFe`, `headcount`: 0 hits in `index.html` |
| Accessibility effect | None (comments only). All page-wide checks above apply to the same page |

**P4-33 PASS.**

## Test matrix

| Test | P4-30 | P4-33 |
|---|---|---|
| Functional (AC as written) | PASS (AC3 partly pending Nvard's manual check; AC10 PARTIAL accepted) | PASS |
| Responsive 320 / 375 / 768 / 1024 / 1440 | PASS | PASS (no visible change) |
| Keyboard (order, ring, no trap, Esc, header jump) | PASS | n/a |
| Screen reader semantics (Chrome AX tree) | PASS; VoiceOver pending Nvard | n/a |
| Contrast | PASS | n/a |
| No-JS | PASS | PASS |
| Reduced motion | PASS | n/a |
| Zoom and reflow | PASS (text-only 200% at 320/375 routed to P4-31) | n/a |
| Performance (bytes, requests, CLS, console) | PASS (CSS over target, allowed; under cap) | PASS |
