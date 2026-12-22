# P4-27: SEO and social head: icons links, Open Graph, Twitter, JSON-LD, robots, sitemap
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-01, P4-28 | Status: TODO

## User story
As a recruiter who finds or shares her link, I want a correct title, description, preview card and structured data, so that the site shows up well in search and looks professional when shared.

## Acceptance criteria
- AC1 Given `slot:icons-social`, When inspected, Then it contains in §10.1 order: `<link rel="icon" href="favicon.ico" sizes="32x32">`, `<link rel="icon" href="assets/img/favicon.svg" type="image/svg+xml">`, `<link rel="apple-touch-icon" href="assets/img/apple-touch-icon.png">`, then `og:type` website, `og:site_name` "Nvard Baghdasaryan", `og:title` (= `<title>`), `og:description` (= meta description), `og:url` and `og:image` (absolute, §9.3), `og:image:alt` (§10.2), `og:image:width` 1200, `og:image:height` 630, `twitter:card` `summary_large_image`, `twitter:image`.
- AC2 Given `slot:json-ld`, When inspected, Then it contains one `<script type="application/ld+json">` Person exactly as architecture.md §10.2 (email from brief §8, LinkedIn from brief §8), with NO `telephone` and NO `worksFor`; it passes the Schema.org validator with zero errors.
- AC3 Given `site/robots.txt`, When fetched, Then it contains `User-agent: *`, `Allow: /`, `Sitemap: https://nvardbaghdasaryan.github.io/sitemap.xml`.
- AC4 Given `site/sitemap.xml`, When validated, Then it is a valid sitemap with one `<url>` (`https://nvardbaghdasaryan.github.io/`) and a `<lastmod>` in `YYYY-MM-DD`.
- AC5 Given all absolute URLs, When grepped, Then they use `https://nvardbaghdasaryan.github.io/` or `https://github.com/nvardbaghdasaryan`; zero `nanchik`, zero `http://`.
- AC6 Given Lighthouse SEO, When run locally, Then the score is ≥ 95 (canonical may be flagged until release; note it).
  - **Amended 2026-12-21 (Sprint 2 review: Nvard declined Lighthouse, manual checks only). AC6 now reads:** Given the page source and the served files on the local server, When QA checks by hand (view-source, browser DevTools Elements/Network panels only; no Lighthouse, no extensions, no external services), Then every item passes: (a) HTTP 200 for `/`, `/robots.txt`, `/sitemap.xml`; (b) `<html lang="en">`; (c) exactly one `<title>`, non-empty; (d) exactly one `meta name="description"`, non-empty, ≤ 160 characters; (e) `meta name="viewport"` present with `width=device-width, initial-scale=1` and no `user-scalable=no` or `maximum-scale` below 5; (f) one `link rel="canonical"` with an absolute `https://` URL; (g) no `meta name="robots"` with `noindex`/`nofollow`, and `robots.txt` does not disallow `/`; (h) every `<a>` has descriptive text or an accessible name (no bare "click here"/"read more") and a crawlable `href` (no `javascript:`); (i) every `<img>` has an `alt` attribute; (j) the JSON-LD block parses as valid JSON (paste into the DevTools console `JSON.parse(...)`). Canonical and `og:url` not resolving before release are expected (S-2b-1); note them, they are not failures. Results are recorded as a checklist in the QA report.

## Content sources
Meta description evidence: E0, E1, E32, E33 (set in P4-01). JSON-LD: brief §8 (public contacts only), E33 (jobTitle descriptor).

## Out of scope
Creating the icon and OG image files (P4-28, P4-29). Missing files before those merge are acceptable only on a branch; this PR must not merge before P4-28 (the PM sequences it), so no 404s reach `main`.

## Notes for Coding Agent
- Modify: `index.html` `slot:icons-social` and `slot:json-ld`; create `site/robots.txt`, `site/sitemap.xml`.
- Merge order: after P4-28 (icons exist). If P4-29 is not merged yet, keep the OG image tags in the PR only if the PM confirms P4-29 merges in the same sprint; otherwise omit `og:image`/`twitter:image` and add them in P4-29.
