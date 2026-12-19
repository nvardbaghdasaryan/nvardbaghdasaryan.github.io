# QA & Accessibility Report: Wave 1b

- Branch: `feature/wave-1b` (uncommitted working tree)
- Tasks: P4-02, P4-03, P4-20, P4-35, P4-37
- Date: 2026-12-19
- Agent: QA & Accessibility
- Tools: Python 3 (WCAG contrast script), headless Google Chrome (console log, DOM dump, screenshots), `python3 -m http.server` (request log), Ruby Psych (YAML parse), `git ls-remote` (action SHA check), bash fixture harness. Lighthouse not run (not approved).
- Scratch work: `/private/tmp/claude-501/s/410462753836/scratchpad/qa1b/` (scripts, fixtures, screenshots). No source files were modified.

## Verdicts

| Task | Verdict | Summary |
|---|---|---|
| P4-02 Design tokens | **PASS** | All 24 palette-A contrast pairs re-measured; max deviation from §4.2 is 0.005 (limit 0.1). All pass AA. |
| P4-03 Self-hosted fonts | **PASS** (AC4 DEFERRED) | 69.0 KiB of fonts (budget 110 KB). Preloads are same-origin. "Preloaded but not used" is expected until P4-04 adds `@font-face`. |
| P4-20 JS skeleton | **PASS** (AC4 PARTIAL) | All 6 JS files return 200 and total 1,701 B. No console errors or CSP violations. Rendering is pixel-identical to the pre-task build. Firefox and Safari not tested. |
| P4-35 Pages workflow | **PASS** (AC3–AC5 PARTIAL) | YAML is well-formed. Triggers, permissions, concurrency and `path: site` match AC1. All 4 SHAs match their tags upstream. |
| P4-37 Guard hardening | **PASS** | Real tree PASS (exit 0). All 64 fixtures behaved as specified: 46 blocked and 18 allowed, 0 mismatches. A `.txt` file with a fake phone number is blocked. |

Wave verdict: **PASS**. There is one budget observation for the Architect and PM (O1). It does not block this wave.

## Test matrix

### P4-02: tokens and contrast (AC4)

Method: sRGB linearisation, L = 0.2126R + 0.7152G + 0.0722B, ratio = (L1+0.05)/(L2+0.05). The values were parsed directly from `site/assets/css/tokens.css`. The computed luminances (bg 0.0040, surface 0.0075, surface-2 0.0129, text 0.9036, muted 0.4373, subtle 0.2532, accent 0.3314, accent-strong 0.4604, tint 0.0127, signal 0.5677) match §4.2 exactly.

| Foreground | Background | Measured | §4.2 | Diff | Result |
|---|---|---|---|---|---|
| text | bg / surface / surface-2 / tint | 17.65 / 16.59 / 15.15 / 15.20 | same | ≤ 0.003 | PASS |
| text-muted | bg / surface / surface-2 / tint | 9.02 / 8.48 / 7.74 / 7.77 | same | ≤ 0.004 | PASS |
| text-subtle | bg / surface / surface-2 / tint | 5.61 / 5.27 / 4.82 / 4.83 | same | ≤ 0.005 | PASS (≥ 4.5; the "not on tint" rule still stands) |
| accent | bg / surface / surface-2 / tint | 7.06 / 6.64 / 6.06 / 6.08 | same | ≤ 0.005 | PASS |
| accent-strong | bg / surface / surface-2 | 9.45 / 8.88 / 8.11 | same | ≤ 0.003 | PASS |
| signal | bg / surface / surface-2 | 11.43 / 10.75 / 9.81 | same | ≤ 0.005 | PASS |
| on-accent | accent (button, `::selection`) | 7.06 | 7.06 | 0.000 | PASS |
| on-accent | accent-strong (hover) | 9.45 | 9.45 | 0.003 | PASS |
| Focus ring (signal) | bg / surface-2 | 11.43 / 9.81 | same | ≤ 0.004 | PASS (≥ 3) |
| Ghost border (muted) | bg | 9.02 | 9.02 | 0.000 | PASS |
| Menu icon (text) | bg | 17.65 | 17.65 | 0.000 | PASS |

Max deviation is 0.005, so nothing is raised to the Architect.

| Check | Result |
|---|---|
| AC1: only a `:root` rule; palette A only (no `#FFB547` / `#FFC873` / `#282118`); `--accent-rgb: 157 140 255` | PASS |
| AC2: monogram and motif literals are tokens (`--monogram-size*`, `--node-size` 10px, `--motif-cell` 48px, `--motif-line`) | PASS |
| AC3: grep of `#[0-9a-fA-F]{3,8}` in `site/assets/css/` matches only `tokens.css` | PASS |

### P4-03: fonts

