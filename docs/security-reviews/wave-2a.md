# Security Review: wave 2a

- **Branch:** `feature/wave-2a` (uncommitted working tree vs `main`)
- **Reviewer:** Security Reviewer agent
- **Date:** 2026-12-21
- **Scope:** P4-09 hero, P4-10 about, P4-11 expertise, P4-12 experience, P4-13 projects, P4-14 AI & Automation. These are the first sections with real personal content. Files: `site/index.html`, `site/assets/css/components.css`, `site/assets/css/sections.css`, plus `docs/task-log.md` and `docs/raid-log.md`.
- **References:** brief D1 (no phone), D4, D5 (course never named), §8 public contacts; architecture §10.3 (CSP, link policy), §9.2; ADR 0006 (mailto); backlog P4-09 to P4-14; publication notes in `private/cv-evidence.md`.

## Verdicts

| Task | Verdict | Notes |
|------|---------|-------|
| P4-09 | **PASS** | Name, "Yerevan, Armenia" and the approved email appear only in the mailto. Subject is exactly `Portfolio%20inquiry` (AC2, ADR 0006). The monogram and grid motif are pure CSS gradients with no `url()`. |
| P4-10 | **PASS** | Public facts only (location, years, focus, target roles E31). No phone and no course reference. |
| P4-11 | **PASS** | Chip text only. Tool names come from E27, E5 and E30. |
| P4-12 | **PASS** | Employers, titles and dates are already public CV facts. Education (E28) is public CV data. No internal notes, and E3 ("7.5") is omitted. |
| P4-13 | **PASS** | E32 card has no link, no repo URL, no plugin names, no metrics, and shows the "Private repository, walkthrough on request" note. Card 2 links only to `#how-built` and the approved public repo URL (https, same tab). |
| P4-14 | **PASS** | E29 is shown as "Skills I've gained" only. The course name, provider and date do not appear anywhere (D5). |

## Checklist

| # | Check | Result | Notes |
|---|-------|--------|-------|
| 1 | Secrets | PASS | No keys, tokens or credentials in the diff or in tracked files. |
| 2a | Phone (D1) | PASS | No `tel:` links. The private number appears in no working-tree file outside `private/` and in none of the 42 revisions in `git rev-list --all` (both `git grep` across all revisions and `git log -S`). The pattern covers the full number and its grouped and local forms, and it was self-tested against the source file (1 hit there). The number is not reproduced in this report. |
| 2b | Other personal data | PASS | Public data only: name, Yerevan, `baghdasaryan.nvard@gmail.com` (hero mailto, G6/ADR 0006), LinkedIn and GitHub (footer, unchanged). |
| 2c | Evidence-file publication notes | PASS | D5/E29: course never named. E32: no repo link and no plugin names (`cv-jd-fit-analyzer` and `evidence-based-cv-tailor` are absent from `site/`; P4-13 AC3 default). Nothing from the evidence file's internal notes (date-overlap notes, ownership boundaries, "Current headline", the `nanchik` URL or the private repo names) is published. |
| 2d | HTML comments (public in view-source) | PASS | Every new comment has the form `<!-- evidence: E.. -->` with evidence IDs only. No quotes from the evidence file, no notes, no private wording. Existing region/slot comments contain only task IDs. |
| 3 | XSS / DOM safety | PASS | No inline `style`, `<style>`, inline scripts, `on*` handlers or `javascript:` URLs. No `innerHTML`, `eval`, `document.write`, `outerHTML` or `insertAdjacentHTML` in `site/assets/js`. `data-reveal` is an inert attribute hook. |
| 4 | Third-party resources and links | PASS | New external link: `https://github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io` (P4-13 AC4, architecture §9.2). It uses https, has no `target="_blank"` and opens in the same tab (§10.3). New CSS has no `url()`, `@import` or external origins (gradients only). |
| 5 | Headers and meta | PASS | The CSP meta tag matches §10.3 exactly, and the `referrer` meta is unchanged. The wave adds no resource types or origins, so no CSP change is needed. |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env` and `.DS_Store`. Nothing under `private/` is tracked or was ever committed (`git log --all --name-only`). Nothing is staged. The docs diff (task-log, RAID) contains no personal data beyond what is already public. |
| - | `bash .github/scripts/pr-checks.sh .` | PASS | All 6 guard checks passed. |

## Findings

| ID | Severity | Task | Finding | Recommendation |
|----|----------|------|---------|----------------|
| S-2a-1 | Low (informational) | P4-13 | The repo link `github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io` points at a repository that does not exist under that name until the repo rename and push happen (G3, P4-36). Nvard reports that the account rename is done, so another party cannot claim the namespace. The only risk is a 404 before Release. This repo will also be public, so everything under `docs/` becomes readable. This was already intended, and the docs reviewed here hold no private data. | CI/CD Integration Agent checks that the link resolves at Release (P4-36). Keep re-checking that tracked docs never quote the private number or E32 plugin and repo details. |

No critical, high or medium findings.

**Overall: PASS. All six tasks pass.**
