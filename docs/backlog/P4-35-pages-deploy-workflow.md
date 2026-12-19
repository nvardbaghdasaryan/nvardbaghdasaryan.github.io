# P4-35: GitHub Pages deploy workflow and repository settings
- Phase/Epic: 4 Build / E5 CI/CD | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-34 | Status: TODO

## User story
As Nvard, I want every merge to `main` to publish only the `site/` folder to GitHub Pages, so that the live site always matches the reviewed code and no docs or private files are served.

## Acceptance criteria
- AC1 Given `.github/workflows/pages.yml`, When inspected, Then it triggers on `push` to `main` and `workflow_dispatch`, runs checkout → configure-pages → upload-pages-artifact (`path: site`) → deploy-pages, with permissions exactly `contents: read`, `pages: write`, `id-token: write`, and `concurrency: { group: pages, cancel-in-progress: false }`.
- AC2 Given every action, When inspected, Then it is pinned by full commit SHA with the version in a comment.
- AC3 Given the repository settings, When checked, Then Pages source = "GitHub Actions", and branch protection on `main` requires a PR and the `checks.yml` job to pass, with no direct pushes. If the agent lacks admin rights, the exact steps are given to Nvard and her confirmation is logged in `docs/task-log.md`.
- AC4 Given the first deployment, When the Pages artifact is inspected, Then it contains only files from `site/` (no `docs/`, `.claude/`, `CLAUDE.md`, `private/`, `design/`).
- AC5 Given the deployment before the rename, When opened, Then the site is served (at the current account/repo path) with working relative assets; absolute URLs are "pending rename" (§9.3).

## Content sources
None.

## Out of scope
Account and repo rename (P4-36); custom domain.

## Notes for Coding Agent
- Owner: CI/CD Integration Agent. Create `.github/workflows/pages.yml`. Refs: architecture.md §9.1–9.2; ADR 0003.
- Until `site/index.html` exists on `main`, a deploy would publish an empty site; merge this after P4-01 or set it to `workflow_dispatch` only until the first sprint review.