| Check | Result |
|---|---|
| AC1: `fonts/` has exactly the 2 woff2 files and `OFL.txt`; `.gitkeep` is removed; both files have the `wOF2` magic bytes | PASS |
| AC1: `OFL.txt` has both copyright lines (Space Grotesk 2020, Inter 2016) and the OFL 1.1 text | PASS |
| AC2: 22,288 + 48,368 = 70,656 B (69.0 KiB), budget ≤ 110 KB (cap 140 KB) | PASS |
| AC3: exactly 2 preload tags with `as="font" type="font/woff2" crossorigin` and relative `assets/fonts/` hrefs; the diff touches only `slot:font-preload` and `slot:script` | PASS |
| AC4: same origin, each font requested once (server log: one GET each, 200) | PASS |
| AC4: no "preloaded but not used" | **DEFERRED** to the P4-04 merge. Chrome currently reports it for both fonts, which is expected with no `@font-face` yet. Re-test after P4-04. |
| No third-party requests (CSP `font-src 'self'`; server log shows only local paths) | PASS |

### P4-20: JS skeleton

| Check | Result |
|---|---|
| AC1: `slot:script` is exactly `<script type="module" src="assets/js/main.js"></script>` | PASS |
| AC2: `main.js` imports the 5 modules, builds `ctx.reducedMotion` from `matchMedia`, and wraps each `init` in a try/catch that calls `console.warn` | PASS |
| AC3: 5 stubs, each `export function init(ctx) {}` with an owner header (P4-21 to P4-25) | PASS |
| AC4 (Chrome headless): 0 console errors, 0 CSP violations, 0 JS exceptions. The only console output is the 2 P4-03 preload messages (see P4-03 AC4, deferred) | PASS for Chrome |
| AC4 (Firefox, Safari) | **PARTIAL**: no headless Firefox or Safari here. The main session should check during the sprint review. |
| Network: `main.js` and the 5 module files return 200 (server log) | PASS |
| Budget: JS total 1,701 B uncompressed (≤ 8 KB target) | PASS |
| AC5: no `window.x =`, `innerHTML`, `fetch(` or non-relative imports | PASS |
| AC6: DOM after JS runs equals the source HTML (dump-dom diff: only parser normalisation). Screenshots at 320 px and 1440 px are byte-identical to the pre-task `HEAD` build. | PASS |
| Other budgets: HTML 5,746 B (≤ 45 KB), CSS 6,928 B (≤ 20 KB) | PASS |

### P4-35: Pages workflow

| Check | Result |
|---|---|
| YAML well-formed (Ruby Psych parse, no tabs) | PASS |
| AC1: `push` to `main` + `workflow_dispatch`; steps run checkout, configure-pages, upload-pages-artifact (`path: site`), deploy-pages; permissions are exactly `contents: read`, `pages: write`, `id-token: write`; concurrency `{group: pages, cancel-in-progress: false}` | PASS |
| AC2: all 4 actions pinned by a 40-character SHA with a version comment, and each SHA equals its upstream tag (`git ls-remote`): checkout v7.0.1, configure-pages v6.0.0, upload-pages-artifact v5.0.1, deploy-pages v5.0.1 | PASS |
| `checks.yml` unchanged | PASS |
| AC3: Pages source and branch protection | **PARTIAL**: no remote. Needs Nvard's confirmation in `docs/task-log.md`. |
| AC4: artifact contains only `site/` | **PARTIAL**: statically assured by `path: site`; needs the first real run to confirm |
| AC5: deployed site served with working relative assets | **PARTIAL**: needs the first deployment |

### P4-37: guard hardening

The real tree (`bash .github/scripts/pr-checks.sh .`) gives exit 0, all 6 sections OK, RESULT: PASS. This includes `OFL.txt` (its `http://` URL is exempt from the http check only) and `favicon.svg`.

Fixtures: each case is a throwaway git repo under `scratchpad/qa1b/fx/`, built with fake 0/9 numbers only. B = must block (exit 1), A = must allow (exit 0).

