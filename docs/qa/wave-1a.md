# QA & Accessibility Report: Wave 1a

- Branch: `feature/wave-1a` (uncommitted working tree)
- Tasks: P4-01 (document shell), P4-28 (favicon set), P4-34 (PR guard workflow)
- Date: 2026-12-19 | Agent: QA & Accessibility
- Scope: unstyled shell, icons, CI script. Styling, JS, motion and contrast arrive in later waves, so those checks are marked N/A here.

## Verdicts

| Task | Verdict | Notes |
|---|---|---|
| P4-01 | **PASS** | AC9: the W3C Nu check is deferred to P4-30 (see below). Everything else passes. |
| P4-28 | **PASS** | All 5 ACs pass. One advisory about 16 px rendering on 1x screens (O2). |
| P4-34 | **PASS** | Local run passes and 13 negative/positive cases behave correctly. AC7 (evidence from real test branches) is deferred until the GitHub remote exists. |

No defects at Blocker, High or Medium severity. Four low or info observations are listed at the end.

## Environment and method

- Server: `python3 -m http.server 8731 --bind 127.0.0.1 --directory site` (port 8765 was already in use).
- Browser: Google Chrome, headless, driven through the DevTools protocol with a stdlib Python client (no npm). Scratch files are in `/private/tmp/claude-501/s/410462753836/scratchpad/qa/`.
- Offline HTML checks: a stdlib `html.parser` script for tag balance, duplicate ids, heading outline, `aria-labelledby` targets and focus order. `xmllint --html` and `tidy` (2006) are HTML4-only. Their only errors are "Tag header/main/section/footer invalid", which are false positives for HTML5. No other errors.
- Nothing was uploaded to any online service.

## Test matrix

### P4-01: Document shell

| # | Test | Result | Evidence |
|---|---|---|---|
| 1 | AC1 folder structure: `assets/css`, `assets/js/modules`, `assets/fonts`, `assets/img`, `index.html` | PASS | `.gitkeep` in `js/modules`, `fonts` and `img` |
| 2 | AC2 `<html lang="en">` and head order 1–7, 9 | PASS | charset → viewport → CSP → referrer → title → description → canonical / color-scheme / theme-color → 6 stylesheets in §5.1 order. No `@import`. |
| 3 | AC2 CSP matches §10.3 exactly | PASS | Character-for-character match |
| 4 | AC3 slots: font-preload before CSS, icons-social after, script, json-ld last | PASS | |
| 5 | AC4 body order: skip link → header → main#main with 9 sections (`top … contact`) → footer | PASS | |
| 6 | AC5 region markers with owner task IDs, blank line between regions, nested `region:stats` after the relay placeholder | PASS | All 11 owners match the Notes |
| 7 | AC6 section shell per §3.3. Exactly one h1 "Nvard Baghdasaryan". 8 h2s. No skipped levels. | PASS | Outline: h1, then 8 h2 (About … Contact). Skips: none. |
| 8 | `aria-labelledby` targets exist | PASS | 9 of 9 resolve. No duplicate ids. |
| 9 | Landmarks | PASS | Body-level `header` (banner), `main`, `footer` (contentinfo). Section `header`s are scoped, so they do not create extra banners. |
| 10 | AC7 six CSS files with header comment and empty owner blocks | PASS | Blocks match the Notes list. 3,249 B total (budget 20 KB). |
| 11 | AC8 meta description text and evidence comment | PASS | Exact text match. `<!-- evidence: E0, E1, E32, E33 -->` follows it. Length is 151 chars, not the 150 stated in the AC (see O1). Within the §10.1 limit of 155. |
| 12 | AC9 console errors and CSP violations (Chrome, JS on and JS off) | PASS | 0 console entries, 0 log/security entries, 0 failed requests. All 6 CSS files and `favicon.ico` return 200. |
| 13 | AC9 W3C Nu validator | DEFERRED | Deferred to P4-30, which needs Nvard's OK to use the online validator. Offline checks are clean (see Method). |
| 14 | AC10 no-JS: all labels and headings visible | PASS | 17 of 17 `h1`/`h2`/`.section__label` elements render with a non-zero box |
| 15 | AC10 first Tab focuses the visible skip link, Enter moves focus to `main` | PASS | Tab 1: `a.skip-link`, 97×18 px at (8,8), visible. Enter: `document.activeElement` = `MAIN#main` (`tabindex="-1"`), hash `#main`. |
| 16 | Keyboard: no traps. Focusable element count. | PASS | 1 focusable element (the skip link). Nothing to trap. |
| 17 | Responsive 320 / 375 / 768 / 1024 / 1440 | PASS | `scrollWidth == innerWidth` at every width. No horizontal scroll. Text is readable at 320 (screenshot checked). |
| 18 | No inline `style=""` or inline script | PASS | Parser and `pr-checks.sh` |
| 19 | HTML budget | PASS | `index.html` is about 6 KB (budget 45 KB) |
| 20 | Contrast, reduced motion | N/A | No author styles or motion yet. Browser defaults under `color-scheme: dark` are readable. |

### P4-28: Favicon set

