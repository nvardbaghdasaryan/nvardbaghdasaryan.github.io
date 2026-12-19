# Security Review: Wave 1b (P4-02, P4-03, P4-20, P4-35, P4-37)

| Field | Value |
|---|---|
| Reviewer | Security Reviewer agent |
| Date | 2026-12-19 |
| Branch | `feature/wave-1b` (uncommitted working tree, nothing staged) |
| Scope | `site/assets/css/tokens.css`, `site/index.html`, `site/assets/fonts/*`, `site/assets/js/**`, `.github/workflows/pages.yml`, `.github/scripts/pr-checks.sh`, `docs/backlog/P4-37-guard-hardening.md`, modified `docs/task-log.md`, `docs/raid-log.md` |
| References | CLAUDE.md, architecture.md §6.1, §9, §10, ADR 0003, ADR 0004, `docs/security-reviews/wave-1a.md` |

## Verdicts

| Task | Verdict | Notes |
|---|---|---|
| P4-02 Design tokens | **PASS** | Custom properties only. No `url()`, `@import`, external origins or `http` |
| P4-03 Self-hosted fonts | **PASS** | SHA-256s match the task log. Both files are real WOFF2 with no trailing data. OFL.txt is plain ASCII licence text. Preloads are same-origin and match `font-src 'self'` |
| P4-20 JS skeleton | **PASS** | One external module script. No globals, no DOM sinks, CSP-compatible |
| P4-35 Pages deploy workflow | **PASS** | All 4 SHA pins checked with `git ls-remote`. Least-privilege permissions, `persist-credentials: false`, deploys `site/` only. Repo settings (AC3) are still pending (RAID D7) |
| P4-37 Guard hardening | **PASS** (2 medium and 2 low findings) | F1–F3 from wave 1a are fixed for every AC fixture. My own bypass tests found gaps outside the AC list (G1–G4 below) |
| **Overall wave 1b** | **PASS** | No critical or high findings |

## Checklist

| # | Item | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | No keys, tokens or credentials in the changed or new files. `pages.yml` uses OIDC (`id-token: write`) and no secrets |
| 2 | Personal data | PASS | `private/cv-evidence.md` is ignored (`.gitignore:2`). I scanned for the private phone number in every tracked and untracked candidate file (90 files, binaries included, common separators removed) and in the full `git log --all -p`: **0 hits**. The number is not written in this report. `site/` contains no contact data yet |
| 3 | XSS / DOM safety | PASS | No `innerHTML`, `outerHTML`, `insertAdjacentHTML`, `eval`, `new Function`, `document.write` or `window.` assignments in `site/assets/js/`. Modules are ES modules (module scope), so nothing is global. No inline handlers |
| 4 | Third-party resources | PASS | Zero external origins in `site/`. Fonts are self-hosted (ADR 0004). No `target="_blank"` |
| 5 | Headers and meta | PASS | CSP meta is unchanged and still matches §10.3. `<script type="module" src>` passes `script-src 'self'`. Font preloads pass `font-src 'self'`. `crossorigin` on font preloads is correct (fonts are CORS-mode fetches). Referrer meta is present |
| 6 | Repo hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*`, `.DS_Store`. `git diff --cached` is empty. `git status` shows only intended files. No fixtures or previews in the tree (my fixtures were all built in the scratchpad) |

## P4-35: `pages.yml`

| Control | Result |
|---|---|
| Triggers | `push` to `main`, `workflow_dispatch`. No `pull_request*` trigger, so PR code never runs with `pages: write` |
| Permissions | Top-level `contents: read`, `pages: write`, `id-token: write`: exactly as §9.1 |
| SHA pins (verified with `git ls-remote`) | `actions/checkout@3d3c42e…` = `v7.0.1` (and `v7`); `actions/configure-pages@45bfe01…` = `v6.0.0`; `actions/upload-pages-artifact@184611a…` = `v5.0.1`; `actions/deploy-pages@368f825…` = `v5.0.1`. All 4 match their version comments |
| Credentials | `persist-credentials: false` on checkout |
| Deployed content | `upload-pages-artifact` with `path: site`. Only tracked files under `site/` reach the artifact (fresh checkout), so `docs/`, `.claude/`, `CLAUDE.md` and `private/` (never tracked) cannot be deployed |
| Injection | The only expression is `steps.deployment.outputs.page_url` in `environment.url`. No `${{ }}` in any `run:` step (there are no `run:` steps) |
| Environment / concurrency / timeout | `github-pages`; `group: pages`, `cancel-in-progress: false`; 10 min. Correct |

**I1 (info):** `workflow_dispatch` deploys whatever ref it is started on. When the remote exists (AC3), confirm that the `github-pages` environment's deployment-branch rule allows only `main`. GitHub sets this by default when Pages source = GitHub Actions. Also add the `CODEOWNERS` entry for `.github/` (wave 1a F4).

## P4-03: font files

| File | Size | SHA-256 (task log: prefix…suffix) | Header check |
|---|---|---|---|
| `space-grotesk-latin-wght-normal.woff2` | 22,288 B | `06408904…ce9d` matches | Magic `wOF2`, flavor 0x00010000 (TrueType), 20 tables, header length field = 22,288 = file size (no appended data) |
| `inter-latin-wght-normal.woff2` | 48,368 B | `76073543…aa90` matches | Magic `wOF2`, flavor 0x00010000, 21 tables, header length field = 48,368 = file size |
| `OFL.txt` | 93 lines | n/a | Pure ASCII. Two copyright lines plus the verbatim SIL OFL 1.1. The only URL is the licence's own `http://scripts.sil.org/OFL` |

