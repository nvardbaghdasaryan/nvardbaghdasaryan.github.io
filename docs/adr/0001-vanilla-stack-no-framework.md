# ADR 0001: Vanilla HTML, CSS and JS with no framework and no build step

| Field | Value |
|---|---|
| Status | Accepted (Phase 1 gate, 2026-12-19) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; approved by Nvard at the gate |
| Related | CLAUDE.md §4, architecture.md §1, §5, §6 |

## Context

v1 is a single-page portfolio with about 9 sections of mostly static text, a few enhancements (mobile menu, active nav, reveal, one signature effect, copy email), and strict budgets: Lighthouse ≥ 95, under 500 KB, CLS 0. It is hosted on GitHub Pages and built by AI agents, and every change is reviewed by three reviewer agents. CLAUDE.md already sets the default stack as vanilla, with no npm and no build step unless an ADR changes it.

## Decision

Use hand-written **HTML5, CSS3 with custom properties, and native ES modules**.
- No framework (React, Vue, Svelte, Astro, Tailwind), no npm packages, no bundler, no transpiler, no static site generator.
- What is in `site/` is exactly what is deployed.
- One `index.html`. CSS is split into 6 files by concern, and JS into `main.js` plus 5 modules (architecture.md §5–6).

## Alternatives considered

| Option | Why not |
|---|---|
| Static site generator (Astro, Eleventy, Jekyll) | Adds a build step, a toolchain and dependency updates for one page. Partials and templating are not needed at this size. Jekyll is built into Pages, but Liquid adds a second language for reviewers |
| SPA framework (React/Vue/Svelte) | Content would depend on JS (fails the no-JS rule). Heavier payload. Hydration hurts TBT/LCP. Nothing in the content needs client-side state |
| Utility CSS framework (Tailwind) | Needs a build step to purge. Class-soup HTML is harder for reviewers to audit against evidence IDs |
| CSS preprocessor (Sass) | Native custom properties, `clamp()` and nesting cover our needs. A compiler would be a build step |

## Consequences

- Positive: zero dependencies to patch, so the supply-chain attack surface is almost zero; fastest possible load; every reviewer reads the exact deployed source; nothing to install, so onboarding is easy.
- Negative: no includes, so header and footer content lives in one file (acceptable for one page). No automatic minification. Uncompressed sizes are budgeted instead, and Pages gzips the files.
- Negative: ES modules need a local HTTP server for development (`python3 -m http.server`), which the README documents.
- Revisit if: v2 adds multiple pages (blog, Armenian version) and duplicated markup grows. That would need a new ADR, for example for Eleventy.
