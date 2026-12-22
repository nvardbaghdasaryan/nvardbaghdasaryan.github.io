# Architecture: Nvard Baghdasaryan Portfolio (v1)

| Field | Value |
|-------|-------|
| Phase | 1 Architecture |
| Task | P1-01 |
| Owner (agent) | Solution Architect |
| Approver | Nvard Baghdasaryan |
| Status | APPROVED 2026-12-19 by Nvard (Phase 1 gate). Amended 2026-12-21 after the Sprint 1 review, and 2026-12-22 with the wave 3a follow-ups (see below) |
| Date | 2026-12-19 (amended 2026-12-21, 2026-12-22) |
| Inputs | `CLAUDE.md`, `docs/product-brief.md` (APPROVED 2026-12-19), `docs/raid-log.md`, `docs/status/sprint-1.md`, Sprint 1 review decisions in `docs/task-log.md` (2026-12-21), code reviews `docs/reviews/wave-1a.md`, `wave-1b.md`, `wave-1d.md`, `wave-2a.md`, `wave-2b.md`, `wave-2c.md`, `wave-3a.md` |
| ADRs | [0001](adr/0001-vanilla-stack-no-framework.md) · [0002](adr/0002-design-tokens-and-visual-identity.md) · [0003](adr/0003-hosting-and-deployment.md) · [0004](adr/0004-font-loading.md) · [0005](adr/0005-build-stats-data.md) · [0006](adr/0006-email-exposure-and-spam.md) · [0007](adr/0007-single-page-progressive-enhancement.md) · [0008](adr/0008-budget-revision-after-sprint-1.md) |

Purpose: the Coding Agent should not have to make any design decision. If something is not covered here, the Coding Agent asks the PM before building it. It must not improvise.

Contact values (email, LinkedIn URL) are not repeated in this document. The single source is `docs/product-brief.md` §8. Where this document shows `<EMAIL>`, the Coding Agent uses the approved email from the brief.

### Amendments after Sprint 1 review (2026-12-21)

Nvard approved these at the Sprint 1 review (`docs/task-log.md`, 2026-12-21). The Architect wrote the exact wording and numbers. Where an amended section conflicts with a backlog AC written earlier, the amended section wins until the BA updates the AC.

| # | Change | Sections | RAID |
|---|---|---|---|
| A1 | Request budget: target **≤ 16**, hard cap **18** (was 12 / 15), with the counted file list | §8, §8.1, ADR 0008 | R22 |
| A2 | CSS budget: target **≤ 28 KB (28,672 B)**, hard cap 30 KB (30,720 B) kept, with a per-task allowance table and a Sprint 2 reclaim step | §5.1, §6.4, §8, §8.2, ADR 0008 | R28 |
| A3 | Scroll offset: **one** mechanism only, `html { scroll-padding-top: calc(var(--header-h) + var(--space-4)) }`. The `[id] { scroll-margin-top }` rule is removed | §3.4, §11 | R24 |
| A4 | New tokens: `--target-min`, `--border-width`, `--focus-ring-offset`, `--z-header`, `--z-skip-link`, `--color-border-accent`; `--focus-ring-width` (already in `tokens.css`) is now documented | §4.1, §4.2, §4.10, §11 | Sprint 1 review item 6 |
| A5 | Chips get a 1 px `--color-border-accent` border, so they read as shapes inside cards | §4.1, §4.2, §4.10 | R23 |
| A6 | Mobile header below 64em: Contact sits outside the collapsible list, the two-row header is kept with and without JS, the open panel has a max height and scrolls, and the no-JS row gets an edge-fade scroll cue | §6.2, §6.2.1, §7, §12 | R26, R29 |
| A7 | New risks AR-9 and AR-10, and trade-offs AT-3 and AT-4 | §12 | |

Implementation routing: A3, A4 and A5 are built by one **Sprint 2 cleanup task** in wave 2a (new; the PM assigns the ID). It merges before the section tasks, so they use the new tokens. A6 is built by P4-21 in Sprint 3. A1 and A2 are measured by QA at every wave and by P4-32.

### Amendment 2026-12-22, wave 3a follow-ups

Documentation only. **This amendment requires no change to `site/`.** It records decisions that were already made in reviews, aligns the text with what was built and accepted, and closes the open Architect follow-ups from the Sprint 1 and Sprint 2 code reviews. Items that would change CSS are marked **"later, P4-31/P4-32, only if bytes allow"**. They are optional cleanups, not requirements, because the CSS total after wave 3a is 28,660 B against the 28,672 B target (§8.2).

| # | Change | Source | Sections | Changes CSS? |
|---|---|---|---|---|
| B1 | §2 tree lists `design/og/` (OG image generator, local only, not deployed), `tools/raster.py` and `.github/scripts/pr-checks.sh` | wave-3a m6; wave-1a (tools/, scripts/) | §2 | No |
| B2 | Accepted exception: the relay's lit look (glow and gradient connector) lives in `motion.css`. Under reduced motion the final state is P4-17's accent border without glow (PM, 2026-12-22) | wave-3a m4 | §5.1, §6.4 | No |
| B3 | Naming rule for component-local custom properties: `--<block>-<purpose>` (for example `--relay-i`). Renaming `--i`, `--p`, `--n` is optional | wave-3a m3; wave-2c m2 | §5.2 | Later, P4-32, only if bytes allow (about +93 B) |
| B4 | Name-size token `--fs-name`, and removal of the dead `--monogram-halo-spread` token, as one tokens edit | wave-2a m1, m2 | §4.3, §4.8 | Later, P4-31/P4-32, only if bytes allow (net about −3 B) |
| B5 | §4.8 halo described as built (box-shadow); §4.8/§4.9/§4.3 list the token names used in `tokens.css` | wave-2a m2; wave-1b F-02.1 | §4.3, §4.8 | No |
| B6 | §4.9 motif described as built (conic grid plus radial overlay) | wave-2a m3 | §4.9 | No |
| B7 | §3.3: AI row says "Skills I've gained"; evidence-comment placement and repo-process facts clarified | wave-2a m7, n3; wave-1d n-08.2 and P4-08 verdict | §3.3 | No |
| B8 | §7: hero columns are 2fr/1fr from 48em and 7fr/5fr from 64em, as built and accepted | task log 2026-12-21 (wave 2a spec follow-ups) | §7 | No |
| B9 | Shared row layout: the Contact reuse of `.chip-list` is accepted for v1. The optional `.cluster` cleanup is **dropped (PM 2026-12-22)**, because it changes visible gaps | wave-2b m2 | §5.2 | No (cleanup dropped) |
| B10 | §9.1 check (4) names its exemptions (XML namespace URIs, `OFL.txt`) | wave-1a | §9.1 | No |
| B11 | §8.2 dated note: P4-26 used 446 B of 300 B (accepted by Nvard 2026-12-22); total 28,660 B; P4-30/P4-31 fixes may exceed the 28,672 B target but never the 30,720 B cap | Nvard, 2026-12-22 | §8.2, rule 3; ADR 0008 amendment 2026-12-22 | No |
| B12 | New risk AR-11 and trade-offs AT-5, AT-6 | this amendment | §12 | No |

Nothing in B1–B12 changes an acceptance criterion that is already DONE. Reviewers and P4-30 should treat the accepted items (B2, B5, B6, B8, B9 "v1 as is", and the existing `--i`/`--p`/`--n` names) as closed and not raise them again.

---

## 1. Context and constraints

| Constraint | Consequence |
|---|---|
| Static site on GitHub Pages | No server, no headers config, no server-side rendering. Security headers go in `<meta>` only. |
| No framework, no npm, no build step (CLAUDE.md §4, ADR 0001) | Hand-written HTML, CSS and JS. The repo contents are what gets deployed. |
| Single page with anchor navigation (brief A1, ADR 0007) | One `index.html`. Each section is a `<section id>`. |
| Content readable with JS off | All content and the "How this site was built" stats are in the HTML. JS only adds enhancements. |
| WCAG 2.2 AA, `prefers-reduced-motion` | Tokens are contrast-checked (§4.2). All motion lives in one file inside a `no-preference` media query. |
| 320 px to 1440 px+ | Mobile-first CSS with four `min-width` breakpoints (§7). |
| No third-party tracking (brief §4) | No analytics, no CDN, no external fonts. Every request goes to the same origin (ADR 0004, 0007). |
| Content integrity (CLAUDE.md §5) | Every career claim in the HTML carries an evidence comment (§3.3). The phone number never appears anywhere. |
| Account rename to `nvardbaghdasaryan` before Release (D2) | Internal asset paths are relative. The few absolute URLs that must exist (canonical, OG, JSON-LD, sitemap) use the final address from the start (§9.3). |

---

## 2. Repository and file structure

Only `site/` is deployed. Docs, agent files and `private/` are never in the Pages artifact (ADR 0003).

```
/                                   repo root (public repository)
├── CLAUDE.md
├── README.md                       Project Summary Agent; includes "run locally" (§6.5)
├── CHANGELOG.md
├── .gitignore                      already ignores private/
├── .github/
│   ├── workflows/
│   │   ├── pages.yml               deploy site/ to GitHub Pages on push to main
│   │   └── checks.yml              PR guard: no private/, no phone pattern, no inline styles/scripts
│   └── scripts/
│       └── pr-checks.sh            the checks.yml logic as a shell script, also runnable locally (§9.1)
├── design/                         source files, NOT deployed
│   ├── og-image.svg                source of the Open Graph image, all text as paths (§10.2)
│   └── og/                         OG image generator (P4-29), run locally by hand, not deployed
│       ├── README.md               steps, inputs/outputs, content rule
│       ├── outline.c               CoreText glyph outlines → SVG path data (compiled to a temp folder)
│       ├── gen.py                  writes design/og-image.svg
│       ├── png.py                  minimal PNG reader
│       └── quant.py                256-colour quantizer → site/assets/img/og-image.png
├── tools/                          local helper scripts, NOT deployed
│   └── raster.py                   rasterizes the favicon.svg geometry to the PNG/ICO icons (stdlib Python)
├── docs/                           SDLC artifacts (public in the repo, not deployed)
│   ├── architecture.md
│   └── adr/0001 … 0008
├── private/                        gitignored, never committed
└── site/                           the ONLY deployed folder
    ├── index.html
    ├── robots.txt
    ├── sitemap.xml
    ├── favicon.ico                 32×32, from the monogram
    └── assets/
        ├── css/
        │   ├── tokens.css
        │   ├── base.css
        │   ├── layout.css
        │   ├── components.css
        │   ├── sections.css
        │   └── motion.css
        ├── js/
        │   ├── main.js
        │   └── modules/
        │       ├── nav.js
        │       ├── active-section.js
        │       ├── reveal.js
        │       ├── relay.js
        │       └── copy-email.js
        ├── fonts/
        │   ├── space-grotesk-latin-wght-normal.woff2
        │   ├── inter-latin-wght-normal.woff2
        │   └── OFL.txt
        └── img/
            ├── favicon.svg
            ├── apple-touch-icon.png    180×180
            └── og-image.png            1200×630, < 150 KB
```