| # | Test | Result | Evidence |
|---|---|---|---|
| 1 | AC1 SVG: viewBox 0 0 32 32, `#0B0D12` rect rx 7, NB as `<path>` (no `<text>`), stroke 3.5 `#9D8CFF`, `#4FD8EB` dot top-right | PASS | Path geometry checked: N = stem, diagonal, stem. B = stem with two right-bulging bowls. Dot at (26.5, 5.5) r 2.5, with about 1.8 units clear of the B bowl. |
| 2 | AC1 no scripts, no external references | PASS | The only URI is the SVG namespace, which is exempt in the CI check |
| 3 | AC2 `favicon.ico` 32×32, matches SVG | PASS | `file`: 1 icon, 32×32, PNG-in-ICO, RGBA. `sips`: 32×32. Side-by-side render matches. |
| 4 | AC3 `apple-touch-icon.png` 180×180, no transparency, matches | PASS | `file`: 8-bit RGB. `sips`: `hasAlpha: no`, 180×180. Render matches. |
| 5 | AC4 total ≤ 10 KB | PASS | 389 + 557 + 2,688 = **3,634 B** |
| 6 | AC5 "NB" legible at 16 px | PASS (advisory) | Rendered in Chrome at 16 CSS px at 1x DPR and zoomed. "NB" is readable. The N's diagonal and the B's bowls soften (O2). At 2x DPR (Retina tabs render 32 px), it is crisp. |

### P4-34: PR guard workflow

| # | Test | Result | Evidence |
|---|---|---|---|
| 1 | AC1 trigger `pull_request` → `main`, shell only, `permissions: contents: read`, action pinned by full SHA with a version comment | PASS | `actions/checkout@3d3c42e…90b1 # v7.0.1`, `persist-credentials: false`. Whether the SHA matches the tag upstream is the Security Reviewer's scope; not checked online. |
| 2 | Run on the real tree: `bash .github/scripts/pr-checks.sh .` | PASS | Exit 0, all 5 sections OK |
| 3 | N1 tracked file under `private/` (AC2) | PASS (fails as expected) | exit 1, `private-files` |
| 4 | N2 `tel:` link (AC3) | PASS (fails) | exit 1, `phone-tel` |
| 5 | N3 `+374 99 000000` (fake) (AC3) | PASS (fails) | exit 1, `phone-am` and `phone-intl` |
| 6 | N4 `00374-99-000-000` (fake) | PASS (fails) | exit 1, `phone-am` |
| 7 | N5 `+1 (555) 010-0000` (fake) | PASS (fails) | exit 1, `phone-intl` |
| 8 | N6 `style="…"` on an element (AC4) | PASS (fails) | exit 1, `inline-style` |
| 9 | N7 `<script>alert(1)</script>` (AC4) | PASS (fails) | exit 1, `inline-script` |
| 10 | N8 inline `<script type="module">` with the tag split across lines | PASS (fails) | exit 1, `inline-script` |
| 11 | P1 `ld+json` block plus `<script type="module" src>` | PASS (passes) | exit 0 |
| 12 | N9 `http://` link in HTML (AC5) | PASS (fails) | exit 1, `insecure-http` |
| 13 | N10 `http://` in a CSS `url()` | PASS (fails) | exit 1, `insecure-http` |
| 14 | P2 no `site/` directory (AC6) | PASS (passes) | exit 0, checks 2–5 skipped |
| 15 | P3 `data-style="x"` is not flagged | PASS (passes) | exit 0 |
| 16 | P4 "2016-2024, 50+ teams, 8+ years" is not flagged | PASS (passes) | exit 0 |
| 17 | AC8 no phone number in the workflow or script | PASS | No digit runs of 8 or more. `374` appears only inside the pattern and comments. |
| 18 | AC7 evidence on real test branches, deleted afterward | DEFERRED | No GitHub remote yet (CLAUDE.md: waves merge locally until it exists). The local negative cases above are the interim evidence. Re-run on real branches after DEP-2 / P4-35. |

Negative cases ran in throwaway git repos under `/private/tmp/claude-501/s/410462753836/scratchpad/neg/`. All numbers are fake.

## Observations (no task is sent back)

| ID | Severity | Task | Finding | Steps to reproduce | Suggestion |
|---|---|---|---|---|---|
| O1 | Info | P4-01 (spec) | AC8 says the description is 150 chars. It is 151. The text matches the AC word for word and fits the ≤ 155 limit. | `python3` len of the `content` attribute | BA corrects the count in the spec. No code change. |
| O2 | Low | P4-28 | At 16 px on a 1x screen, the N's diagonal and the B's bowl counters blur. The letters are still recognizable. | Render `favicon.svg` / `.ico` at 16×16 CSS px with DPR 1 and zoom | Nvard confirms in a real tab at the Sprint 1 review. Optional: a simplified 16 px variant later. |
| O3 | Low | P4-34 | The `tel:` check is a case-insensitive substring match, so words that end in "tel" followed by a colon (for example "Intel:" or "Hotel:") fail the build. | Add `<p>Intel: chips</p>` to `site/index.html`, run the script → exit 1 `phone-tel` | Anchor the check, for example `(href\|src)[[:space:]]*=[[:space:]]*["']?tel:` or `[^A-Za-z]tel:`. This is a false positive only, never a leak. |
| O4 | Info | P4-28 | `tools/raster.py` is outside `site/` and outside the "3 files only" note. The PM recorded it (RAID R17 closed). It is not deployed. | `ls tools/` | None. This is already accepted. |
| O5 | Info | P4-05 / section tasks | With the §3.3 blueprint, screen readers hear "01 About" and then the heading "About". This is a design matter, not a wave 1a defect. | Read the outline in VoiceOver | When styling sections, consider `aria-hidden="true"` on `.section__label`, or keeping only the number in it. |

## Deferred items to carry forward

1. W3C Nu validation of `index.html` → P4-30 (needs Nvard's OK for the online validator).
2. P4-34 AC7 real-branch evidence → after the GitHub remote exists.
3. Contrast, focus styling, reduced motion, Lighthouse → later waves, when styles and JS land.
