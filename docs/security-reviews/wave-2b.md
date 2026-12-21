# Security Review: Wave 2b

- **Reviewer:** Security Reviewer agent
- **Date:** 2026-12-21
- **Branch:** `feature/wave-2b` (uncommitted working tree, compared with `main` at 4fa177b)
- **Scope:** P4-16 services, P4-17 how-built relay, P4-19 contact, P4-27 SEO head (+ `site/robots.txt`, `site/sitemap.xml`), P4-40 ACIP repo link. Files: `site/index.html`, `site/assets/css/components.css`, `site/assets/css/sections.css`, `site/robots.txt`, `site/sitemap.xml`, plus the docs diff (`docs/task-log.md`, `docs/sprint-plan.md`, `docs/backlog/*`).
- **References:** brief §8 (public contacts), D1 (no phone), D2, D6; architecture §10.3 (CSP, link policy); ADR 0006 (mailto subjects); backlog P4-16, P4-17, P4-19, P4-27, P4-40; `private/cv-evidence.md` E32 publication note (repo public and approved for linking, 2026-12-21).
- **Method:** local, read-only. No outside services were used (the Schema.org validator was not used; the JSON-LD was checked by hand). No local server was needed.

## Verdicts

| Task | Verdict | Notes |
|------|---------|-------|
| P4-16 | **PASS** | Two service cards. Both mailto CTAs use exactly `?subject=Portfolio%20inquiry%20(project)` (ADR 0006). Other links are in-page anchors (`#how-built`, `#projects`). No personal data beyond the approved email. |
| P4-17 | **PASS** | Static `<ol>` of phases, agent roles and gates. Its text holds no personal data. The two external links go to `https://github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io` and `.../blob/main/docs/task-log.md` (https, same tab, Nvard's own account). The `data-js="relay"` hook goes to the P4-20 stub `relay.js`, which has no DOM-injection sinks. The new CSS has no `url()` or `@import`. The only `content` value is an empty string (`content: ""`) for connectors. |
| P4-19 | **PASS** | A visible mailto with `?subject=Portfolio%20inquiry`, plus LinkedIn and GitHub links that match brief §8 exactly. No `tel:` link and no phone. The copy button is `type="button"`, starts `hidden` and is wired only by the stub `copy-email.js` (empty `init`), so nothing runs and the no-JS view is safe. The inline SVG icons hold only `<path>` elements with `fill`/`stroke` attributes. They have `aria-hidden="true"` and no `<script>`, `<use>`, `href`/`xlink:href`, `<foreignObject>`, `<image>` or external references. |
| P4-27 | **PASS** | The JSON-LD Person (checked by hand) is valid JSON and holds only approved data: name, jobTitle "Technical Program Manager and Applied AI Solution Builder" (D6/A1 wording), `mailto:` approved email, site URL, `sameAs` LinkedIn and GitHub (brief §8), and `addressLocality` Yerevan with `addressCountry` AM. It has no `telephone`, no street address and no birth date. The OG/Twitter meta holds only name, title, public description and site URL. Icon links are same-origin, and `favicon.svg` (from P4-28) has no scripts or external refs. `robots.txt` has `Allow: /` plus the sitemap URL only. `sitemap.xml` lists only the home URL. Neither exposes any hidden path. |
| P4-40 | **PASS** | Card 1 links to `https://github.com/nvardbaghdasaryan/agentic-career-intelligence-platform` (https, no tracking parameters, no `target`). The repo is public and Nvard approved the link on 2026-12-21 (E32 note, task-log DECISION). The card still has no plugin names and no metrics. |

## Checklist

| # | Check | Result | Notes |
|---|-------|--------|-------|
| 1 | Secrets | PASS | No keys, tokens or credentials in the diff, the new files or the tracked files. |
| 2a | Phone (D1) | PASS | No `tel:` links. The private number (full, local and leading-zero forms, with any separators) appears in no working-tree file outside `private/`. That includes the untracked `robots.txt`, `sitemap.xml`, `P4-40` spec, JSON-LD and meta. It also appears in none of the 50 revisions in `git rev-list --all`, and not in the review scratchpad. The pattern was self-tested against the source file (1 hit there). The number is not reproduced in this report. |
| 2b | Other personal data | PASS | Public data only: name, Yerevan/AM, `baghdasaryan.nvard@gmail.com`, `linkedin.com/in/nvard-baghdasaryan`, `github.com/nvardbaghdasaryan` (brief §8, D2). |
| 2c | `private/` leakage | PASS | Nothing under `private/` is tracked or was ever committed (`git log --all --name-only`). No evidence-file wording, internal notes, plugin names or the old account name appear in `site/`. New HTML comments contain evidence IDs and task IDs only. The docs diff contains no personal data beyond what is already public. |
| 3 | XSS / DOM safety | PASS | No inline `style`, `<style>`, `on*` handlers, `javascript:` URLs, `<iframe>`/`<object>`/`<embed>` or `srcdoc`. The only `<script>` elements are the external module `assets/js/main.js` and the anchored `application/ld+json` data block (non-executable). `site/assets/js` has no `innerHTML`, `outerHTML`, `insertAdjacentHTML`, `eval`, `new Function` or `document.write`. |
| 4 | Third-party resources and links | PASS | Every external link is https and points to an approved, Nvard-owned destination: LinkedIn profile, `github.com/nvardbaghdasaryan`, the site repo, the site repo's task log, and the ACIP repo. No `target="_blank"` anywhere, so `rel` is not needed (§10.3 same-tab policy). No new third-party resources are loaded, and every resource is same-origin. |
| 5 | Headers and meta | PASS | The CSP meta tag is unchanged from §10.3 (`git diff` touches no CSP line), and `referrer` stays `strict-origin-when-cross-origin`. The JSON-LD data block is not script execution, so `script-src 'self'` still holds with no change. Icons are same-origin (`img-src 'self'`). |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*` and `.DS_Store`. Nothing is staged (`git diff --cached` is empty). The untracked files (`site/robots.txt`, `site/sitemap.xml`, `docs/backlog/P4-40-acip-repo-link.md`) are intended deliverables and contain nothing sensitive. |
| - | `bash .github/scripts/pr-checks.sh .` | PASS | All 6 guard checks passed (exit 0). |

## Findings

| ID | Severity | Task | Finding | Recommendation |
|----|----------|------|---------|----------------|
| S-2b-1 | Low (informational) | P4-17, P4-27 | The repo and task-log links in How-built, plus the `og:url`, JSON-LD `url` and sitemap/robots URLs, point at `nvardbaghdasaryan/nvardbaghdasaryan.github.io` and its Pages domain. These do not resolve until the Release push (P4-36). The PM has accepted this. The account is renamed, so no third party can claim the namespace. When the repo goes public, `docs/task-log.md` (now linked directly from the site) and every other tracked doc become one click away. The docs reviewed here hold no private data. | At Release, the CI/CD Integration Agent checks that the links resolve. Each later review keeps checking that tracked docs never quote the private number or private notes. |
| S-2b-2 | Low (informational) | P4-19 | The copy-email button and the `role="status"` region are wired to a no-op stub until P4-25. | When P4-25 is reviewed, check that the status message is set with `textContent` (not `innerHTML`) and that the copied value is the static address, not a value read from user-controllable input. |

No critical, high or medium findings.

**Overall: PASS. All five tasks (P4-16, P4-17, P4-19, P4-27, P4-40) pass.**