File naming: lowercase kebab-case, no spaces. There are no images of people in v1.

Local tools (added 2026-12-22, B1): `design/og/` and `tools/` hold scripts that a person runs by hand to produce committed assets. They are not a build step in the sense of ADR 0001: nothing runs on deploy, and the deployed files are the reviewed, committed outputs. They use only what ships with macOS or the Xcode Command Line Tools plus a local Chrome (no npm, no downloads). They must never read `private/`, and their outputs follow the OG content rule in `design/og/README.md` (no email, no phone, no new claims).

Out of scope for v1 (do not create): `404.html` (GitHub's default page is acceptable, see §12), `site.webmanifest`, service worker, a CV PDF (a Could item; the path `site/assets/docs/` is reserved for it).

---

## 3. Information architecture

### 3.1 Section order

| # | Label | Section | Anchor `id` | In nav | Primary personas | Evidence |
|---|---|---|---|---|---|---|
| 00 | `00` | Hero | `top` | brand link | all | E0, E1, E5, E33 |
| 01 | `01` | About | `about` | About | P1, P2 | E0, E29, E30, E31, E33 |
| 02 | `02` | Expertise | `expertise` | (no, too many links) | P1 | E27, E30 |
| 03 | `03` | Experience | `experience` | Experience | P1, P2 | E1–E26, E28 |
| 04 | `04` | Projects | `projects` | Projects | P3, P4 | E32, this repo |
| 05 | `05` | AI & Automation | `ai` | AI | P3 | E5, E29, E30 |
| 06 | `06` | Work with me | `services` | Work with me | P4 | E31 (offers) |
| 07 | `07` | How this site was built | `how-built` | How it's built | P3, P2 | CLAUDE.md, `docs/task-log.md` |
| 08 | `08` | Contact | `contact` | Contact (button style) | all | approved contacts (brief §8) |
| | | Footer | (none) | | all | |

Nav order: About · Experience · Projects · AI · Work with me · How it's built · **Contact**. Seven links, with Contact styled as the primary button.

### 3.2 Why this order

1. **Hero first, with the CTA.** All four personas need the name, the headline (A1), and "Email me" in the first screen. G1 is the primary goal, so the CTA is above the fold.
2. **About, then Expertise.** Recruiters (P1) decide in seconds. About gives the summary and location. Expertise is the keyword grid recruiters scan.
3. **Experience before Projects.** P2 judges scope first: Microsoft/Bing, 50+ teams, IDT. Credibility from employers makes the AI claims after it believable (mitigates R1/R4).
4. **Projects, then AI & Automation.** Two concrete builds (E32 and this site) are stronger AI proof than a list of tools. The course and tools come after as supporting depth for P3.
5. **Work with me after the proof.** P4 sees the offers only after the evidence. Services are framed as "I help", never as past titles (R5).
6. **How this site was built, just before Contact.** It is the strongest "wow" for P3 and a closing argument that leads straight into the CTA.
7. **Contact last, but reachable from anywhere.** The header always has a "Contact" button, and Hero, Services and the Footer all link to email.

### 3.3 Section blueprint

Every section uses the same shell. Illustrative markup:

```html
<section class="section" id="about" aria-labelledby="about-title">
  <div class="container">
    <header class="section__header">
      <p class="section__label"><span class="section__num">01</span> About</p>
      <h2 class="section__title" id="about-title">…</h2>
    </header>
    …
    <!-- evidence: E0, E33 -->
  </div>
</section>
```

Evidence comments: every block that contains a career claim has an HTML comment `<!-- evidence: E.. -->` right after it, so reviewers can audit G6. Comments contain only IDs, never private text.

Evidence comments, clarified 2026-12-22 (B7):
- **Placement.** "Right after it" means directly after the closing tag of the smallest element that holds the claim (an `li`, a `p`, a card's last element), at the same indent. One comment may cover a group of sibling items when they share the same IDs. Inside `<head>`, the comment sits directly after the tags it covers (description, OG, JSON-LD). A comment before the block is not a defect, but new work uses "after".
- **Repo-process facts are not career claims.** Statements about this repository and how it was built (the footer build note, Projects card 2, `#how-built`, the build stats) trace to `CLAUDE.md`, `docs/task-log.md` and the git history, not to an E-ID. They need no evidence comment. If one is added, it may cite only an E-ID that is actually relevant (for example E30 for the use of Claude Code). Reviewers check these facts against the repo itself (ADR 0005), never against `private/`.
- **Format.** IDs separated by a comma and a space (`E27, E5`). Existing comments without the space are not changed only for this.

| Section | Contents and components | Heading |
|---|---|---|
| Hero `#top` | Eyebrow line (mono): "Yerevan, Armenia". `h1` with two spans: name (`hero__name`) and headline A1 (`hero__role`, "Applied AI Solution Builder" in the accent color). Sub-line paragraph. CTAs: primary `button--primary` "Email me" (mailto, ADR 0006) and ghost `button--ghost` "See how this site was built" → `#how-built`. Monogram (§4.8) on the right at ≥ 48em, above the text on mobile. Static background grid motif. | h1 |
| About `#about` | 2–3 short paragraphs (≤ 120 words total). A fact list `dl.facts`: Based in / Experience / Focus / Open to (E31 wording "Open to …"). | h2 |
| Expertise `#expertise` | 3 `card`s in a grid: Program delivery · Data & reporting · AI & automation tools. Each card has a `ul.chip-list` of skills (E27, E30). No proficiency bars or percentages. | h2, h3 per card |
| Experience `#experience` | `ol.timeline` with 6 `li.timeline__item`s, newest first. Each item: role (h3), employer, `<time>` range, "Contract Based" tag on Microsoft. Microsoft and IDT get ≤ 4 bullets each. Digitain ×3 and Ucom get ≤ 2 bullets each. Education as a small `dl` at the end (E28). | h2, h3 per role |
| Projects `#projects` | 2 `project-card`s: (1) Agentic Career Intelligence Platform: components and design principles, plus a link to its public GitHub repository (brief D10, 2026-12-21; built by P4-40). Still no metrics and no plugin names, and nothing beyond what E32 supports. SUPERSEDED 2026-12-21 (D10): "a 'Private repository, walkthrough on request' note, no link (brief R5)". (2) This portfolio: "10-agent AI SDLC", links to `#how-built` and to the public repo. | h2, h3 per card |
| AI & Automation `#ai` | Two-column at ≥ 64em: left, "What I use" (Make.com, Claude Code, Copilot-based agents with E5 wording; plus the E34 tools added by P4-41). Right, "Skills I've gained" (E29 skills as chips; no course name, provider or date, brief D5). Amended 2026-12-22 (B7); was "What I studied". | h2, h3 |
| Work with me `#services` | 2 `service-card`s: AI SDLC implementation for companies · Websites and applications for businesses. Each has "What you get" (3 bullets) and a link "Email me about a project" (mailto with the project subject, ADR 0006). | h2, h3 |
| How this site was built `#how-built` | (a) Intro of 2 sentences: 10 AI agents, Nvard approves every gate. (b) `ol.relay`: 8 phases with agent(s) and gate (§6.4, the signature effect). (c) `dl.stats`: 6 numbers plus "As of <time>" (ADR 0005). (d) Links to the repo and to `docs/task-log.md` on GitHub. | h2, h3 |
| Contact `#contact` | Large heading, one sentence, the email address as visible text inside a mailto link, a "Copy email" button (JS only, `hidden` by default), LinkedIn and GitHub links with inline SVG icons and visible text. No phone (D1). | h2 |
| Footer | © 2026 Nvard Baghdasaryan · LinkedIn · GitHub · "Built by a 10-agent AI SDLC, directed by Nvard" → `#how-built`. | none |

The 10 agents (use these names on the site, matching the renamed agent files): Product Owner, Solution Architect, Business Analyst, Program Manager, Coding Agent, Code Reviewer, Security Reviewer, QA & Accessibility, CI/CD Integration Agent, Project Summary Agent.

### 3.4 Document outline and landmarks

`a.skip-link` ("Skip to content" → `#main`) · `header.site-header` (banner) containing `nav.site-nav[aria-label="Primary"]` · `main#main` · `footer.site-footer`. Exactly one `h1`. No heading levels are skipped. Sections use `aria-labelledby`.

**Scroll offset (amended 2026-12-21, R24).** There is exactly one offset mechanism:

```css
html { scroll-padding-top: calc(var(--header-h) + var(--space-4)); } /* 64 + 16 = 80px */
```

- No `scroll-margin-*` is set on any element. The earlier `[id] { scroll-margin-top: … }` rule is removed, because it added to the html padding (64 + 80 = 144 px).
- Why `scroll-padding` and not `scroll-margin`: scroll-padding belongs to the scroll container. It applies to every scroll-into-view: fragment links, the skip link, and the browser scrolling a newly focused element into view (2.4.11). `scroll-margin` would only cover elements that carry it.
- Result: the top edge of every anchor target lands 80 px from the top of the viewport. That is the 64 px pinned band plus a 16 px gap, at every width.
- Below 64em the header has two rows (brand row, then nav row), but only the 64 px nav row stays pinned once the page scrolls. The brand row sticks above the viewport (P4-07 D1, accepted; kept with JS too, §6.2.1). So the pinned band is `--header-h` at every width, and one value is enough. The only time the full two-row header shows is when the brand link has focus (M-07.1 pin). Then the focused element is the brand itself, so nothing is obscured.
- `scroll-behavior: smooth` stays in `motion.css` (§4.7). It does not change where a target lands.
- P4-30's `html:has(.site-header :focus) { scroll-padding-top: 0 }` (added 2026-12-22) is part of this same mechanism, not a second offset. It sets the same property on the same element, and it can only lower the value to 0, only while focus is inside the header (which never needs the header offset), so the offset can never add up.

---

## 4. Design system

Full rationale is in ADR 0002. All values are CSS custom properties in `tokens.css`. Components never use raw hex values, raw pixel sizes, or raw durations.

### 4.1 Color tokens

Two palettes share the same neutrals. Only the accents differ. **Option A is recommended.** Nvard picks one at the gate (§13). Neither palette uses green, so there is no overlap with Spotify (#191414 / #1DB954), and no brand palette is imitated.

**Neutrals (both options)**

| Token | Hex | Use |
|---|---|---|
| `--color-bg` | `#0B0D12` | Page background (near-black, cool blue cast) |
| `--color-surface` | `#12151C` | Alternating section background, header when scrolled |
| `--color-surface-2` | `#1A1E27` | Cards, monogram tile, mobile menu panel |
| `--color-border` | `#262B36` | Decorative card borders and dividers (not a UI boundary) |
| `--color-border-strong` | `#3A4150` | Timeline rail, relay connectors (decorative) |
| `--color-border-accent` | `#494377` | Chip border (added 2026-12-21, R23). Solid equivalent of `--color-accent` at 35% over `--color-accent-tint`, so the value is exact and needs no alpha math. Decorative, see §4.2 |
| `--color-text` | `#F2F4F8` | Headings and body |
| `--color-text-muted` | `#A9B1C1` | Secondary text, meta, ghost-button border |
| `--color-text-subtle` | `#828A9C` | Dates and captions only (never on `--color-accent-tint`) |

**Option A "Ultraviolet Signal" (recommended)**

| Token | Hex | Use |
|---|---|---|
| `--color-accent` | `#9D8CFF` | Primary: CTAs, links, section numbers, highlights |
| `--color-accent-strong` | `#B7AAFF` | Hover/active for accent elements |
| `--color-accent-tint` | `#1C1C2E` | Chip and tag background (solid, so contrast is predictable) |
| `--color-signal` | `#4FD8EB` | Secondary: focus ring, relay signal, stats numbers, monogram node |
| `--color-on-accent` | `#0B0D12` | Text on accent-filled buttons |

**Option B "Ember Signal" (alternative)**

| Token | Hex | Use |
|---|---|---|
| `--color-accent` | `#FFB547` | Primary (warm amber) |
| `--color-accent-strong` | `#FFC873` | Hover/active |
| `--color-accent-tint` | `#282118` | Chip background |
| `--color-signal` | `#4FD8EB` | Secondary (same cyan) |
| `--color-on-accent` | `#0B0D12` | Text on accent buttons |

Decorative gradient (both options): `--gradient-signal: linear-gradient(90deg, var(--color-accent), var(--color-signal))`. Use it only on non-text elements: the progress bar, the monogram border, and relay connectors. Never use gradient text, because its contrast cannot be guaranteed.

### 4.2 Contrast ratios (WCAG 2.x relative luminance, computed)

Method: sRGB linearization, L = 0.2126R + 0.7152G + 0.0722B, ratio = (L1 + 0.05) / (L2 + 0.05). Luminances: bg 0.0040, surface 0.0075, surface-2 0.0129, text 0.9036, muted 0.4373, subtle 0.2532, accent A 0.3314, accent-strong A 0.4604, accent B 0.5476, accent-strong B 0.6381, signal 0.5677, tint A 0.0127, tint B 0.0160.

Thresholds: AA normal text 4.5:1, AA large text 3:1, non-text UI 3:1 (1.4.11).

| Foreground | on bg `#0B0D12` | on surface `#12151C` | on surface-2 `#1A1E27` | on accent-tint | Verdict |
|---|---|---|---|---|---|
| text `#F2F4F8` | **17.65** | 16.59 | 15.15 | A 15.20 / B 14.44 | AAA everywhere |
| text-muted `#A9B1C1` | **9.02** | 8.48 | 7.74 | A 7.77 / B 7.38 | AAA everywhere |
| text-subtle `#828A9C` | **5.61** | 5.27 | 4.82 | A 4.83 / B 4.59 | AA. Rule: do not use on tint (margin too thin) |
| A accent `#9D8CFF` | **7.06** | 6.64 | 6.06 | 6.08 | AA (AAA on bg) |
| A accent-strong `#B7AAFF` | **9.45** | 8.88 | 8.11 | — | AAA |
| B accent `#FFB547` | **11.06** | 10.40 | 9.49 | 9.05 | AAA |
| B accent-strong `#FFC873` | **12.74** | 11.97 | 10.93 | — | AAA |
| signal `#4FD8EB` | **11.43** | 10.75 | 9.81 | — | AAA |

| Pair (text on filled background) | Ratio | Verdict |
|---|---|---|
| on-accent `#0B0D12` on A accent (primary button) | 7.06 | AAA |
| on-accent on A accent-strong (button hover) | 9.45 | AAA |
| on-accent on B accent | 11.06 | AAA |
| on-accent on B accent-strong | 12.74 | AAA |
| `::selection`: on-accent on accent | A 7.06 / B 11.06 | AAA |

| Non-text UI element | Ratio vs adjacent background | Verdict |
|---|---|---|
| Focus ring (signal, 2 px) on bg / surface-2 | 11.43 / 9.81 | Pass (≥ 3) |
| Ghost button border (text-muted) on bg | 9.02 | Pass |
| Menu toggle icon (text) on bg | 17.65 | Pass |
| Card borders `--color-border` | n/a, decorative | Cards are also identifiable by background and heading |
| Chip border `--color-border-accent` `#494377` (L 0.0676) on surface-2 (card) / on accent-tint (chip fill) / on bg / on surface | 1.87 / 1.88 / 2.18 / 2.05 | Decorative (see below) |
| Chip fill accent-tint on surface-2 (for the record) | 1.00 | The R23 defect: without the border, a chip is not visible as a shape inside a card |

**Chips inside cards (amended 2026-12-21, R23).** The chip keeps the `--color-accent-tint` fill and adds `border: var(--border-width) solid var(--color-border-accent)`, with `--radius-sm` as before. Chip text stays `--color-text` on tint (15.20:1). Why the border is decorative and does not need 3:1: chips are static, non-interactive labels. Their information is the text, which passes AAA. SC 1.4.11 applies to UI components and to graphics needed to understand content, and the chip outline is neither. A 3:1 outline was rejected on purpose. It would need a color about as light as `--color-text-subtle` (4.82:1 on surface-2), and that makes the chips look like buttons, so users would expect them to be clickable. 1.87:1 is enough for the pill shape to read clearly against the card. Chips have no hover, focus or cursor styles. This also covers chips used outside cards.

QA re-verifies these values with a contrast tool during Sprint 1. If a value differs by more than 0.1, QA raises an issue to the Architect.

### 4.3 Typography

| Token | Value | Notes |
|---|---|---|
| `--font-display` | `"Space Grotesk", "Segoe UI", system-ui, sans-serif` | Headings, name, section numbers in large sizes, monogram |
| `--font-body` | `"Inter", "Segoe UI", system-ui, -apple-system, Roboto, Arial, sans-serif` | Body, UI |
| `--font-mono` | `ui-monospace, "SFMono-Regular", Menlo, Consolas, "Liberation Mono", monospace` | Section labels, eyebrow, stats captions. System only, no download |

Both webfonts are OFL, self-hosted, Latin subset, variable weight (ADR 0004).

Type scale (fluid; min at 320 px, max at 1440 px):

| Token | Value | Use |
|---|---|---|
| `--fs-xs` | `0.8125rem` (13 px) | Mono labels, uppercase only |
| `--fs-sm` | `0.875rem` (14 px) | Meta, dates, chips |
| `--fs-base` | `clamp(1rem, 0.96rem + 0.2vw, 1.0625rem)` | Body |
| `--fs-lg` | `clamp(1.125rem, 1.05rem + 0.4vw, 1.25rem)` | Lead paragraphs, hero sub-line |
| `--fs-xl` | `clamp(1.25rem, 1.1rem + 0.8vw, 1.75rem)` | h3, `hero__role` |
| `--fs-2xl` | `clamp(1.875rem, 1.5rem + 1.6vw, 2.75rem)` | h2 |
| `--fs-3xl` | `clamp(2.25rem, 1.6rem + 3.4vw, 4.5rem)` | Base `h1` size (`base.css`). Not used for the hero name, see `--fs-name` (amended 2026-12-22: the earlier note "36 px at 320 px fits 'Baghdasaryan'" was wrong for the full name on one line) |
| `--fs-name` | `calc(var(--fs-3xl) * 0.78)` (≈ 28 px at 320 px, ≈ 56 px at 1440 px) | `.hero__name` (added 2026-12-22, B4). The full name is about 9.7 em wide, so 0.78 × `--fs-3xl` keeps it on one line from 320 px and inside the 2fr / 7fr hero column (P4-09 AC6, wave-2a m1). **Planned token, later, P4-31/P4-32, only if bytes allow.** Until then the same value stays inline in `sections.css` (accepted deviation) |
| `--fs-stat` | `clamp(2rem, 1.6rem + 2vw, 3rem)` | Stats numbers |

| Token | Value |
|---|---|
| `--lh-tight` | 1.1 (h1, h2) |
| `--lh-snug` | 1.3 (h3, cards) |
| `--lh-body` | 1.6 |
| `--fw-regular` / `--fw-medium` / `--fw-semibold` / `--fw-bold` | 400 / 500 / 600 / 700 |
| `--tracking-tight` | -0.02em (display) |
| `--tracking-label` | 0.08em (uppercase mono labels) |
| `--measure` | 65ch (max width of prose) |
| `--link-underline-offset` | 0.2em (documented 2026-12-22, B5; already in `tokens.css` since P4-02) |

Why `--fs-name` is a `calc()` of `--fs-3xl` and not its own `clamp()`: it stays tied to the type scale, so a later change to `--fs-3xl` moves the name with it. The equivalent clamp would be `clamp(1.755rem, 1.248rem + 2.652vw, 3.51rem)`, which hides that relation and saves nothing.

How to build B4 when bytes allow (one edit by the tokens owner, P4-31 or P4-32): add `--fs-name` to the 4.3 group in `tokens.css`, change `.hero__name` to `font-size: var(--fs-name)`, keep its one-line "why" comment, and in the same edit delete the dead `--monogram-halo-spread` (§4.8). Net change is about −3 B (+40 B token, −32 B dead token, −11 B in the rule). No visual change at any width; QA re-checks the name on one line at 320, 768, 1024 and 1440.

Rules: body text is never below `--fs-base`. Links inside prose are underlined (`text-underline-offset: 0.2em`), so color is not the only signal (1.4.1). Use `font-variant-numeric: tabular-nums` on stats and dates.

### 4.4 Spacing and layout

4 px base, rem-based.

| Token | Value | | Token | Value |
|---|---|---|---|---|
| `--space-1` | 0.25rem | | `--space-6` | 2rem |
| `--space-2` | 0.5rem | | `--space-7` | 3rem |
| `--space-3` | 0.75rem | | `--space-8` | 4rem |
| `--space-4` | 1rem | | `--space-9` | 6rem |
| `--space-5` | 1.5rem | | `--space-10` | 8rem |

| Layout token | Value |
|---|---|
| `--container-max` | 72rem (1152 px) |
| `--gutter` | `clamp(1rem, 4vw, 2rem)` |
| `--section-pad` | `clamp(4rem, 3rem + 5vw, 8rem)` (block padding) |
| `--header-h` | 4rem (fixed height prevents CLS) |
| `--grid-gap` | `clamp(1rem, 0.75rem + 1vw, 1.5rem)` |

### 4.5 Radius

| Token | Value | Use |
|---|---|---|
| `--radius-sm` | 6px | Chips, focus ring corners |
| `--radius-md` | 10px | Buttons, small cards |
| `--radius-lg` | 16px | Cards, monogram |
| `--radius-pill` | 999px | Tags ("Contract Based"), the Contact nav button |

### 4.6 Shadows and glow

On a dark UI, shadows are subtle. Depth comes mostly from surface steps.

| Token | Value | Use |
|---|---|---|
| `--shadow-1` | `inset 0 1px 0 rgb(255 255 255 / 0.04), 0 8px 24px rgb(0 0 0 / 0.40)` | Cards |
| `--shadow-2` | `inset 0 1px 0 rgb(255 255 255 / 0.06), 0 16px 40px rgb(0 0 0 / 0.50)` | Card hover, mobile menu panel |
| `--shadow-glow` | `0 0 0 1px rgb(var(--accent-rgb) / 0.45), 0 8px 32px rgb(var(--accent-rgb) / 0.25)` | Primary button hover, lit relay node |
| `--accent-rgb` | A `157 140 255` · B `255 181 71` | Channel triplet for alpha use |
| `--signal-rgb` | `79 216 235` | |

### 4.7 Motion

| Token | Value | Use |
|---|---|---|
| `--dur-fast` | 150ms | Color and hover transitions |
| `--dur-base` | 250ms | Menu open/close |
| `--dur-slow` | 600ms | Reveal |
| `--dur-relay-step` | 220ms | Per relay node (8 steps ≈ 1.8 s total) |
| `--ease-out` | `cubic-bezier(0.2, 0.8, 0.2, 1)` | Entrances |
| `--ease-in-out` | `cubic-bezier(0.65, 0, 0.35, 1)` | Relay, menu |
| `--reveal-distance` | 16px | translateY for reveal |

Motion rules:
1. Every `transition`, `animation` and `scroll-behavior: smooth` lives in `motion.css`, inside `@media (prefers-reduced-motion: no-preference)`. Under `reduce`, nothing moves, and all content and relay nodes appear in their final state. (For the relay, that final state has no glow and no gradient connector: accepted exception, §6.4, 2026-12-22.)
2. Animate only `opacity` and `transform` (and `background-color`/`color`/`box-shadow` for hover and lit states). Never animate layout properties.
3. No autoplaying loops. The relay plays once. Nothing blinks or flashes more than 3 times per second.

### 4.8 Monogram "NB" (headshot placeholder)

| Property | Spec |
|---|---|
| Element | `<div class="monogram" aria-hidden="true">NB</div>` (decorative, the name is already in the `h1`) |
| Size | 7rem (112 px) below 48em; 10rem (160 px) at ≥ 48em. Fixed `width`/`height`, so no CLS |
| Shape | Square, `--radius-lg` |
| Fill | `--color-surface-2` with a 2 px gradient border (`--gradient-signal`), done with the `padding-box`/`border-box` double-background technique (no `border-image`, which ignores radius) |
| Letters | "NB", `--font-display`, `--fw-bold`, 2.75rem / 4rem, letter-spacing -0.04em, `--color-text`, centered |
| Node dot | 10 px circle, `--color-signal`, at top-right inset 12 px, with `box-shadow: 0 0 12px rgb(var(--signal-rgb) / 0.6)`. It echoes the agent "nodes" in the relay |
| Halo | Amended 2026-12-22 (B5), as built and accepted in wave 2a: a `box-shadow` on the tile, `0 0 var(--monogram-size) var(--monogram-halo)` (`--monogram-halo` = `rgb(var(--accent-rgb) / 0.18)`). Decorative, ink overflow only, so no layout or CLS effect. Why not a radial layer behind the tile: that needs a `::before` with `z-index: -1`, and §4.10 forbids raw z-index values. The blur stays 7rem at every width, so at ≥ 48em (10rem tile) the halo is about 1.7× the tile instead of 2×. **Accepted as is**: switching the blur to `--monogram-size-md` would cost bytes for a difference nobody sees. `--monogram-halo-spread` (200%) is now unused and is removed with B4 (§4.3), later, P4-31/P4-32, only if bytes allow. Was: "a radial gradient behind the tile, fading to transparent over 200% of tile size" |
| Favicon | `img/favicon.svg`: a 32×32 viewBox, `--color-bg` rounded square (rx 7), "NB" drawn as **paths** (not `<text>`, because favicons cannot load webfonts). Geometric strokes on a 32-unit grid, stroke width 3.5, letters in the accent color, plus the signal dot at the top-right. `favicon.ico` (32×32) and `apple-touch-icon.png` (180×180, no transparency, bg color fill) are exported from the same SVG once, by hand |

Token names (documented 2026-12-22, B5; in `tokens.css` group 4.8 since P4-02): `--monogram-size` 7rem, `--monogram-size-md` 10rem, `--monogram-border` 2px, `--monogram-fs` 2.75rem, `--monogram-fs-md` 4rem, `--monogram-tracking` -0.04em, `--node-size` 10px, `--node-inset` 12px, `--node-glow` `0 0 12px rgb(var(--signal-rgb) / 0.6)`, `--monogram-halo` `rgb(var(--accent-rgb) / 0.18)`. `--monogram-halo-spread` is dead (see Halo).

### 4.9 Background motif

Hero only: a 48 px grid of 1 px lines in `rgb(255 255 255 / 0.04)` that fades out toward the edges. It is pure CSS, with no image request. It is static in every motion mode.

Technique (amended 2026-12-22, B6, as built and accepted in wave 2a): two background layers on `.hero`. The bottom layer is one `conic-gradient` tile of `--motif-cell` that draws a `--motif-line-width` line on two edges, so it repeats into the grid. The top layer is `radial-gradient(closest-side, transparent, var(--color-bg))`, which covers the grid toward the edges. The result is the same as the original "two `linear-gradient`s masked by a radial gradient", with one gradient fewer and no `mask-image`. Either technique is acceptable. Tokens: `--motif-cell` 48px, `--motif-line-width` 1px, `--motif-line` `rgb(255 255 255 / 0.04)`.

### 4.10 Sizing, border, focus and layer tokens (added 2026-12-21)

These replace numbers that Sprint 1 typed in directly. Names follow the existing `tokens.css` pattern: a `--<thing>` or `--<thing>-<property>` name, kebab-case, grouped under a `/* -- 4.10 … -- */` comment.

| Token | Value | Replaces / used by |
|---|---|---|
| `--target-min` | `2.75rem` (44 px) | Minimum interactive target (§11, 2.5.8). Replaces every `calc(var(--space-7) - var(--space-1))` and raw `44px` (`.button`, `.site-nav__link`, `.site-header__brand`, `.nav-toggle`, `.site-footer__link`, `.skip-link`). Later tasks use it for all targets |
| `--border-width` | `1px` | Every UI and decorative border and divider: `.button`, `.card`, `.chip`, `.nav-toggle`, the nav panel, `.site-footer`, and the header divider `box-shadow: 0 var(--border-width) 0 …` |
| `--focus-ring-width` | `2px` | Already in `tokens.css` (P4-02). Now documented here. `:focus-visible` outline width |
| `--focus-ring-offset` | `3px` | `:focus-visible { outline-offset }`. Scroll containers that must not clip the ring pad by at least `--focus-ring-width` + `--focus-ring-offset` (5 px; the nav row's `--space-2` = 8 px already does) |
| `--z-header` | `100` | `.site-header`. The mobile nav panel and the scroll progress bar sit **inside** the header. The sticky header with a z-index creates their stacking context, so they need no layer token of their own. Inside the header, DOM order is enough (no z-index) |
| `--z-skip-link` | `1000` | `.skip-link` (must paint above the header) |

Not tokenized on purpose: the 1 px sizes inside the visually-hidden technique (`.u-visually-hidden`, `.skip-link:not(:focus)`). They belong to the technique and are not a design value. `--monogram-border` (2px) and `--motif-line-width` (1px) stay as they are.

Rules: no raw `z-index` numbers outside `tokens.css`. If a new layer is ever needed (for example a fixed element outside the header), it gets a `--z-*` token between 100 and 1000 by architecture amendment.

---

## 5. CSS architecture

### 5.1 Files and load order

Six `<link rel="stylesheet">` tags in `<head>`, in this order. Do not use `@import`, because it serializes downloads.

| # | File | Contains | Must not contain |
|---|---|---|---|
| 1 | `tokens.css` | `:root` custom properties only (§4), with the palette chosen at the gate | Selectors other than `:root` |
| 2 | `base.css` | `@font-face`, a modern minimal reset, element defaults (body, headings, links, lists, `:focus-visible`, `::selection`), `.skip-link`, `.u-visually-hidden`, `.u-nowrap` | Component classes |
| 3 | `layout.css` | `.container`, `.section`, `.section__*`, `.grid` primitives, `.site-header`, `.site-nav` (layout only), `.site-footer` | Raw colors (tokens only) |
| 4 | `components.css` | `.button`, `.card`, `.chip`, `.monogram`, `.timeline`, `.project-card`, `.service-card`, `.facts`, `.stats`, `.relay`, `.nav-toggle`, `.copy-email`, `.scroll-progress` | Transitions/animations |
| 5 | `sections.css` | Per-section composition: `.hero`, `.about`, `.expertise`, … (grid placement, spacing variations) | New components |
| 6 | `motion.css` | Every `transition`/`animation`/`@keyframes`, reveal states, relay sequence, scroll progress, all inside `@media (prefers-reduced-motion: no-preference)` | Static styling. One accepted exception: the relay's lit look (glow and gradient connector), §6.4 (2026-12-22, B2) |

CSS budget (amended 2026-12-21, R28): ≤ 28 KB (28,672 B) total uncompressed is the target. 34 KB (34,816 B) is the hard cap (raised from 30 KB by Nvard on 2026-12-22, wave 4a). Each remaining task has a byte allowance (§8.2).

Comment rule (from the Sprint 2 cleanup on): file headers are one line. A comment is one line of at most 100 characters and holds only what a reviewer needs on the spot: a contrast ratio, a WCAG SC, a § reference or a non-obvious "why". Rationale that already lives in this document or in a review report is not copied into CSS. Block markers (`/* == block:… == */`) stay, because they define file ownership.

### 5.2 Naming: BEM-lite

| Kind | Pattern | Example |
|---|---|---|
| Block | `.block` | `.timeline` |
| Element | `.block__element` | `.timeline__item`, `.timeline__date` |
| Modifier | `.block--modifier` | `.button--primary`, `.button--ghost` |
| State | `.is-*` (set by JS) or ARIA attribute | `.is-enhanced`, `.is-reveal-pending`, `[aria-current="true"]`, `[aria-expanded="true"]` |
| Utility | `.u-*` (only two exist) | `.u-visually-hidden`, `.u-nowrap` |
| JS hook | `data-js="…"` (never styled) | `data-js="nav-toggle"` |

Rules:
- At most one element level (`.card__title`, never `.card__body__title`).
- No IDs in selectors. No `!important` except inside `.u-visually-hidden`.
- Keep specificity at a single class wherever possible.
- When an ARIA attribute already expresses the state, style the ARIA attribute (`.nav-toggle[aria-expanded="true"]`) instead of adding a parallel class.

**Component-local custom properties (added 2026-12-22, B3; wave-3a m3, wave-2c m2).** A custom property that is set and read inside one CSS block (not a design token) is named `--<block>-<purpose>`, kebab-case, for example `--relay-i` (step index), `--relay-play` (animation play state), `--stats-cols` (column count). Rules:
- Never a bare one-letter or generic name (`--i`, `--p`, `--n`). Those can collide with another block's property through inheritance, and a reviewer cannot tell where they come from.
- Never declared in `tokens.css`. Tokens are global design values (§4) and keep the `--<thing>` / `--<thing>-<property>` pattern from §4.10.
- Set only in CSS (selectors such as `:nth-child()`, attribute states, media queries), never from HTML (§5.3, CSP).
- Always read with a fallback when the property may be unset (`var(--relay-i, 0)`).

Existing names that do not follow the rule: `--i` and `--p` (`motion.css` block `relay`, P4-24) and `--n` (`components.css` block `stats`, P4-18). **The rename is optional and not required now.** It is a P4-32 trim/cleanup item, later, only if bytes allow: it costs about +93 B (`--relay-i` about +48 B, `--relay-play` about +18 B, `--stats-cols` about +27 B), with no visual change. New code follows the rule from today.

**Shared row layout (decided 2026-12-22, B9; wave-2b m2).** P4-19 uses `.chip-list` as a generic wrapping flex row in Contact (the copy-email `div` and `ul.contact-links`), and P4-17 reuses `.project-card__links` in `#how-built` (PM-accepted). Decision:
- **v1: accepted as is.** Both borrowed classes are plain `display: flex; flex-wrap: wrap; gap` rows, so the reuse is visually correct and costs no bytes. No fix is required in P4-30 or P4-31.
- **Dropped (PM 2026-12-22)**, because it changes visible gaps. The borrowed classes stay for v1, with no follow-up task. The text below is kept for the record only. Was: **Later, P4-32, only if bytes allow:** add one layout primitive `.cluster` to `layout.css` block `primitives` (`display: flex; flex-wrap: wrap; gap: var(--space-3)`, the same declarations as today's `.project-card__links`). Use it for the 3 `.project-card__links` rows and the 2 Contact rows, and delete the `.project-card__links` rule. `.chip-list` stays for chip lists only. CSS net is about −10 B, because the rule moves under a shorter name and none is added. Side effect: the Contact rows' gap goes from 8 px to 12 px, so QA checks Contact at 320, 768 and 1440 px. If that gap change is unwanted, skip the cleanup. Name rationale: `.cluster` is a block (§5.2), not a utility, so the "only two `.u-*` utilities" rule still holds.
- Reviewers do not flag the two borrowed uses again. Any **new** cross-block reuse of a component class still needs PM acceptance.

### 5.3 CSP-driven CSS rules

The CSP is `style-src 'self'` (§10.3), so:
- No `style="…"` attributes in HTML, ever.
- JS may set custom properties through the CSSOM (`element.style.setProperty`). CSP allows this.
- Staggered delays use `:nth-child()` in `motion.css`, not inline `--i` values.

---

## 6. JavaScript architecture

### 6.1 Principles

- Native ES modules, loaded with one tag: `<script type="module" src="assets/js/main.js"></script>`. Module scripts are deferred by default. There is no `nomodule` fallback, because the content does not need JS.
- `main.js` is the only orchestrator. It imports the modules, builds a context object, and calls each `init(ctx)` inside its own `try/catch`, so one failure never breaks the others.
- Every module exports exactly one function: `export function init(ctx) {}`. It does nothing if its `data-js` hook is absent or a required API is missing (`IntersectionObserver`, `navigator.clipboard`).
- No globals, no third-party code, no `fetch` (ADR 0005), no `innerHTML` (use `textContent` and attribute APIs).
- JS budget: ≤ 8 KB total uncompressed target, 15 KB hard cap.

Illustrative orchestration (not production code):

```js
// main.js
import * as nav from './modules/nav.js';
// …
const ctx = { reducedMotion: matchMedia('(prefers-reduced-motion: reduce)').matches };
for (const m of [nav, activeSection, reveal, relay, copyEmail]) {
  try { m.init(ctx); } catch (e) { console.warn(e); }
}
```

Note: `console.warn` is for unexpected errors only. Normal operation logs nothing, because Lighthouse Best Practices penalizes console errors.

### 6.2 Modules

| Module | Hook(s) | Behavior | Without JS | Reduced motion |
|---|---|---|---|---|
| `nav.js` | `data-js="nav-toggle"`, `data-js="nav-menu"` | Below 64em: removes `hidden` from the toggle button, adds `.is-enhanced` to `.site-header`, and turns the link list (6 links) into a disclosure panel. The Contact button is outside the list and stays visible (§6.2.1). `aria-expanded`, `aria-controls`. Closes on Escape (focus returns to the toggle), on link click, and on outside click. It is not modal, so there is no focus trap and no scroll lock. | Links render as a horizontally scrollable row under the brand, with an edge-fade scroll cue and Contact pinned at the row end (§6.2.1) | Panel opens instantly |
| `active-section.js` | `.site-nav a[href^="#"]` | `IntersectionObserver` with `rootMargin: "-45% 0px -50% 0px"`. Sets `aria-current="true"` on the link of the section crossing the middle of the viewport, and removes it from the others. | No highlight | Same (no motion involved) |
| `reveal.js` | `[data-reveal]` (section headers, cards, timeline items) | On init, it adds `.is-reveal-pending` **only to elements below the current viewport**. That avoids a flash of disappearing content. When an element intersects (threshold 0.15), it removes the class and unobserves. | Everything visible | Returns immediately and adds nothing |
| `relay.js` | `data-js="relay"` on `ol.relay` | If the relay is below the viewport at init, it sets `data-relay="idle"` (nodes dimmed). When 40% of the relay is visible, it sets `data-relay="run"`, and CSS steps the signal through the 8 phases once. On `animationend` of the last node, it sets `data-relay="done"` (all lit). | All nodes lit (final state) | Returns immediately: final state |
| `copy-email.js` | `data-js="copy-email"` (button, `hidden` in HTML) | Removes `hidden` if `navigator.clipboard` exists. On click, it copies the address (read from the adjacent mailto link's text, so it is never hard-coded twice) and updates a polite live region (`role="status"`) to "Email copied". The message resets after 3 s. | Button stays hidden. The address is visible as text | Same |

The scroll progress bar is **not JS**. It is a CSS scroll-driven animation (`animation-timeline: scroll()`) inside `@supports` in `motion.css`. Browsers without support do not show it. It is decorative (`aria-hidden="true"`), so nothing is lost. This removes a scroll listener and a module.

#### 6.2.1 Mobile header below 64em (amended 2026-12-21, R26 / R29; built by P4-21)

1. **Contact is outside the collapsible list.** `a.button.button--primary.site-nav__cta` moves out of `ul.site-nav__list` and becomes the last child of `nav.site-nav`, right after the list. The list holds 6 links. Visual order, tab order and the §3.1 nav order do not change. P4-22's selector `.site-nav a[href^="#"]` still matches the CTA. This supersedes "a `ul` of 7 links" in P4-07 AC1.
2. **Two rows below 64em, with or without JS.** Row 1 is the brand, which scrolls away. Row 2 is the 64 px nav row, which stays pinned (P4-07 D1). The one-row `.is-enhanced` layout and its `inset-block-start: 0` override are removed. Reason: at 320 px, the brand (about 172 px), the Contact pill (about 89 px), the 44 px toggle, the gaps and the gutters need about 353 px, so one row does not fit. Keeping one pinned band of exactly `--header-h` also keeps the single scroll offset valid (§3.4). At ≥ 64em nothing changes.
3. **Nav row without JS:** a grid `minmax(0, 1fr) auto`, holding the scrollable list and then Contact. Contact never scrolls off-screen.
4. **Nav row with JS:** the toggle at the inline start and Contact at the inline end. The list is the closed panel.
5. **Open panel:** `position: absolute; inset-block-start: 100%` of `.site-header`, `inset-inline: 0`, `max-block-size: calc(100dvh - 2 * var(--header-h))`, `overflow-y: auto`, `overscroll-behavior: contain`. The 2 × `--header-h` covers the worst case, when both header rows are visible at the top of the page. At 568×320 landscape the panel is at most 192 px tall and scrolls. It still has no focus trap and no scroll lock.
6. **Scroll cue for the no-JS row:** a static edge fade at the inline end of `.site-nav__list`: `mask-image: linear-gradient(to left, transparent, black var(--space-6))`. `black` and `transparent` are allowed here, because a mask uses only alpha and they are not design colors. The list also gets `padding-inline-end: var(--space-6)` and `scroll-padding-inline-end: var(--space-6)`. Then the last link, and any link that receives focus, can scroll fully clear of the fade, which addresses the clipped-focus note (R29 O4, 2.4.12). When all links fit, the fade covers only empty padding and is invisible. The cue applies only while the list is a row, below 64em and not `.is-enhanced`. It is static styling, so it goes in `layout.css`, not `motion.css`.
7. Files: header markup (P4-07 region, edited by P4-21 with PM routing), `layout.css` block `header-nav`, `components.css` block `nav-toggle`, `motion.css` block `nav`. Allowance: §8.2.

### 6.3 Progressive-enhancement contract

| Capability | No JS | JS |
|---|---|---|
| Read all content, including stats | Yes | Yes |
| Navigate sections | Anchor links, visible nav row on mobile | Plus toggle menu and active highlight |
| Email | mailto link and visible address | Plus "Copy email" |
| Relay diagram | Static, all lit | Plays once on scroll |

### 6.4 Signature effect: "Agent Relay" (recommended, see gate decision G2)

A pipeline in `#how-built`: an ordered list of the 8 SDLC phases (0 Discovery to 7 Report). Each node shows the phase number, the phase name, the agent(s) and a gate marker ("Gate: Nvard"). Phase 4–5 shows the Coding Agent followed by the three parallel reviewers stacked. When the section scrolls into view, a signal (cyan glow plus a connector filling with `--gradient-signal`) travels node to node, about 220 ms per step. Each node "lights" as it passes (border turns accent, `--shadow-glow`), and its gate marker ticks after it. The effect shows the real process the site was built with, so it doubles as proof rather than decoration.

- Layout: vertical rail below 64em, horizontal row at ≥ 64em.
- Implementation: semantic `<ol>`, CSS for visuals and keyframes, JS only toggles `data-relay`. No canvas, no SVG animation, no library.
- Cost: about 1 KB JS. CSS ≤ 1.6 KB in total: P4-17 static ≤ 700 B, plus P4-24 motion ≤ 900 B (§8.2, amended 2026-12-21; was "about 2 KB"). It animates only `opacity`/`transform`/`box-shadow` on a handful of elements, once.
- Anything beyond this spec (particles, loops, canvas) needs a new ADR (RAID R3).

**Accepted exception: where the lit look lives (2026-12-22, B2; wave-3a m4; accepted by the PM 2026-12-22).** P4-24 put the lit look, `.relay__node { box-shadow: var(--shadow-glow) }` and the `--gradient-signal` connector on `.relay__node::before`, in `motion.css` block `relay`, inside `prefers-reduced-motion: no-preference`. Strictly, that is static styling, which §5.1 keeps out of `motion.css`. It is accepted and stays there. The final "lit" state therefore depends on the motion preference:

| Mode | Final lit state |
|---|---|
| `no-preference` (with or without JS) | Accent border (P4-17), `--shadow-glow`, gradient connector, gate marker in `--color-signal` |
| `reduce` (with or without JS) | P4-17's static look: 1 px `--color-accent` node border, 1 px accent connector (`border: inherit`), gate marker in `--color-signal`. No glow, no gradient |

Why this is acceptable: the information (8 phases, agents, gates) is identical in both modes. The glow and gradient are decorative, and the reduced-motion look is the same complete static diagram P4-17 shipped and that passed review. Moving the two declarations into `components.css` would add bytes (the selectors would be repeated) when the reserve is nearly empty, for no user-facing gain. P4-30 does not flag it again. If the CSS is ever restructured with spare bytes, the two declarations may move to `components.css` block `relay`, so that both modes show the glow; that would be a visual change under `reduce` and needs QA.

### 6.5 Local development caveat (for the README)

ES modules do not load from `file://` (the browser blocks them). Run a local static server from `site/`, for example `python3 -m http.server 8000 --directory site`, then open `http://localhost:8000`. Python ships with macOS, so nothing needs to be installed.

---

## 7. Responsive breakpoints

Mobile-first. Media queries use `em` (they respect user font size). Base styles target 320 px.

| Name | Query | Layout changes |
|---|---|---|
| base | (none) 320 px+ | Single column. Header in two rows, with only the nav row pinned (§6.2.1). Nav row: a scrollable list with an edge fade plus Contact (no JS), or toggle plus Contact (JS). Monogram above the hero text. Stats 2-up. Relay vertical |
| `sm` | `min-width: 30em` (480 px) | Hero CTAs side by side |
| `md` | `min-width: 48em` (768 px) | Hero 2 columns (text 2fr, monogram 1fr; amended 2026-12-22, B8, as built and accepted in wave 2a, so the one-line name fits the text column). Expertise 2-up. Projects 2-up. Services 2-up. Stats 3-up |
| `lg` | `min-width: 64em` (1024 px) | Inline nav (toggle hidden). Hero 2 columns at text 7fr, monogram 5fr. Expertise 3-up. Timeline with a date column (11rem) plus content. AI & Automation 2 columns. Stats 6-up. Relay horizontal |
| `xl` | `min-width: 90em` (1440 px) | Container stays at 72rem, and the gutter grows. Type hits clamp maxima. No new layout |

QA test widths: 320, 375, 768, 1024, 1280, 1440, 1920. Also test 200% browser zoom, text-only zoom (1.4.4), and reflow at 320 CSS px (1.4.10).

---

## 8. Budgets

| Metric | Target | Hard cap / release floor |
|---|---|---|
| Lighthouse Performance (mobile) | ≥ 95 | ≥ 90 (brief G5) |
| Lighthouse Accessibility | 100 | ≥ 95 |
| Lighthouse Best Practices | 100 | ≥ 95 |
| Lighthouse SEO | 100 | ≥ 95 |
| Total page weight (transfer, first load) | ≤ 200 KB | < 500 KB |
| HTML (`index.html`, uncompressed) | ≤ 45 KB | 60 KB |
| CSS total (uncompressed) | ≤ 28 KB (28,672 B), per-task allowances in §8.2 (amended 2026-12-21; was 20 KB) | 34 KB (34,816 B), raised 2026-12-22 by Nvard (was 30 KB) |
| JS total (uncompressed) | ≤ 8 KB | 15 KB |
| Fonts (2 woff2) | ≤ 110 KB | 140 KB |
| Images loaded by the page | ≤ 10 KB (favicon only; all other graphics are inline SVG/CSS) | 30 KB |
| Requests (first load) | ≤ 16, the planned set in §8.1 (amended 2026-12-21; was 12) | 18 (was 15) |
| LCP (Lighthouse mobile) | ≤ 1.8 s | 2.5 s |
| CLS | 0 | ≤ 0.01 |
| TBT | ≤ 50 ms | 150 ms |
| Third-party requests | 0 | 0 |

CLS safeguards:
- Fixed `--header-h`.
- Fixed monogram size.
- `font-display: optional` (ADR 0004).
- Reveal uses only opacity/transform.
- No images without dimensions.
- The "Copy email" button and its status line take up fixed space, so showing them does not move other content.

The quality bar is the Lighthouse row (≥ 95 in every category). The byte and request budgets are guard rails that keep it there. If they ever conflict, Lighthouse wins, and the conflict goes to the Architect (ADR 0008).

### 8.1 First-load request count (amended 2026-12-21, R22)

How to measure: Chrome DevTools Network panel or Lighthouse mobile, cache disabled, a fresh load of `/`. Count every request the page triggers up to the `load` event, including the favicon.

| # | Request | Count | Source |
|---|---|---|---|
| 1 | `index.html` | 1 | §2 |
| 2 | Fonts (preloaded woff2) | 2 | §4.3, ADR 0004 |
| 3 | Stylesheets | 6 | §5.1 (one file per concern) |
| 4 | `main.js` + `modules/nav.js`, `active-section.js`, `reveal.js`, `relay.js`, `copy-email.js` | 6 | §6.1, §6.2 |
| 5 | Favicon: one icon, `favicon.svg` once P4-27 adds the icon links (`/favicon.ico` before that) | 1 | §4.8, §10.1 |
| | **Planned total** | **16** | Sprint 1 measured exactly 16 (QA wave 1d) |

Not counted, because the page does not load them: `og-image.png` (fetched only by social crawlers, P4-29), `apple-touch-icon.png` (iOS home screen only), `favicon.ico` when the browser uses the SVG, `robots.txt` and `sitemap.xml`. No other image, font, script or stylesheet is planned for Sprint 2 or 3. Section graphics are inline SVG or CSS, and the scroll progress bar is CSS.

- **Target ≤ 16** is the planned set. Any new first-load file needs an architecture amendment, even while the total is under the cap.
- **Hard cap 18** leaves 2 requests of headroom for browser behavior outside our control. Example: some browsers fetch both `favicon.ico` and `favicon.svg`. It is not room for new files.
- Why not merge files: all requests are same-origin over HTTP/2 on one connection, so small files cost very little. Keeping one file per concern is what makes the parallel per-block ownership (RAID R16) and the per-wave reviews work. ADR 0008 has the trade-off.
- Lever for P4-32 if Lighthouse flags the `main.js` → module chain: add `<link rel="modulepreload">` for the 5 modules in `<head>`. This adds no requests (same files, fetched earlier) and is allowed by `script-src 'self'`. Use it only if Lighthouse Performance is below 95 because of the chain.

### 8.2 CSS allowance per task (amended 2026-12-21, R28)

How to measure: the sum of the byte sizes of the 6 files in `site/assets/css/` (`wc -c`), uncompressed, as deployed. A task's delta is the total after its merge minus the total before it. QA reports the delta per task in each wave report.

Starting point: **24,022 B** after Sprint 1 (QA wave 1d). Target: **28,672 B**.

| Step | Task(s) | Blocks | Allowance (B) | Running total ≤ (B) |
|---|---|---|---|---|
| Baseline | Sprint 1 | all | — | 24,022 |
| Reclaim | Sprint 2 cleanup task (wave 2a, new ID; tokens §4.10, R24 one offset, R23 chip border, comment rule §5.1) | `tokens`, `base`, `header-nav`, `button-card-chip`, `nav-toggle`, `footer`, `hover` | **−1,500** (net) | 22,522 |
| Sprint 2 | P4-09 Hero, monogram, motif | `monogram`, `hero` | 1,000 | 23,522 |
| | P4-10 About, facts | `facts`, `about` | 250 | 23,772 |
| | P4-11 Expertise (cards and chips already exist) | `expertise` | 100 | 23,872 |
| | P4-12 Experience timeline | `timeline`, `experience` | 650 | 24,522 |
| | P4-13 Projects | `project-card`, `projects` | 250 | 24,772 |
| | P4-14 AI & Automation | `ai` | 100 | 24,872 |
| | P4-16 Work with me | `service-card`, `services` | 200 | 25,072 |
| | P4-17 How built, static relay | `relay`, `how-built` | 700 | 25,772 |
| | P4-18 Build stats | `stats` | 300 | 26,072 |
| | P4-19 Contact (incl. reserved copy-email space) | `contact-links`, `copy-email`, `contact` | 350 | 26,422 |
| | P4-27 SEO head | none | 0 | 26,422 |
| Sprint 3 | P4-21 Mobile menu (§6.2.1) | `header-nav`, `nav-toggle`, `nav` (motion) | 450 | 26,872 |
| | P4-22 Active nav (styles exist from P4-07) | none | 0 | 26,872 |
| | P4-23 Scroll reveal | `reveal` | 250 | 27,122 |
| | P4-24 Relay animation (8 `:nth-child` delays + keyframes) | `relay` (motion) | 900 | 28,022 |
| | P4-25 Copy email (JS only) | none | 0 | 28,022 |
| | P4-26 Scroll progress + smooth scroll | `scroll-progress`, `scroll` | 300 | 28,322 |
| | P4-29 OG image | none | 0 | 28,322 |
| Reserve | P4-30 / P4-31 fixes, held by the PM | any | 350 | **28,672** |

Rules:
1. The reclaim comes from the comment rule in §5.1 and from shorter token references. For example, `var(--target-min)` replaces `calc(var(--space-7) - var(--space-1))` (20 B saved, about 9 times). It must not delete block markers, contrast or WCAG notes, or any rule. The cleanup task's AC is "CSS total ≤ 22,522 B, with no visual change at 320, 768 and 1440 px".
2. A task may go up to 20% over its own allowance if the running total is still on or under its line in the table (an earlier task came in under). Beyond that, the PM may move bytes from the Reserve. If the Reserve is empty, the PM escalates to Nvard before merge.
3. Above 28,672 B: QA raises it as a RAID issue, and P4-32 must trim back to the target. Above 30,720 B: QA FAIL, and the wave does not merge. **Amended 2026-12-22 (Nvard):** accessibility and QA fixes made by P4-30 and P4-31 may take the total above 28,672 B. QA still records the overrun as a RAID issue, and P4-32 trims back toward the target where it can without removing a fix, but returning under 28,672 B is no longer a merge or release condition for those fixes. The 30,720 B hard cap is unchanged and is never exceeded (QA FAIL, no merge). Bytes added by anything other than a P4-30/P4-31 fix still follow the original rule.
4. These allowances replace the "keep CSS small" guidance in individual backlog notes. P4-24 AC9 ("relay motion CSS ≤ ~2 KB") becomes ≤ 900 B.

**Note 2026-12-22, after wave 3a (B11).**
- P4-26 (scroll progress and smooth scroll) used **446 B against its 300 B allowance** (+146 B, beyond the 20% flex in rule 2). **Accepted as is by Nvard on 2026-12-22.** Together with earlier overruns, the running total ends 338 B above the P4-26 line (28,322 B), which is covered from the Reserve.
- CSS total after wave 3a: **28,660 B** (QA figure of record). That is 12 B under the 28,672 B target and 2,060 B under the 30,720 B cap.
- Reserve: **12 B left** of the 350 B held for P4-30/P4-31.
- Headroom for the remaining work: P4-30/P4-31 accessibility and QA fixes may go above 28,672 B (rule 3 as amended today), up to 30,720 B. All other remaining work (P4-32 trims and the optional cleanups B3 and B4) should be byte-neutral or negative. B4 (about −3 B) qualifies. B3 (about +93 B) is done only if P4-32 frees the bytes first. B9 (`.cluster`, about −10 B) is **dropped (PM 2026-12-22)**, because it changes visible gaps.
- Order of preference for P4-32 trims, from cheapest in risk: the comment rule in §5.1 applied to any multi-line comments added since wave 2a; B4; then reformatting decisions on `motion.css` (wave-3a m2), which add bytes and so come last. (B9 was in this list until it was dropped by the PM on 2026-12-22.)

**Note 2026-12-22, after wave 3b.** CSS total after wave 3b: **29,202 B**. That is **530 B over** the 28,672 B target and **1,518 B under** the 30,720 B cap. Under rule 3 as amended today, the overrun from P4-30/P4-31 fixes is allowed. QA records it as a RAID issue, and P4-32 trims toward the target without undoing a fix.

**Note 2026-12-22, wave 4a (Nvard decision).** Nvard's page redesign (P4-42 hero, About, Experience, Projects; P4-43 Education & Certifications, Contact) brings the CSS total to **33,541 B**. Nvard raised the hard cap from 30,720 B to **34,816 B (34 KB)**. The 28,672 B target stays as a guide. Over 34,816 B: QA FAIL, no merge. Headroom after wave 4a: 1,275 B.

---

### 8.3 Amendment 2026-12-22, wave 4a (Nvard's redesign, P4-42 and P4-43)

This amendment supersedes every older line in this document that conflicts with it. The old text is left in place for history.

- **Hero (§3, §6):** the NB monogram, its tokens (§4.8) and the hero subline are removed. The hero is centred with the label "Hello, I’m" and the buttons "View my work" (#projects) and "Email me". The rule that the CTA is visible on the first screen no longer holds when motion is allowed and scroll-driven animations are supported. In that case the hero pins and the title, then the buttons, appear as the user scrolls (Nvard's request). A focused CTA is always shown. Reduced motion, and browsers without support, show the whole hero at once.
- **motion.css exception (§5.1 #6):** block `hero-motion` also holds the pinned-hero layout (`min-block-size`, `position: sticky`) and the scroll-cue styling. These must live inside the same `@supports` and motion query, because they exist only for the scroll effect.
- **Removed:** `.monogram` (components), `copy-email.js` and `.copy-email` (Contact now has only a mailto button; ADR 0006 amendment), `.experience__edu*` (Education moved).
- **New classes and owners:** `.window`, `.tag-list`, `.project-card__link` (block `project-card`, P4-13/P4-42); `.cert*` (block `cert`, P4-43); `.contact-links__icon` (block `contact-links`); `.about__story`, `.about__lead`, `.about__beat` (sections block `about`); `.more*` (sections block `experience`); `.education*`, `.degree*` (sections block `education`, P4-43); `.hero__hello`, `.hero__cue` (sections block `hero`).
- **Contact (P4-45, 2026-12-22):** under the "Email me" button, `.contact__address` (sections block `contact`) shows the address as plain text ("or write to …") as a mailto fallback. No link, no copy button, no JS.
- **Sections:** new section 08 "Education & Certifications" (`#education`); Contact is now 09.
- **JS (§6):** `main.js` loads four modules: nav, active-section, reveal, relay.
- **Budget (§8):** CSS hard cap 34,816 B (see §8.2 note, ADR 0008). Wave 4a CSS total, after the review fixes, is measured by QA at merge.

## 9. Deployment

Full rationale is in ADR 0003.

### 9.1 Pipeline

| Workflow | Trigger | Steps |
|---|---|---|
| `pages.yml` | `push` to `main`, `workflow_dispatch` | checkout → configure-pages → upload-pages-artifact (`path: site`) → deploy-pages. Permissions: `contents: read`, `pages: write`, `id-token: write`. `concurrency: pages`, with `cancel-in-progress: false` |
| `checks.yml` | `pull_request` to `main` | Shell-only guards (no npm), logic in `.github/scripts/pr-checks.sh` so it also runs locally: (1) fail if any tracked path starts with `private/`; (2) fail if `site/` contains `tel:` or the country-code pattern `\+374`; (3) fail if `site/**/*.html` contains `style="` or an inline `<script>` without `src` (except `type="application/ld+json"`); (4) fail if `site/` references `http://`. Exemptions to (4), documented 2026-12-22 (B10): exact XML namespace URIs used as the whole value of an `xmlns` / `xmlns:<prefix>` attribute (SVG, XLink, XHTML, XML, sitemap 0.9; they are identifiers, not fetched resources, and must stay `http://` by spec), and the file `site/assets/fonts/OFL.txt` (verbatim licence text) |

Actions are pinned by full commit SHA, with the version in a comment (Security Reviewer checks). Repo settings: Pages source = "GitHub Actions". Branch protection on `main`: PR required, `checks.yml` must pass.

### 9.2 Repository and address

- The site address is `https://nvardbaghdasaryan.github.io/` (D2). GitHub only serves a site at the root of that address from a repository named **`nvardbaghdasaryan.github.io`**. The current repo name `nvard-portfolio` would publish at `/nvard-portfolio/`. **Gate decision G3:** rename the repo at the same time as the account (recommended).
- All internal paths are relative (`assets/css/…`, `#about`), so the site works under either path.

### 9.3 Absolute URLs (the only account-dependent strings)

These are written with the **final** address from the start, so Release does not need an edit pass. Until the rename (DEP-2), QA marks these links "pending rename", not broken.

| Where | Value |
|---|---|
| `<link rel="canonical">`, `og:url` | `https://nvardbaghdasaryan.github.io/` |
| `og:image`, `twitter:image` | `https://nvardbaghdasaryan.github.io/assets/img/og-image.png` |
| JSON-LD `url`, `sameAs` | site URL, the LinkedIn URL (brief §8), `https://github.com/nvardbaghdasaryan` |
| `sitemap.xml`, `robots.txt` `Sitemap:` line | site URL |
| GitHub links (Projects, How built, Contact, Footer) | `https://github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io` and the profile URL |

Before Release, the CI/CD Integration Agent searches `site/` for the old account name. The expected result is zero matches.

---

## 10. SEO, social and security (`<head>` blueprint)

### 10.1 Head order

1. `<meta charset="utf-8">`
2. `<meta name="viewport" content="width=device-width, initial-scale=1">`
3. `<meta http-equiv="Content-Security-Policy" content="…">` (§10.3, before any resource)
4. `<meta name="referrer" content="strict-origin-when-cross-origin">`
5. `<title>Nvard Baghdasaryan | TPM & Applied AI Solution Builder</title>` (≈ 55 chars)
6. `<meta name="description">`: ≤ 155 chars. The draft is in §10.2; the BA finalizes it with evidence IDs
7. `<link rel="canonical">`, `<meta name="color-scheme" content="dark">`, `<meta name="theme-color" content="#0B0D12">`
8. 2× `<link rel="preload" as="font" type="font/woff2" crossorigin>`
9. 6× stylesheet links (§5.1)
10. Icons: `favicon.ico` (sizes="32x32"), `assets/img/favicon.svg` (type="image/svg+xml"), `apple-touch-icon`
11. Open Graph and Twitter meta
12. `<script type="module" src="assets/js/main.js"></script>`
13. `<script type="application/ld+json">` Person

The root element is `<html lang="en">`.

### 10.2 Meta tag content

| Tag | Value |
|---|---|
| description (draft) | "Technical Program Manager and Applied AI Solution Builder in Yerevan. 8+ years of delivery, Microsoft Bing programs, and AI agents built with Claude Code." (E0, E1, E30, E32, E33) |
| `og:type` / `og:site_name` | `website` / `Nvard Baghdasaryan` |
| `og:title` | same as `<title>` |
| `og:image` | 1200×630 PNG, < 150 KB. `og:image:alt` = "NB monogram with the headline Technical Program Manager & Applied AI Solution Builder" |
| `twitter:card` | `summary_large_image` |

**OG image (separate later task, Sprint 2 or 3).** Source `design/og-image.svg`, exported by hand once to `site/assets/img/og-image.png`. Layout:
- `--color-bg` background with the hero grid motif.
- The monogram tile on the left (240 px).
- On the right: the name in Space Grotesk Bold 64 px; the headline in 32 px, with "Applied AI Solution Builder" in the accent; "nvardbaghdasaryan.github.io" in mono 24 px, muted.
- A 6 px `--gradient-signal` bar along the bottom edge.
- Convert the text to outlines before exporting.

**JSON-LD Person.** Only approved public data. No `telephone`. No `worksFor`, because the Microsoft contract ended in Jul 2026 and the field would imply current employment.

```json
{
  "@context": "https://schema.org",
  "@type": "Person",
  "name": "Nvard Baghdasaryan",
  "jobTitle": "Technical Program Manager and Applied AI Solution Builder",
  "email": "mailto:<EMAIL>",
  "url": "https://nvardbaghdasaryan.github.io/",
  "sameAs": ["<LinkedIn URL from brief §8>", "https://github.com/nvardbaghdasaryan"],
  "address": { "@type": "PostalAddress", "addressLocality": "Yerevan", "addressCountry": "AM" }
}
```

`robots.txt`: `User-agent: *`, `Allow: /`, `Sitemap: https://nvardbaghdasaryan.github.io/sitemap.xml`. `sitemap.xml`: one `<url>`, with `<lastmod>` updated at each release.

### 10.3 Content Security Policy (meta)

```
default-src 'none'; script-src 'self'; style-src 'self'; font-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; object-src 'none'; upgrade-insecure-requests
```

- Self-hosted fonts make this possible with no external origins (ADR 0004). There is no `connect-src`, because nothing is fetched (ADR 0005).
- The JSON-LD block is a non-executable data block, so `script-src` does not apply to it. QA confirms that the console shows zero CSP violations in Chrome, Firefox and Safari.
- Limits of a meta CSP (GitHub Pages allows no custom headers): `frame-ancestors`, `report-uri` and HSTS cannot be set. The clickjacking risk is low for a static page with no state-changing actions. This is accepted and recorded in §12.
- External links (LinkedIn, GitHub) open in the same tab. No `target="_blank"` is used, so `noopener` is not needed and screen-reader users get no surprise new windows.

---

## 11. Accessibility checklist (architecture level)

| Item | How |
|---|---|
| Skip link | First focusable element, visible on focus |
| Focus visible | `:focus-visible { outline: var(--focus-ring-width) solid var(--color-signal); outline-offset: var(--focus-ring-offset); }` (2 px, 3 px) on all interactive elements. Never `outline: none` without a replacement |
| Target size (2.5.8) | All interactive targets ≥ `--target-min` (44×44 CSS px, above the 24 px AA minimum). Inline prose links are exempt |
| Focus not obscured (2.4.11) | One mechanism only (§3.4, amended 2026-12-21): `html { scroll-padding-top: calc(var(--header-h) + var(--space-4)) }`. No `scroll-margin` anywhere. The pinned band is `--header-h` at every width, so the sticky header never hides a focused element or an anchor target. The open mobile panel is non-modal and scrolls inside itself (§6.2.1) |
| Nav row scroll cue | Below 64em without JS, an edge fade shows that the row scrolls. Contact stays outside the row and is always visible (§6.2.1) |
| Color | Contrast as in §4.2; links in prose underlined |
| Motion | §4.7; relay and reveal fully off under reduce |
| Mobile menu | Disclosure pattern; Escape closes it; keyboard operable |
| Live region | Only the copy-email status (`role="status"`) |
| Language | `lang="en"` |
| Icons | Inline SVG with `aria-hidden="true"`, always next to visible text |

---

## 12. Risks and trade-offs (for the PM's RAID log)

| Type | ID (proposed) | Item | Mitigation / owner |
|---|---|---|---|
| Risk | AR-1 | The build stats in the HTML drift from `docs/task-log.md`, because they are updated by hand | "Update stats" is a fixed sprint-close checklist item. The "As of" date makes staleness visible. The Code Reviewer cross-checks the numbers on each stats PR (ADR 0005). Owner: PM |
| Risk | AR-2 | The repo is not renamed to `nvardbaghdasaryan.github.io`, so the site lands at `/nvard-portfolio/` and the canonical/OG URLs are wrong | Gate decision G3. Relative paths keep the site working either way. Owners: Nvard, CI/CD Integration Agent |
| Risk | AR-3 | `font-display: optional` shows system fonts on a slow first visit | Accepted trade-off for CLS = 0. The fonts are preloaded and small, and the fallback stacks are close matches (ADR 0004) |
| Risk | AR-4 | A meta CSP cannot set `frame-ancestors` or HSTS (GitHub Pages limitation) | Accepted. Static page, no sensitive actions, and Pages enforces HTTPS. Owner: Security Reviewer |
| Risk | AR-5 | Bots harvest the email address (RAID R6) | Accepted, with light measures that keep the site readable without JS (ADR 0006). Gmail's spam filter handles the rest. A Gmail filter on the subject also counts G1 |
| Risk | AR-6 | The repo is public (required for free Pages), so `docs/` (brief, logs, ADRs) is public too | Intended: the docs are the proof behind "How this site was built". The PII rule (no phone, no `private/`) applies to `docs/` as well. Owner: Security Reviewer |
| Risk | AR-7 | The scroll progress bar is missing in browsers without scroll-driven animations (e.g. Firefox) | Accepted. It is decorative, and skipping a JS fallback keeps the code small |
| Risk | AR-8 | The signature effect grows in scope (canvas, particles, loops) | The spec is fixed in §6.4. Anything beyond it needs a new ADR and Nvard's approval (RAID R3) |
| Assumption | AA-1 | Visitors use evergreen browsers (ES modules, `:focus-visible`, `clamp()`, IntersectionObserver) | Older browsers still get the full no-JS content |
| Assumption | AA-2 | No analytics in v1; G1–G4 are self-reported (brief O5) | Gate decision G5, ADR 0007 |
| Issue | AI-1 | The `CLAUDE.md` §1 table still lists the old agent names and files (`developer.md`, `devops.md`, `tech-writer.md`). The files are now `coding-agent.md`, `cicd-integration.md`, `project-summary.md` | The PM updates CLAUDE.md (outside the Architect's write scope) |
| Dependency | AD-1 | Font files are downloaded once from Fontsource (OFL), with the license file committed | Coding Agent, Sprint 1 |
| Dependency | AD-2 | Course details (D5) are needed before the AI & Automation copy | PM (existing DEP-1) |
| Trade-off | AT-1 | No custom 404 page in v1 | A custom 404 needs root-relative paths, which depend on the repo name. GitHub's default 404 is acceptable. Revisit after G3 |
| Trade-off | AT-2 | One `index.html` (≈ 40 KB) instead of partials | Without a build step there are no includes. One file is also easy to review |
| Risk | AR-9 (2026-12-21) | The CSS allowances (§8.2) are tight: 6,150 B for 14 tasks, and they rely on a 1,500 B reclaim. Hero, timeline and relay are the likely overruns | Per-task deltas in every QA wave report. 20% flex rule plus a 350 B Reserve. Hard cap 30 KB still leaves 2,048 B above the target. P4-32 trims if needed. Owners: QA, PM |
| Risk | AR-10 (2026-12-21) | The §6.2.1 header change edits P4-07 code that is DONE (Contact moves out of the `ul`, and the one-row enhanced layout is removed). It could regress the M-07.1 brand-focus pin or the D1 `aria-current` bar on the CTA | P4-21 re-runs P4-07 AC7/AC8 and the M-07.1 check at 320, 768 and 1024. The PM routes write access to the `header` region and the `header-nav` block. Owner: PM |
| Trade-off | AT-3 (2026-12-21) | The 80 px landing offset shows a 16 px strip of the previous section's background above the target section | Accepted. It is the approved "about 80 px" and keeps a visible gap under the header. The heading itself sits a further `--section-pad` lower |
| Risk | AR-11 (2026-12-22) | The CSS Reserve is down to 12 B (total 28,660 B) before the P4-30/P4-31 accessibility fixes. Fixes will likely take the total above the 28,672 B target | Nvard allows P4-30/P4-31 fixes above the target, never above the 30,720 B cap (§8.2 rule 3, ADR 0008 amendment). 2,060 B of cap headroom remain. P4-32 trims toward the target with the byte-negative cleanup B4. (B9 `.cluster` was dropped by the PM on 2026-12-22, because it changes visible gaps.) Update after wave 3b: the total is 29,202 B, 530 B over the target and 1,518 B under the cap. Owners: QA (per-task deltas), PM |
| Trade-off | AT-5 (2026-12-22) | The relay's glow and gradient connector live in `motion.css`, so under reduced motion the lit state has no glow (§6.4) | Accepted by the PM 2026-12-22. Same information in both modes; moving the rules would cost bytes |
| Trade-off | AT-6 (2026-12-22) | Generic component-local names (`--i`, `--p`, `--n`) and the borrowed `.chip-list` / `.project-card__links` rows stay in v1 | The naming rule is documented (§5.2). The renames happen at P4-32 only if bytes allow. The `.cluster` cleanup was **dropped (PM 2026-12-22)**, because it changes visible gaps, so the borrowed rows stay |
| Trade-off | AT-4 (2026-12-21) | The edge fade on the no-JS nav row is always present, even when the row is scrolled to its end | Accepted. Because of `padding-inline-end`, the fade then covers only empty padding. A scroll-state-aware fade would need a scroll-driven animation (more CSS, and motion rules) or JS (which the no-JS row cannot use) |

---

## 13. Decisions for Nvard at the Phase 1 gate

| # | Decision | Options | Recommendation |
|---|---|---|---|
| G1 | Accent palette | **A "Ultraviolet Signal"**: violet `#9D8CFF` + cyan `#4FD8EB`. **B "Ember Signal"**: amber `#FFB547` + cyan `#4FD8EB`. Same near-black neutrals. Both pass AA everywhere (§4.2) | A: a cool "AI/agent" feel, distinct from big-tech brand palettes |
| G2 | Signature effect | **S1 Agent Relay**: the 8-phase pipeline lights up once in "How this site was built". **S2 Hero spotlight**: a soft accent glow follows the pointer over the hero grid (desktop only). **S0 None** | S1: it shows the real process (proof, not decoration), works on touch, and costs about 3 KB |
| G3 | Repository name | Rename the repo `nvard-portfolio` → `nvardbaghdasaryan.github.io` when you rename your account (site at the root URL), **or** keep it (site at `nvardbaghdasaryan.github.io/nvard-portfolio/`) | Rename: it matches D2 and gives a clean URL |
| G4 | Fonts | Space Grotesk (headings) + Inter (body), self-hosted; system mono | Approve |
| G5 | Analytics | None in v1 (self-reported metrics plus a Gmail filter on "Portfolio inquiry"), **or** a privacy-friendly tool later via a new ADR | None in v1 |
| G6 | Email handling | Visible address + mailto with subject + "Copy email" button; no JS obfuscation (ADR 0006) | Approve |
| G7 | Build stats | Static numbers in the HTML, updated by the PM at each sprint close, with an "As of" date (ADR 0005) | Approve |

Approval is recorded in `docs/task-log.md` as `GATE | 1 Architecture | APPROVED | <date> | Nvard | <notes>`.

### Gate outcome (2026-12-19)

| # | Decision | Choice |
|---|---|---|
| G1 | Accent palette | **A "Ultraviolet Signal"**: violet `#9D8CFF` + cyan `#4FD8EB`. Option B is withdrawn. |
| G2 | Signature effect | **S1 Agent Relay** (§6.4) |
| G3 | Repository name | Rename to `nvardbaghdasaryan.github.io` together with the account rename, before Release |
| G4 | Fonts | Approved: Space Grotesk + Inter, self-hosted; system mono |
| G5 | Analytics | None in v1 |
| G6 | Email handling | Approved as in ADR 0006 |
| G7 | Build stats | Approved as in ADR 0005 |

Post-gate change (2026-12-19, Nvard, brief D5): the AI & Automation right column is "Skills I've gained" (E29 skills, no course name/provider/date). This replaces "What I studied" in §3.3; AD-2 is closed.
