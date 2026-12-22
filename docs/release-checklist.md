# Release checklist (Phase 6, P4-36)

| Field | Value |
|---|---|
| Owner | Program Manager (plan), CI/CD Integration Agent (git, deploy), Nvard (GitHub account actions, approvals) |
| Status | DRAFT 2026-12-22, after the Sprint 3 gate (main 881623c) |
| Target | Live site at https://nvardbaghdasaryan.github.io/ (root, HTTPS) |
| Inputs | `docs/backlog/P4-36-release-rename.md` (with amendments), RAID R27, R32, D5, D7, I5; ADR 0003; architecture §9 |

This list is reusable (P4-36 AC9): copy it for later releases and tick each box. Steps marked **Nvard** are hers alone: agents never create GitHub things, push, or change settings without her explicit OK.

## Stage A: before anything leaves this computer

| # | Step | Who | Done when |
|---|---|---|---|
| A1 | Approve all site wording W1–W210 (`docs/status/sprint-3.md` §9) or send changes by item number | **Nvard** | Approval line in the task log |
| A2 | Decide what the public repo shows (R32): keep the full git history, or publish one fresh starting commit; keep or reword the docs that mention the course (17 docs files, no name, provider or date) | **Nvard** | Decision in the task log |
| A3 | Docs cleanup: replace the 13 older reports' scratchpad paths with "a scratchpad folder" (security wave-3b F1) | Coding Agent → 3 reviews | 0 hits for scratchpad paths in tracked files |
| A4 | Privacy scan of every tracked file and the full history (AC10): the private number in all formats, `private/` paths or quotes, `private/` never tracked | CI/CD + Security Reviewer | Report in `docs/security-reviews/release.md`; any hit stops the release |
| A5 | Release commit: `site/sitemap.xml` `<lastmod>` = release date; build stats recounted with the ADR 0005 A3 commands and "As of" = release date (AC5) | Coding Agent → 3 reviews | Merged to main |
| A6 | Optional: set this repo's commit author to the new noreply address (`54790228+nvardbaghdasaryan@users.noreply.github.com`) for future commits; past commits keep the old handle | CI/CD (on Nvard's OK) | `git config user.email` shows the new address |

## Stage B: GitHub (Nvard's account)

| # | Step | Who | Done when |
|---|---|---|---|
| B1 | Create a **public**, **empty** repository named exactly `nvardbaghdasaryan.github.io` (no README, licence or .gitignore) | **Nvard** | Repo page exists |
| B2 | Approve adding the remote and pushing `main` (first push ever) | **Nvard** (OK in chat) | — |
| B3 | Add `origin`, push `main` and the release tag (AC1, AC8) | CI/CD | `git fetch` succeeds |
| B4 | Settings › Pages › Source = **GitHub Actions** (D7) | **Nvard** | Pages shows "GitHub Actions" |
| B5 | Ruleset on `main`: pull request required, required check "Privacy and CSP guard", no force push, no bypass; `github-pages` environment limited to `main` (D7, P4-35 AC3) | **Nvard** (agents give click-by-click steps) | Settings show the rules |
| B6 | Deploy runs (`pages.yml`), only `site/` is published | CI/CD watches | Actions run green; URL serves the page |
| B7 | Optional (R27): hold the old `nanchik` username with a placeholder account so old links can't be taken | **Nvard** | — |

## Stage C: live checks

| # | Step | Who | Done when |
|---|---|---|---|
| C1 | Every link resolves (AC4): canonical, `og:url`, `og:image`, JSON-LD `url`/`sameAs`, sitemap, robots, repo, task log, ACIP repo, GitHub/LinkedIn profiles | QA | HTTP 200 list in `docs/qa/P4-36.md` |
| C2 | Manual live checklist (AC6 amended): SEO (a)–(j), accessibility spot-checks, performance (LCP ≤ 2.5 s, CLS ≤ 0.01, no task > 150 ms on a quiet machine, 0 errors) | QA | `docs/qa/P4-36.md` |
| C3 | W3C Nu validator on the live URL (approval needed again) | QA (on Nvard's OK) | Result logged |
| C4 | Safari + VoiceOver manual check and layout add-on (`docs/qa/P4-30.md`), now on the live URL | **Nvard** | Result in chat → logged |
| C5 | Link preview check (AC7) with a share inspector, e.g. LinkedIn Post Inspector (sends only the public URL; approval needed) | **Nvard** or QA on her OK | Title, description and image show |
| C6 | Tag `v1.0.0` on `main`, log the release (AC8) | CI/CD | Tag pushed |
| C7 | Update LinkedIn and GitHub profile links to the new site (brief G4) | **Nvard** | — |
| C8 | Phase 6 gate | **Nvard** | `GATE | Phase 6 Release | APPROVED` |

## Then Phase 7: Report
README ("two projects in one"), CHANGELOG, final status report (Project Summary Agent), then the Phase 7 gate.

## Known, accepted before release
RAID I5 (header name at 200% text-only zoom on small phones), the JS-off nav fade limit (I4), the relay without glow under reduced motion, P4-21 instant close, Firefox and real phones untested by agents.
