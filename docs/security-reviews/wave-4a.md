# Security Review: wave 4a (P4-42, P4-43)

| Field | Value |
|---|---|
| Reviewer | Security Reviewer agent |
| Date | 2026-12-22 |
| Scope | `git diff main...feature/wave-4a` (4 commits: b952b9e, f685441, 7e7b0e1, 32e7db9) |
| Files | `site/index.html`, `site/assets/css/{components,motion,sections,tokens}.css`, `site/assets/js/main.js`, `site/assets/js/modules/copy-email.js` (deleted), `docs/product-brief.md`, `docs/architecture.md`, `docs/adr/0008-…md`, `docs/task-log.md` |

## Verdicts

| Task | Verdict | Notes |
|---|---|---|
| P4-42 Hero (scroll-driven CSS), About text, Experience `<details>`, Projects cards | **PASS** | No findings above low |
| P4-43 Education & Certifications, Contact reduced to "Email me" + logo links | **PASS** | Two low findings (stale docs), one informational note |

## Checklist

| # | Check | P4-42 | P4-43 | Evidence |
|---|---|---|---|---|
| 1 | Secrets: no keys, tokens, credentials in tracked files or the diff | PASS | PASS | Grep of added lines for key/token/secret/password/bearer patterns: only false positives on file names. The verify URL path is a public badge ID, not a credential (see I-1) |
| 2a | Phone number absent | PASS | PASS | Phone candidates taken from `private/` and matched against every tracked file on the branch without printing them: 0 hits. `pr-checks.sh` check 2: no `tel:` or phone patterns. JSON-LD has no `telephone` |
| 2b | `private/` untracked | PASS | PASS | `git ls-files private` is empty; `.gitignore` lists `private/`; `pr-checks.sh` check 1 OK |
| 2c | No absolute local paths, scratchpad paths or local username in files added or changed by this wave | PASS | PASS | No hits in added lines. The decorative window bar text `~/job-search` (P4-42, `aria-hidden`) is a generic illustrative path, not a real local path and contains no username |
| 2d | Only approved contact details | PASS | PASS | Email (brief §8), GitHub and LinkedIn URLs are unchanged from approved values. No new personal data. Certificates approved in brief D11 (E35, E36) |
| 3 | XSS / DOM safety | PASS | PASS | No `innerHTML`, `outerHTML`, `insertAdjacentHTML`, `eval`, `document.write` in `site/`. No inline handlers or `javascript:` URLs (`pr-checks.sh` check 6). The only JS change removes a module; `main.js` import list updated consistently |
| 3b | Inline SVG safety | — | PASS | Certificate emblems and GitHub/LinkedIn logos contain only `polygon`, `circle`, `rect`, `ellipse`, `g`, `text`, `path` with geometry attributes and `transform`. No `<script>`, no `on*` attributes, no `foreignObject`, no `href`/`xlink:href`, no `<use>`, no `style` attributes. All carry `aria-hidden="true" focusable="false"` |
| 4 | Third-party resources | PASS | PASS | No new `src`, `@import` or `url()` in HTML or CSS; CSS additions contain only local `content:` strings. New outbound links are plain navigations (not resource loads): `academy.claude.com` verify link (new) and existing GitHub/LinkedIn URLs |
| 4b | External links https and match their text | PASS | PASS | All external hrefs are `https://`. "View on GitHub" → the matching repositories; "Verify the Claude Code 101 badge" → `academy.claude.com/verify/…`; GitHub icon (`aria-label="GitHub"`) → github.com profile; LinkedIn icon (`aria-label="LinkedIn"`) → linkedin.com profile. `pr-checks.sh` check 5: no `http://` |
| 4c | `target="_blank"` / rel | PASS | PASS | No `target="_blank"` anywhere in `site/`, so no `rel="noopener noreferrer"` needed. Referrer meta limits cross-origin referrers to the origin |
| 5 | CSP and referrer meta | PASS | PASS | CSP meta unchanged (`default-src 'none'; script-src 'self'; style-src 'self'; …; object-src 'none'; upgrade-insecure-requests`). No inline `style` attributes or `<style>`, no inline executable script (`pr-checks.sh` checks 3, 4). The scroll-driven hero is pure CSS in external stylesheets. `referrer` = `strict-origin-when-cross-origin` |
| 5b | Email exposure (ADR 0006) | PASS | PASS | Address appears only in `mailto:` hrefs (hero, services, contact, footer) and JSON-LD `email`. No JS assembly or obfuscation introduced. Visible address text removed by Nvard's decision (brief D11), see L-1 |
| 6 | Repository hygiene | PASS | PASS | Working tree clean before this report; nothing staged; `.gitignore` covers `private/`, `.env`, `.env.*`, `.DS_Store` |

`bash .github/scripts/pr-checks.sh .` on `feature/wave-4a`: **RESULT: PASS** (all 6 checks OK).

## Findings

| ID | Severity | Task | Finding | Recommendation |
|---|---|---|---|---|
| L-1 | low | P4-43 | ADR 0006 is now stale. Decision 1 says "the visible address is readable text inside a real `mailto:` link in Contact" and decision 4 describes the "Copy email" button and `copy-email.js`, both removed in this wave per brief D11. The security posture is unchanged or slightly better (address no longer shown as plain text), but the ADR no longer describes the site. | Solution Architect adds a short amendment to ADR 0006 referencing brief D11 (mailto-only CTAs, no visible address text, copy button removed). Not a blocker. |
| L-2 | low | P4-43 | `docs/architecture.md` still references the deleted module: file tree (`copy-email.js`), §4 components list (`.copy-email`, `.monogram`), the `main.js` loop sample including `copyEmail`, the §6.2 module table row, §8 JS task list, the P4-19 allowance row, and the live-region note ("Only the copy-email status"). | Update in the same ADR 0006 amendment pass or a docs chore. Not a blocker. |
| I-1 | info | P4-43 | The Claude Academy verify URL contains a badge identifier (`/verify/8e8e…6c49`). It is a public verification token that Nvard chose to publish (brief D11, E35). It reveals only the certificate it verifies, grants no access, and is a navigation link, not a resource load. The link was not fetched during this review. | None. If Nvard ever wants to unpublish it, remove the link; the token is the only way to reach the badge page. |

No critical, high or medium findings.

## Notes

- The `<details>` "Explore more" Experience block and project-card window previews are static markup; no new attack surface.
- Removing `copy-email.js` removes the only clipboard API use and the only `role="status"` live region; no residual references remain in `site/` (checked for `copy-email`, `copyEmail`, `contact__email`).
- No local server was needed for this review.
