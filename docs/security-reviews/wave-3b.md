# Security Review: Wave 3b

| Field | Value |
|---|---|
| Wave | 3b |
| Branch | `feature/wave-3b` (from `main` 12d0c79), changes uncommitted, nothing staged |
| Reviewer | Security Reviewer agent |
| Date | 2026-12-22 |
| Scope | `site/assets/css/base.css`, `site/assets/css/components.css`, `site/index.html` (2 comment lines), `design/og/outline.c`, new `docs/qa/P4-30.md`, new `docs/reviews/P4-33.md`, doc amendments (`docs/architecture.md`, ADR 0008, `docs/product-brief.md` D10, `docs/raid-log.md`, `docs/task-log.md`), `design/og-image.svg` and `site/assets/img/og-image.png` (unchanged check), `.github/scripts/pr-checks.sh` (run) |

## Verdict per task

| Task | Verdict | Notes |
|---|---|---|
| P4-30 Accessibility pass | **PASS** | CSS-only site changes (selectors, flex, sizes, margins). No `url()`, `@import`, new origins, inline styles or script changes. `outline.c` closes wave-3a F1. The OG SVG and PNG are byte-identical to HEAD. One low finding (F1): `docs/qa/P4-30.md` contains an absolute scratchpad path. |
| P4-33 Content integrity and privacy audit | **PASS** | `index.html` changes are 2 evidence comments, IDs only (`E0, E31` and `E27, E5, E30, E34`). The report has no private number, no local username and no local paths. Its AC3 privacy claims match my own scans. One informational note (F2). |

## Checklist

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | The full diff and both new docs have no key, token, password, bearer, `ghp_`, `sk-`, `AKIA` or private-key patterns. The only hits were the word "task-log". |
| 2 | Personal data (private number) | PASS | I read the number from `private/cv-evidence.md` into a variable and never printed it. Searched: (a) the subscriber digits as a raw string across the whole tracked and untracked tree except `private/`: 0 files; (b) the same digits after stripping all non-digits from each line (catches any separator): 0 files; (c) the last 4 digits in each of the 11 changed or new files: 0 lines; (d) `+374`, `00374` and `tel:` in the changed files: hits are only rule descriptions and grep-pattern names (architecture §11 `checks.yml` row, task-log 1a line, P4-33 AC3 table), with no digits. The only contact details are the brief §8 values (email, LinkedIn, GitHub, city). |
| 2a | Local username / paths | PASS (with F1) | The local username (read from `whoami`) is in 0 of the changed site, CSS, C, ADR, architecture and new report files. It appears in `docs/product-brief.md`, `docs/raid-log.md` and `docs/task-log.md`, but only in lines already on `main` (the former GitHub handle, R4/R27/D5, accepted in wave 1d). **0 added lines in this wave's diff contain it.** `/Users/` and `/home/`: 0. `/private/tmp`/`scratchpad`: one new hit in `docs/qa/P4-30.md` line 8 (F1). The task-log hit (line 77, wave 1c) is the word "scratchpad" only, no path, already on `main`. |
| 2b | Private text in new docs | PASS (F2) | `docs/reviews/P4-33.md` cites evidence by ID and paraphrases only claims already on the public page or in the brief §6 table. It names some section headings of the private file and private-only grep terms as search patterns (F2). There is no phone, no address beyond city level and no unpublished career fact. `docs/qa/P4-30.md` cites no private content. The brief D10 amendment only records that the E32 repository is public and approved for linking (already live via P4-40). The architecture and ADR 0008 amendments hold only budget, naming and layout rules. |
| 3 | XSS / DOM safety | PASS | No JS changed. Added lines in the diff: 0 `innerHTML`, `eval(`, `document.write`, `on*=` handlers or `javascript:`. The `index.html` change is comments only. |
| 3a | CSP compliance | PASS | New CSS is plain selectors (`html:has(.site-header :focus)`, flex column, `min-inline-size`, `margin-block-start: auto`, `:nth-last-child(2)`). No `url()`, `@import` or `style=`, so it fits `style-src 'self'`. |
| 4 | Third-party resources | PASS | No new origins or links. `target="_blank"`: 0 added (still 0 in `site/`). Per `P4-30.md` and the task log, the W3C validator check that Nvard approved for this wave got HTTP 503 and was moved to release checks. The report says the page was not sent, and no other outside service was used. |
| 5 | Headers and meta | PASS | CSP meta and `referrer` (`strict-origin-when-cross-origin`) unchanged. The `<head>` is untouched. |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*`, `.DS_Store`. `git ls-files private`: 0. `git diff --cached`: empty. The 2 untracked files (`docs/qa/P4-30.md`, `docs/reviews/P4-33.md`) are fine to commit once F1 is fixed. No local servers on ports 8700–8799 or 9000–9999 still listening. |
| 7 | OG assets unchanged | PASS | `git hash-object` equals `HEAD:` blob for both: `design/og-image.svg` 6486144d…, `site/assets/img/og-image.png` a243a7e2…. `git diff --quiet HEAD` on both: no change. This supports the "rebuild byte-identical" claim for the `outline.c` change. |
| 8 | `pr-checks.sh` | PASS | `.github/` unchanged in this wave (last changed in 5dadff2, P4-38). Run on the working tree: all 6 sections OK, `RESULT: PASS`, exit 0. |

## Wave-3a F1 (`outline.c` bounds): CLOSED
- `if(argc<8){ ...usage...; return 1; }` now runs first in `main`, before any `argv` access. The file reads `argv[1]` to `argv[7]` only, so 8 is the right minimum.
- `if(n>512) n=512;` clamps the glyph count before `CTRunGetGlyphs`/`CTRunGetPositions` write into `CGGlyph g[512]` and `CGPoint p[512]`, and the loop `i<n` uses the clamped value. The stack overflow path is gone. Truncating runs longer than 512 glyphs is acceptable for a local tool that `gen.py` calls with fixed strings of 30 characters or fewer.

## Findings

### F1 (low, not blocking): `docs/qa/P4-30.md` line 8 contains an absolute scratchpad path
The Method section names the frozen-copy folder by its full `<scratchpad>/P4-30/` path. It does not contain the local username or the private number, but it exposed the local user id and a session id. It is also the only absolute local path in a tracked doc, and it becomes public when the repo goes public (RAID R32). Earlier waves kept to "no absolute paths" (wave-3a P4-29 note). Fix before the wave is committed: replace it with "a frozen copy in the scratchpad" (or `<scratchpad>/P4-30/`). This is a doc edit only, with no site change. It is not a merge blocker on its own, but the PM should apply it in the docs commit.

### F2 (informational): the P4-33 report lists private-file headings and private-only search terms
AC3's "Private-only text" row names the grep patterns used: section headings of the evidence file ("Master CV", "Items to confirm", "Discovery Q", "Precedence") and terms such as "content-key", "SoloDev" and the E3 score value. "content-key", "SoloDev", "self-reported" and the score value are already in tracked docs on `main` (brief §2/§6, backlog). The headings are structure labels, not personal facts. No action needed. If Nvard tightens R32 before release, this row could say "N private-only phrases (list kept outside the repo)".

### F3 (informational): the review context names QA ports 9100–9199, but `P4-30.md` used 8701/8705/8706
This is a process note, not a security issue. The servers are no longer running (I checked the listening sockets), and the ports were never 8640 or 8765.

## Result
P4-30: **PASS**. P4-33: **PASS**. There are no critical, high or medium findings. Wave-3a F1 is closed. Recommended before commit: apply F1 (replace the scratchpad path in `docs/qa/P4-30.md`). Wave 3b is cleared on the security gate.
