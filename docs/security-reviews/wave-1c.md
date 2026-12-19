# Security Review: Wave 1c

- Branch: `feature/wave-1c` (uncommitted working tree, compared with `git diff main`)
- Reviewer: Security Reviewer agent
- Date: 2026-12-20
- Tasks: P4-04 (base.css), P4-05 (layout.css), P4-06 (components.css + motion.css), P4-38 (`.github/scripts/pr-checks.sh` follow-ups)
- Inputs: `docs/backlog/P4-04*`, `P4-05*`, `P4-06*`, `P4-38-guard-followups.md`; RAID R21; `docs/security-reviews/wave-1b.md`

## Verdicts

| Task | Verdict | Notes |
|------|---------|-------|
| P4-04 | **PASS** | Only same-origin relative font URLs. No `@import`, no external origins, no personal data. |
| P4-05 | **PASS** | No URLs, no `@import`, no personal data. |
| P4-06 | **PASS** | No URLs, no `@import`, no personal data. All motion is inside `@media (prefers-reduced-motion: no-preference)`. |
| P4-38 | **PASS** | G1, G2 and L1 are fixed. 44/44 new fixtures and 66/66 regression fixtures match. 16 extra bypass fixtures from this review: nothing new at medium or higher. Three low findings (one is a known trade-off, accepted). |

No critical or high findings.

## Checklist

| # | Item | Result | Evidence |
|---|------|--------|----------|
| 1 | Secrets | PASS | No keys, tokens or credentials in the diff or in the untracked `docs/backlog/P4-38-guard-followups.md`. |
| 2 | Personal data | PASS | `git ls-files private/` is empty. Nothing is staged (`git diff --cached` is empty). I searched for the private number in every form (any separators between digits, with `374`, with a national `0` prefix) in the working tree (tracked and untracked, `private/` and `.git` excluded), in `git log --all -p`, and in the scratchpad. 0 hits. No emails or 7+ digit runs in the CSS. |
| 3 | XSS / DOM safety | PASS (n/a) | This wave has no HTML or JS changes. No CSS `expression()`, `behavior` or `-moz-binding`. |
| 4 | Third-party resources | PASS | CSS `url()`s are only `../fonts/space-grotesk-latin-wght-normal.woff2` and `../fonts/inter-latin-wght-normal.woff2`. Both files exist under `site/assets/fonts/`. They satisfy `font-src 'self'`. No `@import`. |
| 5 | Headers and meta | PASS | CSP meta in `site/index.html` is unchanged (`default-src 'none'; script-src 'self'; style-src 'self'; font-src 'self'; img-src 'self'; ...; upgrade-insecure-requests`). Referrer policy is unchanged (`strict-origin-when-cross-origin`). Nothing in the new CSS needs a CSP change. |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env` and `.DS_Store` (checked with `git check-ignore -v`). `git status` shows only the expected wave files plus the untracked P4-38 spec. `.github/workflows/` is unchanged. |
| 7 | Guard on the real tree | PASS | `bash .github/scripts/pr-checks.sh .` printed `RESULT: PASS` with exit 0 (P4-38 AC10). |

## P4-38: guard verification

I copied the guard into a scratchpad and ran it against throwaway git repos under `/private/tmp/claude-501/s/410462753836/scratchpad/sec-1c/fx/`. Each repo was a copy of the real `site/` plus one fixture. All numbers in the fixtures use only the digits 0 and 9.

### Coding agent case lists (re-run independently)
- `p438-cases.txt`: **44/44** give the expected exit code and check name (G1 B1a–B3c, G2 B4a–B5b, L1 B6a–B7a, allowed cases A*, X1/X2).
- `p437-regress.txt`: **66/66** match (P4-34 and P4-37 fixtures and the wave 1b re-run table). No regressions.

### Static checks
- AC8: the skip message now says "checks 2-6". That matches the section numbers.
- AC11: `grep -E '[0-9]{7,}'` on the script finds nothing. The script contains no real number.
- AC12: still uses only bash, git, grep, sed, tr and find. `checks.yml` is unchanged.
- G2: the agent chose option A. `read_text` runs `tr -d '\000'`, all greps use `-a`, and files are selected by extension only (`BINARY_EXT`, case-insensitive).
- L1: the exemption compares the exact string `site/assets/fonts/OFL.txt`, not a basename or a glob. OFL.txt is still scanned by the phone checks (B7a).

### Extra bypass fixtures from this review

| ID | Fixture (fake digits) | Expected | Result |
|----|----------------------|----------|--------|
| S01 | `099&nbsp;/&nbsp;000_000` (mixed separators) | phone-am-national | blocked, OK |
| S02 | `099 &#x00A0; 000 &#00160; 000` (leading-zero entities) | phone-am-national | blocked, OK |
| S03 | NUL bytes inside the digit run (`0\0009\0009 000 000`) | phone-am-national | blocked, OK |
| S04 | `site/u16.txt`: UTF-16-style text with a NUL after every byte | phone-am-national | blocked, OK |
| S05 | `.js` file that starts with two NULs, then `+374 99 000 000` | phone-am, phone-intl | blocked, OK |
| S06 | `site/noext` (no extension), no trailing newline | phone-am-national | blocked, OK |
| S07 | `site/.well-known/security.txt` (dot directory) | phone-am-national | blocked, OK |
| S08 | `HTTP://` in uppercase in `site/a.webmanifest` | insecure-http | blocked, OK |
| S09 | `site/assets/fonts/sub/OFL.txt` with `http://` | insecure-http | blocked, OK |
| S11 | `site/assets/fonts/OFL.txt.bak` with `http://` | insecure-http | blocked, OK |
| S13 | file named `site/-n.txt` (leading dash) | phone-am-national | blocked, OK |
| S14 | file name containing a space and a newline | phone-am-national | blocked, OK |
| S10/S12 | `ofl.txt` / `OFL.TXT` | n/a on macOS | On this case-insensitive disk the fixture overwrote the real `OFL.txt`, so this tests nothing new. On Linux CI the exact string comparison treats them as different paths, so they are scanned. |
| O01 | tab characters as separators (`099<TAB>000<TAB>000`) | – | **allowed** (old guard: allowed too) → L-1 |
| O07 | text file `site/a.PNG` containing `099 000 000` | – | **allowed** (old guard: blocked) → L-2, same as fixture A4a |
| O09 | symlink `site/link.txt` → a text file outside `site/` containing `099 000 000` | – | **allowed** (old guard: allowed too) → L-3 |
| T02–T06 | U+202F, U+2007, U+2013 (en dash), `&ensp;`/`&thinsp;`, `&#8239;` as separators | – | allowed. These separators are not in the AC list, so they are out of scope under the spec's "Out of scope" section. Covered by the info note below. |
| T10 | `http:\/\/x.test` (JS-escaped slashes) | – | allowed. Out of scope. CSP `upgrade-insecure-requests` and `default-src 'none'` stop insecure loads anyway. |
| T14 | `0 99 000 000` | – | allowed. Out of scope under R21, as briefed. |