| ID | Exp | Exit | Check(s) named | Fixture |
|---|---|---|---|---|
| N01–N04 | B | 1 | phone-am-national | `099 000 000`, `099-00-00-00`, `(099) 000000`, `099000000` (AC1) |
| N05–N08 | B | 1 | phone-am | `374 99 000 000`, `374-99-000000`, `(374) 99 000 000`, `37499000000` (AC2) |
| N09–N12 | B | 1 | phone-am, phone-intl | `&#43;`, `&#x2B;`, `&plus;`, fullwidth `＋` before `374 99 000 000` (AC3) |
| N13 | B | 1 | phone-am-national | `099 000 000` with raw U+200B, U+2060 and U+FEFF between digits (AC3) |
| N44 | B | 1 | phone-am-national | `&#x200B;` / `&#8203;` entities between digits |
| N14–N18 | B | 1 | phone-tel (+ others) | `href="tel:+99000000"`, `href='tel:099000000'`, `href=tel:0`, `href="tel:"`, `TEL:+99 000 000` (AC4) |
| **N19** | B | 1 | phone-am-national | **`site/assets/notes.txt` with `099 000 000`** (required .txt case) |
| N20 | B | 1 | phone-am, phone-intl | `.txt` with `+374 99 000 000` |
| N45 | B | 1 | phone-am-national | `.js` string `"099 000 000"` |
| N43 | B | 1 | phone-am-national | `099.000.000` |
| N21–N23 | B | 1 | insecure-http | namespace look-alikes in `src`/`href` (AC5) |
| N24–N26 | B | 1 | inline-script | `ld+jsonp`, `ld+json-x`, unquoted `ld+jsonp` (AC6) |
| N27–N29 | B | 1 | inline-style-block | `<style>`, `<STYLE media="print">`, `<style` split across lines (AC7) |
| N30–N33 | B | 1 | inline-handler | `onclick`, `ONERROR=`, `onload = `, handler on line 3 of a multi-line tag (AC8) |
| N34–N35 | B | 1 | javascript-url | `href="javascript:void(0)"`, `href=" JavaScript:x"` (AC9) |
| N36–N42, N46 | B | 1 | phone-am / phone-intl / inline-style / inline-script / insecure-http / private-files | Regression set from P4-34 (AC12): `+374 99 000000`, `00374-99-000-000`, `+1 (999) 000-0000`, `style=`, inline script, multi-line inline module, CSS `url(http://…)`, tracked `private/` file |
| P01 | A | 0 | none | `<time datetime="2026-12-19">`, `2016-2024`, `2016 – 2024` |
| P02 | A | 0 | none | `0.75rem`, `#0B0D12`, `opacity: 0.9`, `width: 374px` |
| P03 | A | 0 | none | `1374`, `3.74`, `374 teams` |
| P04 | A | 0 | none | `A &#43; B` |
| P05 | A | 0 | none | `Intel:`, `Hotel:`, `Tel: on request` |
| P06–P07 | A | 0 | none | SVG/XLink `xmlns` (double and single quotes), sitemap `xmlns` |
| P08 | A | 0 | none | `ld+json` with double, single and no quotes |
| P09 | A | 0 | none | `&lt;style&gt;`, `class="lifestyle"`, `data-style`, stylesheet link |
| P10 | A | 0 | none | `data-on`, `data-action`, "Focus on outcomes = results", "Status: ongoing = active" |
| P11 | A | 0 | none | `<li>JavaScript: ES modules</li>` |
| P12–P13 | A | 0 | none | `calc(100% + 2rem)`, `nth-child(2n+1)`, `50+ teams, 8+ years`, evidence comment (AC10) |
| P14 | A | 0 | none | `<path d="M374 99 000 000z">`, `viewBox="0 0 24 24"` (AC11) |
| P15–P17 | A | 0 | none | module script with `src`; `.txt` with `http://` (licence case); email text |
| P18 | A | 0 | none | repo with no `site/` (checks 2–6 skipped) |

Totals: 46 blocked (exit 1, expected check named) and 18 allowed (exit 0). 0 mismatches.

| Static check | Result |
|---|---|
| AC13: no run of 7+ digits in `pr-checks.sh` | PASS |
| AC14: only bash/git/grep/sed/tr/find (plus shell builtins); no npm, no new actions; `checks.yml` unchanged | PASS |

## Defects

None that block the wave.

## Observations (non-blocking, for the PM and Architect)

- **O1 (Medium, Architect/PM): request-count budget.** The first load now makes 16 requests: HTML, 2 fonts, 6 CSS, `main.js`, 5 modules and `/favicon.ico`. The §8 target is ≤ 12 and the hard cap is 15. This follows from the architecture's file split (§5.1 and §6.2), not from a task deviation. Steps to reproduce: serve `site/`, load `/`, and count the GETs in the server log. P4-27 icon links may add more. Suggest the Architect either revises the budget (same-origin HTTP/2, all small files) or adds a `modulepreload` / merge strategy before the release Lighthouse run. Should be added to the RAID log.
- **O2 (Low): P4-03 / P4-04 coupling.** Chrome shows the preload message as a console warning until `@font-face` lands. If P4-04 slips past the sprint, this conflicts with P4-20 AC4 (zero warnings). Re-test P4-03 AC4 and P4-20 AC4 after P4-04 merges.
- **O3 (Info):** Firefox and Safari console checks (P4-20 AC4) and the remote-dependent P4-35 ACs are still open for the sprint review.
