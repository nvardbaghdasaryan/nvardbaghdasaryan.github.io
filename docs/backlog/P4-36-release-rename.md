# P4-36: Release checklist, including the account and repository rename
- Phase/Epic: 4 Build → 6 Release / E5 CI/CD | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: all Must tasks DONE; P4-35; **BLOCKED by DEP-2** (RAID D5: Nvard renames account `nanchik` → `nvardbaghdasaryan` and repo → `nvardbaghdasaryan.github.io`, D2/G3) | Status: TODO (account rename DEP-2 done 2026-12-21; now waits on D7, the repo creation and settings, see docs/release-checklist.md)

## User story
As Nvard, I want a single, repeatable release checklist that covers the rename and verifies the live site, so that the launch URL is final and every link works on day one.

## Acceptance criteria
- AC1 Given Nvard has renamed the account and then the repository (her action, D2/G3), When the CI/CD Integration Agent checks, Then the local `origin` remote is updated to the new URL and `git fetch` succeeds.
- AC2 Given the rename, When Pages settings are checked, Then the site is served at `https://nvardbaghdasaryan.github.io/` (root), HTTPS enforced.
- AC3 Given `site/`, When searched for the old account name, Then there are zero matches (§9.3).
- AC4 Given the live site, When checked, Then canonical, `og:url`, `og:image`, JSON-LD `url`/`sameAs`, sitemap, robots, the repo link, the task-log link and the GitHub profile links all resolve (HTTP 200, no "pending rename" left).
- AC5 Given `sitemap.xml`, When inspected, Then `<lastmod>` is the release date, and the build stats (P4-18) have been refreshed with a current "As of" date by the PM.
- AC6 Given the live URL, When Lighthouse mobile runs, Then Accessibility, Best Practices and SEO ≥ 95 and Performance ≥ 90 (brief G5); results are saved in `docs/qa/P4-36.md`.
- AC7 Given a share debugger (e.g. LinkedIn Post Inspector), When the URL is inspected, Then the OG title, description and image show correctly (if P4-29 is done).
- AC8 Given the release, When complete, Then a git tag `v1.0.0` exists on `main`, and the release is logged in `docs/task-log.md`; the Phase 6 gate is requested from Nvard.
- AC9 Given the checklist, When written, Then it is saved as a reusable list in the PR description (or a doc chosen by the PM), including the reminder for Nvard to update LinkedIn/GitHub profile links (brief G4).

### Amendment 2026-12-21 (security review wave-2b S-2b-1)
History above is kept. The How-built section (P4-17) now links `docs/task-log.md` and the repository directly. When the repo goes public, every tracked file is one click from the site.
- **AC10 (new, S-2b-1): no private data in tracked files.** Given the release commit on `main`, before the repo is made public or pushed to the renamed remote, When the CI/CD Integration Agent (with a Security Reviewer pass) searches all tracked files (`git ls-files`) and the full git history, Then there are 0 matches for the private phone number (in all common formats), 0 quotes from or paths into `private/` content, and `private/` is not tracked in any commit. Record the result in the release checklist and in `docs/security-reviews/` for the release. If anything matches, the release stops.
- **AC5 (reaffirmed):** `site/sitemap.xml` currently has `<lastmod>2026-12-21</lastmod>` from P4-27. It must be updated to the actual release date (YYYY-MM-DD) in the release commit.
- AC4 now explicitly covers the How-built repo and task-log links (P4-17), the ACIP repo link (P4-40) and the `og:image`/`twitter:image` URLs (P4-29). All must return HTTP 200.

### Amendment 2026-12-21 (Sprint 2 review: Nvard declined Lighthouse, manual checks only)
History above is kept. No Lighthouse runs on the live site.
- **AC6 now reads:** Given the live URL, When QA repeats by hand on the live site (browser DevTools only, no extensions or external scoring services) (a) the SEO checklist of P4-27 AC6 (amended) items (a)–(j), now with canonical and `og:url` resolving to HTTP 200; (b) the accessibility spot-checks of P4-30 AC1 (amended): one `h1`, landmarks, keyboard tab order with visible focus, JS-off readability, reduced motion, 320 px reflow; (c) the performance checks of P4-32 AC1 (amended) (a)–(d): LCP ≤ 2.5 s, CLS ≤ 0.01, no long task over 150 ms, zero console errors/CSP violations/404s, all over HTTPS, Then every item passes and the checklist is saved in `docs/qa/P4-36.md`. The brief G5 Lighthouse targets are replaced by this checklist for v1 (the PM records the G5 change in the RAID log).

## Content sources
Brief D2, G3/G4; architecture.md §9.2–9.3; ADR 0003.

## Out of scope
Custom domain; README/CHANGELOG (Phase 7, Project Summary Agent).

## Notes for Coding Agent
- Owner: CI/CD Integration Agent. No site code changes expected except `sitemap.xml` `<lastmod>`; any other fix goes back through a normal task.
- GitHub redirects the old repo URL after a rename, but the old `nanchik.github.io` Pages address does not redirect (RAID R4/R7).
