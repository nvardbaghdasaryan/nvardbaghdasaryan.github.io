# Security Review: Wave 2c

| Field | Value |
|---|---|
| Wave | 2c |
| Branch | `feature/wave-2c` (from `main` 7069768), changes uncommitted |
| Reviewer | Security Reviewer agent |
| Date | 2026-12-21 |
| Scope | `site/index.html` (region:stats), `site/assets/css/components.css` (block:stats), `docs/adr/0005-build-stats-data.md` (Amendment 2026-12-21), `docs/backlog/P4-18-build-stats.md` (amendment notes), `docs/task-log.md` (new lines) |

## Verdict per task

| Task | Verdict | Notes |
|---|---|---|
| P4-18 Build stats | **PASS** | No findings at critical, high or medium. One informational note. Wording ("Build stats" h3, "As of" line) is pending Nvard at the Sprint 2 review, as scheduled. This is not a security issue. |

## Checklist

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | Diff vs `main` scanned for key/token/secret/password patterns: no matches. |
| 2 | Personal data | PASS | The private phone number does not appear in the diff (checked against `private/` by pattern match, number not reproduced here). The only numeric matches from `private/` were calendar dates. No `private/` paths, `cv-evidence` references, local filesystem paths or usernames in the diff. The stats are process counts, not career claims, so no evidence ID is needed. |
| 3 | XSS / DOM safety | PASS | Static markup only (`dl` / `dt` / `dd` / `data` / `time`). No JS added or changed. No `innerHTML`, `eval`, `document.write`, inline handlers or `javascript:` URLs. |
| 4 | Third-party resources | PASS | No new origins, links or `target="_blank"`. |
| 5 | Headers and meta | PASS | CSP meta (`default-src 'none'; script-src 'self'; style-src 'self'; …`) and `referrer` = `strict-origin-when-cross-origin` are unchanged from `main`. The new CSS needs no CSP change. |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*`, `.DS_Store`. `private/` and `.DS_Store` files show as ignored. Nothing staged (`git diff --cached` is empty). No tracked files under `private/`. |
| 7 | `pr-checks.sh` | PASS | `.github/scripts/pr-checks.sh`: all 6 guards OK, exit 0. |
| 8 | Inline styles / scripts | PASS | No `style=` attributes, `<style>` or inline `<script>` added (also confirmed by pr-checks 3, 4 and 6). |

## Findings

### F1 (informational, no action needed): HTML source comment is public
`<!-- Counts per ADR 0005 from docs/task-log.md and the review folders at main 7069768 -->` will ship in the public page source. It names only repository documents that are public by design and a commit hash from the same public repository. It reveals nothing private or internal. Acceptable.

### Doc changes (public at release)
The ADR 0005 amendment, the P4-18 spec notes and the new task-log lines contain only process data: label rename, counting rules, `git`/`grep` commands that read the committed `main` tree, CSS byte budgets, and Nvard's decision recorded by first name, which is already public on the site. There is no contact data, no `private/` content and no local paths. The A3 commands only read data and run against `main`. They are safe to publish.

## Result
P4-18: **PASS**. Wave 2c is cleared on the security gate.