## Findings

### L-1 (low): tab and some Unicode spaces are not phone separators
`[ ./_()-]` does not include TAB, U+202F (narrow NBSP), U+2007 (figure space), U+2009 (thin space), U+2013 (en dash), or the entities for them (`&ensp;`, `&thinsp;`, `&#8239;`). A number split by any of these is not detected. This is not a regression: the wave 1b guard missed the same cases. The P4-38 spec lists only NBSP, `/` and `_`. Recommendation: add these to the G3/G4 backlog note in R21. A cheap fix is to add `\t` to the class and normalise `\xe2\x80[\x80-\x8a\xaf\x93]` to a space, then check that AC10 still passes. Not blocking.

### L-2 (low, accepted): text files with a binary extension are no longer scanned (A4a)
Files are now classed as binary by extension only, so a plain-text file named `*.png`, `*.ico`, `*.woff2` and so on (case-insensitive, e.g. `a.PNG`, `a.html.ico`) is skipped. The old `grep -I` guard scanned and blocked it.

**Decision: accepted.** Reasons:
1. This trade-off is what fixes G2. Before, any file could hide from every check by adding one NUL byte, whatever its extension. Now every file with a non-binary extension is always scanned. That is a much larger attack surface closed than the one opened.
2. To use this gap, someone has to deliberately disguise text as an image. The guard is defence in depth against accidents, and the primary control (R21) is never putting the number in content. An accidental leak would come through `.html`, `.js`, `.json`, `.txt`, `.svg`, `.webmanifest` and similar files, and all of those are scanned.
3. GitHub Pages serves such a file as `image/png` and so on, so browsers would not show it as page text.

Optional hardening for a later wave: a cheap magic-byte check (`head -c 8`) that fails if a file with a binary extension does not start with the PNG, ICO, WOFF2 or JPEG signature. Track it in R21. Not blocking.

### L-3 (low, existing before this wave): symlinks under site/ are not scanned
`find -type f` skips symbolic links. `actions/upload-pages-artifact` builds its tar with `--dereference`, so a committed symlink in `site/` that points to a tracked file elsewhere in the repo (e.g. `docs/`) would publish that file's content without it being scanned. `private/` is not in the CI checkout, so a link to it would dangle and publish nothing. Recommendation: add one check that fails on any symlink under `site/` (`find site -type l`). Not blocking.

### Info
- `site/assets/fonts/OFL.txt` is fully exempt from `insecure-http`. Any `http://` added to it would pass. This is what the spec intends (AC6), and a `.txt` file is never loaded as a sub-resource. Code reviewers should treat any diff to that file as notable.
- Checks 3, 4 and 6 (inline style, script and handler) still only look at `*.html`, not `.htm` or `.xhtml`. This is unchanged from wave 1b, and the CSP (`script-src 'self'`, `style-src 'self'`, no `unsafe-inline`) covers it.
- Process: P4-38 was built on `feature/wave-1c` instead of the `fix/P4-38-...` branch the spec named. This follows the approved wave rule in CLAUDE.md §3. No security impact.

## R21 status
G1, G2 and L1 can be marked resolved once wave 1c merges. G3 and G4 stay accepted. I suggest adding L-1, L-2 and L-3 to R21 as low follow-ups.
