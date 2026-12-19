# Security Review: Wave 1a (P4-01, P4-28, P4-34)

| Field | Value |
|---|---|
| Reviewer | Security Reviewer agent |
| Date | 2026-12-19 |
| Branch | `feature/wave-1a` (uncommitted working tree) |
| Scope | `site/**`, `.github/workflows/checks.yml`, `.github/scripts/pr-checks.sh`, `tools/raster.py`, modified `docs/raid-log.md`, `docs/task-log.md` |
| References | CLAUDE.md (Review granularity), architecture.md §9–10, ADR 0003 |

## Verdicts

| Task | Verdict | Notes |
|---|---|---|
| P4-01 Document shell | **PASS** | CSP matches §10.3 exactly; referrer meta present; no scripts, no inline styles, no external origins |
| P4-28 Favicon set | **PASS** | SVG has no scripts or external refs; raster files have no metadata text; generator is stdlib-only, no network |
| P4-34 PR guard workflow | **PASS** (with 3 low/medium hardening findings) | Pinned SHA verified, least-privilege token, no injection surface; guard meets AC1–AC6 and AC8 |
| **Overall wave 1a** | **PASS** | No critical or high findings |

## Checklist

| # | Item | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | Grep for key/token/password/PAT/AWS patterns in `site/`, `.github/`, `tools/`: none |
| 2 | Personal data | PASS | `git check-ignore private/cv-evidence.md` → ignored by `.gitignore:2`. The private phone number (checked in international, national and separator-tolerant forms) appears in **no** file under `site/`, `.github/`, `tools/`, `docs/`, `.claude/`, nor in any tracked file. No email/LinkedIn in `site/` yet (expected; Contact is a later task). `strings` on `favicon.ico` and `apple-touch-icon.png` shows no text metadata |
| 3 | XSS / DOM safety | PASS | No `innerHTML`, `eval`, `document.write`, `javascript:` or `on*=` handlers in `site/`. No JS shipped yet |
| 4 | Third-party resources | PASS | Zero external origins. No `url()`/`@import`/`http` in CSS. No `target="_blank"` links yet |
| 5 | Headers and meta | PASS | CSP meta is item 3 in `<head>` (before any resource) and byte-identical to §10.3. `referrer` = `strict-origin-when-cross-origin`. Meta-CSP limits (no `frame-ancestors`, HSTS) accepted in ADR 0003 / RAID AR-4 |
| 6 | Repo hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*`, `.DS_Store`. `git status`: only intended files; no previews from `tools/raster.py` in the tree; nothing staged |

## Workflow review (P4-34)

| Control | Result |
|---|---|
| Trigger | `pull_request` (not `pull_request_target`): fork PRs get a read-only token and no secrets. Correct |
| Permissions | Top-level `contents: read` only. Correct |
| Action pinning | `actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1`. Verified with `git ls-remote`: that SHA is the `v7.0.1` tag (and current `v7`) |
| `persist-credentials` | `false`. Correct |
| Script injection | No `${{ }}` expressions in any `run:` step. The only expression is `github.event.pull_request.number` in `concurrency.group` (integer, not shell-evaluated). PR titles, bodies and branch names never reach a shell. No risk |
| Timeout | `timeout-minutes: 5`. Good |
| Local run | `bash .github/scripts/pr-checks.sh .` on this branch → `RESULT: PASS` |

## Findings

### F1 (medium, P4-34): phone guard misses national and plus-less formats
I tested the variants without writing the number down. The guard **catches** `+374…` (compact, spaced, with parentheses) and `00374…`. It **misses**:
- national format with a leading `0` (`0XX XXXXXX`, the usual way Armenians write a number, and the form most likely to be pasted by mistake)
- `374…` with no `+`
- a bare digit run
- obfuscated forms (`&#43;`, fullwidth `＋`, zero-width characters)

The guard meets the spec (architecture §9.1 asks only for `tel:` + `\+374`), so this does not block the wave. The private phone number is absent from every file today. **Recommendation:** add a national-format pattern, e.g. `(^|[^0-9])0[1-9][0-9]([ .()-]*[0-9]){6}([^0-9]|$)` (Armenian 9-digit national numbers), and a `374[ .()-]*[0-9]{2}[ .()-]*[0-9]{3}` pattern. Check that they don't flag CSS hex or numeric tokens falsely (scope to `*.html`, `*.txt`, `*.xml`, `*.json` if needed). Track in RAID as a follow-up.

### F2 (low, P4-34): `http://` namespace exemption is not anchored
`sed -E "s#${NS_EXEMPT}##g"` strips the namespace string wherever it occurs, including as a URL **prefix**. Fixture `<img src="http://www.w3.org/2000/svg.example/x.png">` passes check 5. The host stays `www.w3.org` or `www.sitemaps.org`, and the CSP (`img-src 'self'`, `default-src 'none'`, `upgrade-insecure-requests`) blocks the load at runtime, so the real impact is negligible. **Recommendation:** anchor the exemption to the closing quote, e.g. `(http://www\.w3\.org/2000/svg|…)(["'])` → `\2`. Exempting only the exact namespace URIs is otherwise correct and minimal. Namespace URIs are identifiers and are never fetched.

### F3 (low, P4-34): guard does not cover `<style>` blocks, `on*=` handlers or `javascript:` URLs
Confirmed with a fixture: `<style>…</style>` and `<a onclick="…">` both pass. The CSP (`style-src 'self'`, `script-src 'self'` with no `unsafe-inline`) blocks all three in the browser, so they would show up as console CSP violations in QA rather than as vulnerabilities. **Recommendation:** extend check 3 with `<style[[:space:]>]` and check 4 with `[[:space:]]on[a-z]+[[:space:]]*=` and `javascript:`. This catches them at PR time.

### F4 (info, P4-34): scope and self-modification
- Checks 2–5 scan only `site/`. Because the repo is public (ADR 0003, AR-6), `docs/` is also publicly readable. Consider running the phone patterns over all tracked files (`git grep -E`), excluding `.github/scripts/pr-checks.sh`.
- `grep -I` skips binary files, so text chunks inside PNG/ICO are not scanned. Today's binaries are clean (verified by `strings`).
- A PR can edit `pr-checks.sh` itself to weaken the guard (inherent to `pull_request`). Reviewers should treat any diff under `.github/` as security-relevant. A `CODEOWNERS` entry for `.github/` would enforce that once the remote exists.

### F5 (info, P4-28): `tools/raster.py`
Stdlib only (`math`, `struct`, `zlib`, `sys`), no network, no `eval`/`subprocess`. Writes only to paths given on the command line. It is outside `site/`, so it is never deployed. No concerns.

## Required before merge
None. F1–F3 are recommended hardening for a follow-up task (suggest raising one RAID item and a small `chore` task before Sprint 2 content lands, when contact data first enters `site/`).
