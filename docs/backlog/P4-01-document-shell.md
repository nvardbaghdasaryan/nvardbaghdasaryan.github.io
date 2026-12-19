# P4-01: Document shell, `site/` scaffold and file-ownership regions
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: none | Status: TODO

## User story
As the Coding Agent team, I want one `index.html` skeleton with the full head, landmarks, skip link and one marked region per section, so that later tasks can build sections in parallel without editing each other's lines.

## Acceptance criteria
- AC1 Given the repo, When the PR is merged, Then `site/` exists with the folders of architecture.md §2 (`assets/css`, `assets/js/modules`, `assets/fonts`, `assets/img`) and `site/index.html`; nothing outside `site/` is created except this task's own files.
- AC2 Given `site/index.html`, When it is opened, Then `<html lang="en">` and the `<head>` contain, in this order, §10.1 items 1–7 and 9: charset, viewport, the CSP meta with the exact policy in §10.3, referrer meta, the title `Nvard Baghdasaryan | TPM & Applied AI Solution Builder`, the meta description (AC8), canonical `https://nvardbaghdasaryan.github.io/`, `color-scheme` dark, `theme-color` `#0B0D12`, and the six stylesheet links in §5.1 order (no `@import`).
- AC3 Given the head, When inspected, Then it contains three empty, commented slots in §10.1 order: `<!-- slot:font-preload (P4-03) -->` before the stylesheets, `<!-- slot:icons-social (P4-27) -->` after them, `<!-- slot:script (P4-20) -->`, and `<!-- slot:json-ld (P4-27) -->` last.
- AC4 Given the body, When inspected, Then it contains in order: `a.skip-link` "Skip to content" → `#main` as the first focusable element; `<header class="site-header">` region; `<main id="main">` with 9 `<section>`s with ids `top, about, expertise, experience, projects, ai, services, how-built, contact` (§3.1); `<footer class="site-footer">` region.
- AC5 Given each region (header, each section, footer), When inspected, Then it is wrapped in `<!-- region:<name> (P4-xx) -->` … `<!-- /region:<name> -->` naming the owning task (see Notes), with one blank line between regions so later diffs do not touch adjacent lines.
- AC6 Given each non-hero section shell, When inspected, Then it follows §3.3: `class="section"`, `aria-labelledby="<id>-title"`, `.container`, `header.section__header` with `p.section__label` (number per §3.1) and an `h2.section__title` with the plain label text (e.g. "About") as placeholder. The hero shell has exactly one `h1` containing the name "Nvard Baghdasaryan". No heading level is skipped.
- AC7 Given the six CSS files, When inspected, Then each exists with a header comment and the owner-marked blocks listed in Notes (e.g. `/* == block:timeline (P4-12) == */`), each empty.
- AC8 Given the meta description, When measured, Then it reads exactly "Technical Program Manager and Applied AI Solution Builder in Yerevan, Armenia. 8+ years of delivery, from Microsoft Bing programs to AI agents I build." (150 chars; evidence E0, E1, E32, E33), and an HTML comment after it lists the evidence IDs.
- AC9 Given the page served by `python3 -m http.server 8000 --directory site`, When loaded in Chrome, Then the console shows zero errors and zero CSP violations, and the W3C Nu validator reports zero errors.
- AC10 Given JS is disabled, When the page loads, Then all section labels and headings are visible, and pressing Tab once focuses the visible skip link, which moves focus to `main`.

## Content sources
E0, E1, E32, E33 (meta description only). No other career content in this task.

## Out of scope
Section content, styles inside blocks, font files, JS, icons, OG/Twitter meta, JSON-LD, robots/sitemap.

## Notes for Coding Agent
- Create: `site/index.html`; empty-with-markers `site/assets/css/{tokens,base,layout,components,sections,motion}.css`; `.gitkeep` in `assets/js/modules`, `assets/fonts`, `assets/img`.
- Region owners in `index.html`: header P4-07 · top P4-09 · about P4-10 · expertise P4-11 · experience P4-12 · projects P4-13 · ai P4-14 (P4-15 edits only the course line inside it) · services P4-16 · how-built P4-17 (P4-18 owns the nested `region:stats`) · contact P4-19 · footer P4-08. Put an empty nested `<!-- region:stats (P4-18) -->…<!-- /region:stats -->` inside the how-built section after the relay placeholder.
- CSS blocks: `tokens.css` whole file P4-02 · `base.css` whole file P4-04 · `layout.css`: `primitives` P4-05, `header-nav` P4-07, `footer` P4-08 · `components.css`: `button-card-chip` P4-06, `nav-toggle` P4-07, `monogram` P4-09, `facts` P4-10, `timeline` P4-12, `project-card` P4-13, `service-card` P4-16, `relay` P4-17, `stats` P4-18, `contact-links` P4-19, `copy-email` P4-19, `scroll-progress` P4-26 · `sections.css`: one block per section, owned by that section's task · `motion.css`: `hover` P4-06, `nav` P4-21, `reveal` P4-23, `relay` P4-24, `scroll` P4-26.
- Each later task writes **only** inside its own region/block. The PM still merges same-file PRs one at a time (rebase before merge).
- Architecture refs: §2, §3.1, §3.3, §3.4, §5.1, §10.1–10.3. No `style=""`, no inline script.