Total 70,656 B, within the 110 KB ADR 0004 budget. Note: the task log records only abbreviated hashes. Logging the full 64-character values would make later re-verification exact (info).

## P4-20: JS skeleton

`main.js` matches §6.1: imports 5 modules, builds `ctx` from `matchMedia`, and calls each `init` in its own `try/catch`. The stubs are empty `export function init(ctx) {}`. 1,701 bytes in total. No `fetch`, no network, no storage, no globals. Loaded by one `<script type="module" src="assets/js/main.js">` in the reserved slot. No issues.

## P4-37: guard hardening

`bash .github/scripts/pr-checks.sh .` on this branch → `RESULT: PASS`. `checks.yml` is unchanged. The script contains no run of 7 or more digits (AC13).

### Re-run of the wave 1a findings (throwaway repos in the scratchpad, fake 0/9 numbers only)

| Wave 1a finding | Fixture | Result |
|---|---|---|
| F1 national | `099 000 000`, `099-00-00-00`, `099` + ZWSP + `000` + ZWSP + `000` | exit 1, `phone-am-national` |
| F1 plus-less / obfuscated | `374 99 000 000`; `&#43;374 99 000 000` | exit 1, `phone-am` (+ `phone-intl`) |
| F1 tel | `href="tel:+99000000"` | exit 1, `phone-tel` |
| F2 unanchored namespace | `<img src="http://www.w3.org/2000/svg.example/x.png">`; `<a href="http://www.w3.org/2000/svg">`; real `xmlns` on an element that also has an `http://` href | exit 1, `insecure-http` |
| F2 allowed | `<svg xmlns="http://www.w3.org/2000/svg">` | exit 0 |
| F3 style block | `<STYLE media="print">` | exit 1, `inline-style-block` |
| F3 handlers | `<a onclick>`, handler on the third line of a multi-line tag | exit 1, `inline-handler` |
| F3 javascript: | `href=" JavaScript:x"`, `xlink:href="javascript:x"` | exit 1, `javascript-url` |
| False positives | ISO date, `2016-2024, 50+ teams, 8+ years`, `<path d="M374 99 000 000z"/>` | exit 0 |

