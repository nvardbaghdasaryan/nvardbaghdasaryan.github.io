# Security Review: Wave 3d

| Field | Value |
|---|---|
| Wave | 3d |
| Branch | `feature/wave-3d` (from `main` 2b0ace0), changes uncommitted, nothing staged |
| Reviewer | Security Reviewer agent |
| Date | 2026-12-22 |
| Scope | `site/assets/css/{tokens,layout,components,sections}.css`, `site/assets/js/main.js` and 5 modules (`nav`, `active-section`, `reveal`, `relay`, `copy-email`), new `docs/qa/P4-32.md`, 2 new PNGs in `docs/qa/P4-32/`, `docs/raid-log.md` (R33), `docs/task-log.md` (3 lines), `.github/scripts/pr-checks.sh` (run) |

## Verdict per task

| Task | Verdict | Notes |
|---|---|---|
| P4-32 Performance and budget pass | **PASS** | The JS diff changes comments only: every removed or added line is a `//` comment, and no code line changed. The CSS diff removes declarations, shortens comments and adds one custom property. It adds no `url()`, `@import` or origin. The 2 PNGs have no metadata chunks, and their visible content has no local paths, username, hostnames or ports. The docs have no absolute local paths, no username and no private number. `pr-checks.sh` is unchanged and passes. No findings above low. |

## Checklist

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | The diff and `docs/qa/P4-32.md` have 0 key, token, password, `ghp_`, `sk-` or private-key patterns. |
| 2 | Personal data (private number) | PASS | I read the phone-like values from `private/cv-evidence.md` into variables and never printed them. I matched each one with separators allowed against every added doc line and all of `P4-32.md`. The 11-digit number (the phone) had 0 matches. The only hit came from an 8-digit candidate, and it was the ISO date 2026-12-21, which already appears 103 times in `main`'s task log. That is a project date, not private data. `+374`, `00374` and `tel:` appear in 0 added lines and 0 times in `P4-32.md`. |
| 2a | Local username and paths in docs | PASS | The local username is in 0 added diff lines, 0 times in `P4-32.md` and 0 times in the PNG bytes. `/Users/`, `/private/`, `/tmp/`, `claude-501` and "scratchpad" appear 0 times. The frozen copies are described only as "a temporary folder outside the repo". |
| 2b | Private text in docs | PASS | `P4-32.md`, RAID R33 and the task-log lines cover bytes, timings, selectors and PM decisions. The only page text quoted is the public hero sub-line (the LCP element). The canonical URL `https://nvardbaghdasaryan.github.io/` is already public in `index.html`. |
| 2c | PNG metadata | PASS | I parsed the chunks of both files (`network-375.png` 1010×429, 92 KB; `performance-375.png` 1000×192, 34 KB). Each has only `IHDR`, `IDAT` and `IEND`, with no `tEXt`, `iTXt`, `zTXt` or `eXIf`. Spotlight `WhereFroms` and `Creator` are empty. There is no `.DS_Store` in the folder. |
| 2d | PNG visible content | PASS | I viewed both. They are DevTools-style tables rendered from CDP data, not screen captures, so they show no browser UI, desktop, file path, host or port. The network view lists only same-origin asset file names, sizes and timings, plus "local python http.server". The performance view shows timings and the LCP element `P.hero__sub` with its public text. |
| 3 | XSS / DOM safety | PASS | The JS diff (6 files) changes only comment lines. When I filtered out comment and blank lines, 0 changed lines were left. The `textContent`-only rule in `copy-email.js` (S-2b-2) is still documented in the shortened header comment, and the code is unchanged. `site/assets/js` has 0 `innerHTML`, `outerHTML`, `insertAdjacentHTML`, `eval(`, `new Function` or `document.write`. |
| 3a | CSP compliance | PASS | `index.html` is unchanged against `main`, so the CSP meta (`default-src 'none'; script-src 'self'; style-src 'self'; ...`) is the same. The CSS only removes declarations, changes one selector (`.service-card > ul + p`) and adds `--fs-name: calc(var(--fs-3xl) * .78)`. It has no `url()`, `@import` or inline style. The JS changes are comments, so script behaviour and CSP are unaffected. `P4-32.md` reports 0 CSP or console issues. |
| 4 | Third-party resources | PASS | No new origins or links. The network view shows 16 same-origin requests and 0 third-party. Testing used local headless Chrome over CDP only: no Lighthouse, extensions, downloads or outside services, as the spec amendment requires. |
| 5 | Headers and meta | PASS | `<head>` is untouched, and the CSP and `referrer` (`strict-origin-when-cross-origin`) meta tags are unchanged. |
| 6 | Repository hygiene | PASS | `.gitignore` is unchanged and covers `private/`, `.env`, `.env.*` and `.DS_Store`. `git check-ignore` confirms `private/` is ignored. `git ls-files private`: 0. `git diff --cached`: empty. The untracked files (`docs/qa/P4-32.md` and the 2 PNGs) are fine to commit. |
| 6a | Servers | PASS (info) | The agent's ports 8850 and 8851 are not listening, so its servers were stopped. See F1. |
| 7 | `pr-checks.sh` | PASS | `.github/` is unchanged against `main`. Run on the working tree: all 6 sections OK, `RESULT: PASS`. |

## Findings

### F1 (low, process): the measurement servers used ports outside the assigned ranges
`P4-32.md` line 7 records ports 8850 and 8851 for the `base/` and `fix/` copies. The PM brief assigns 9000–9049 to the coding agent. The ports did not collide with Nvard's 8640 and 8765, the servers were loopback-only, and they are stopped now. This has no security impact on the site. Future waves should stay inside the assigned range.

### F2 (informational): macOS `com.apple.provenance` extended attribute on the PNGs
macOS adds this extended attribute to files that apps create. Git does not store extended attributes, so it is not committed. No action needed.

### F3 (informational): CSS removals have no security impact
The removed declarations (`cursor`, `color`, `background-color`, `margin`/`padding: 0`, `box-sizing`, `align-items`, `font-*`) and the selector change affect presentation only. Whether they are visually redundant belongs to Code Review and QA. Nothing removed relates to CSP, links or content hiding. The `reveal.js` code that only hides content below the fold is unchanged.
