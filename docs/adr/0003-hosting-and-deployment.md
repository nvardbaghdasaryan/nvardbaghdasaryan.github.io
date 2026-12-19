# ADR 0003: Hosting on GitHub Pages, deployed by GitHub Actions from `main`

| Field | Value |
|---|---|
| Status | Accepted 2026-12-19 (G3: rename repo to nvardbaghdasaryan.github.io) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; CI/CD Integration Agent implements; Nvard approves |
| Related | Brief D2, RAID A1, DEP-2 / D5; architecture.md §2, §9 |

## Context

- The site must be free, static and HTTPS, at `nvardbaghdasaryan.github.io` (D2). Nvard renames the GitHub account from its current name to `nvardbaghdasaryan` before Release.
- All changes reach `main` only through PRs (CLAUDE.md).
- The repository also contains SDLC docs, agent definitions and a gitignored `private/` folder. Only the website should be published.

## Decision

1. **GitHub Pages with source = "GitHub Actions"** (not "deploy from branch").
2. **Deploy only the `site/` folder.** The workflow `.github/workflows/pages.yml` runs on push to `main` and on manual dispatch: checkout → configure-pages → upload-pages-artifact (`path: site`) → deploy-pages. Minimal permissions (`contents: read`, `pages: write`, `id-token: write`), `concurrency: pages`.
3. **PR guard workflow** `.github/workflows/checks.yml` (shell only, no npm). It fails the PR if:
   - a tracked path is under `private/`
   - `site/` contains `tel:` or the Armenian country-code pattern
   - the HTML contains inline `style=""` attributes or inline executable `<script>`
   - `site/` contains any `http://` reference
4. **Pin third-party actions by full commit SHA**, with the version in a comment.
5. **Branch protection on `main`:** PR required, checks must pass, no direct pushes.
6. **Address:** the repository should be renamed to `nvardbaghdasaryan.github.io` together with the account rename, so the site is served at the root (gate decision G3). All internal paths are relative, so the site also works if it is served at `/<repo>/`. The few absolute URLs (canonical, OG, JSON-LD, sitemap) are written with the final address from day one (architecture.md §9.3).

## Alternatives considered

| Option | Why not |
|---|---|
| Deploy from branch `main` / root | Publishes everything in the repo (docs, `.claude/`, CLAUDE.md) as web pages, and no guard step can run before publishing |
| Deploy from `gh-pages` branch | Needs a second branch and a push action with write token. More moving parts than the official Pages actions |
| `docs/` folder as the Pages source | Conflicts with our `docs/` (SDLC artifacts) |
| Netlify / Vercel / Cloudflare Pages | Would allow real security headers, but adds an account, a third party and DNS. The brief chose the free GitHub address |
| Custom domain | Not requested for v1. It can be added later with a CNAME without architectural change |

## Consequences

- Positive: free, HTTPS by default, a single vendor, an auditable deployment history in Actions, and only intended files are public on the web.
- Negative: no custom HTTP headers. CSP is set by `<meta>` and cannot include `frame-ancestors`, reporting or HSTS (accepted, architecture.md §10.3, RAID AR-4).
- Negative: free Pages needs a **public repo**, so `docs/` is publicly readable on GitHub. This is intended (proof for "How this site was built"), but the no-PII rule applies to docs too (AR-6).
- Dependency: the account and repo renames happen before Release (DEP-2). Until then, absolute URLs point to the future address, and QA marks them "pending rename".