**F1, F2 and F3 are closed.**

### My own bypass attempts (all exit 0, so the guard does not catch them)

**G1 (medium): non-breaking space and other separators.** `099&nbsp;000&nbsp;000`, `099` + U+00A0 + `000` + U+00A0 + `000`, `099/000/000`, `099_000_000`, `0 99 000 000` and `(0)99 000 000` all pass. `&nbsp;` is the usual way to keep a phone number on one line in HTML, so this is the most likely accidental-paste form the guard still misses. **Fix before contact content lands in Sprint 2:** in `NORMALISE`, turn `&nbsp;`, `&#160;`, `&#xa0;` and raw `\xc2\xa0` into a plain space, and add `/` and `_` to the separator class `[ .()-]`.

**G2 (medium): a NUL byte makes a whole file invisible to checks 2 and 5.** `text_files` uses `grep -I`, so an `index.html` with one NUL byte appended is treated as binary and skipped by the phone and `http://` checks. Browsers still render it. This needs intent or a corrupt paste, which is why it is not high. **Fix:** select files by extension for the phone and http checks (always scan `*.html|css|js|svg|xml|json|txt|webmanifest` even if `grep -I` says binary, e.g. with `grep -a`), and keep `-I` only for unknown types.

**G3 (low): line-based phone scan.** A number split across a newline (`099` / `000 000`) passes; HTML renders the newline as a space. Optional: also run the phone patterns on a flattened copy (`tr '\n' ' '`) and report the file without a line number.

**G4 (low, CSP backstops all of these):**
- `&#43` without the semicolon (`&#43374…`): browsers decode it, `NORMALISE` does not. Make the `;` optional.
- National number right after `.` or `#` (`Phone.099 000 000`, `#099000000`) is excluded by `[^0-9.#]`. That exclusion avoids CSS false positives; it could be limited to `*.css`.
- `<a title=x"y onclick="z()">`: the quote-stripping step joins across the unquoted value and hides the handler. `java<TAB>script:` and `&#106;avascript:` are missed. `&#116;el:` is missed. The CSP (`script-src 'self'`, no `unsafe-inline`) blocks every one of these in the browser.
- The SVG-geometry blanking (`d=`, `points=`, `viewBox=`, `transform=`) applies to any element, not only SVG. A number placed in such an attribute on a non-SVG element would not be flagged (it is not rendered, but it is in the public source).

None of G1–G4 is in the P4-37 acceptance list (AC1–AC14 all hold), and the real number is absent from every file. So they do not block this wave. I recommend one small follow-up task (`P4-38`) for G1 and G2 **before** the Contact / copy-email tasks (P4-25 etc.) merge, with G3–G4 as optional.

### PM decision: `*.txt` excluded from the `http://` check only

**Acceptable.** The exemption applies only to check 5. Phone patterns still scan `.txt` (verified: `+374 99 000 000` in `notes.txt` → exit 1). An `http://` string in a plain-text file is never fetched by the page. The CSP (`default-src 'none'`, `upgrade-insecure-requests`) would block any insecure subresource anyway, and keeping the OFL verbatim is a licence requirement. Two limits to note:
- **L1 (low):** the exemption covers every `.txt` file, including a future `robots.txt`. Verified: `Sitemap: http://…` in `robots.txt` passes. That is an SEO and correctness issue, not a security one. Narrowing it is cleaner: exempt exactly `site/assets/fonts/OFL.txt` (or `*/OFL.txt`), and keep `.txt` in the http check otherwise.
- **L2 (info):** `WEB_FILES` is an allow-list, so other types (`.xhtml`, `.svgz`, extensionless files) also skip the http check. No such files exist. A deny-list (scan everything except `OFL.txt`) would fail closed.

## Required before merge
None. Recommended before Sprint 2 contact content: fix G1 and G2 (new task), narrow L1, log the full font hashes, and confirm the I1 environment rule when the remote exists.
