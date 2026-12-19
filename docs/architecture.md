# Architecture: Nvard Baghdasaryan Portfolio (v1)

| Field | Value |
|-------|-------|
| Phase | 1 Architecture |
| Task | P1-01 |
| Owner (agent) | Solution Architect |
| Approver | Nvard Baghdasaryan |
| Status | APPROVED 2026-12-19 by Nvard (Phase 1 gate) |
| Date | 2026-12-19 |
| Inputs | `CLAUDE.md`, `docs/product-brief.md` (APPROVED 2026-12-19), `docs/raid-log.md` |
| ADRs | [0001](adr/0001-vanilla-stack-no-framework.md) · [0002](adr/0002-design-tokens-and-visual-identity.md) · [0003](adr/0003-hosting-and-deployment.md) · [0004](adr/0004-font-loading.md) · [0005](adr/0005-build-stats-data.md) · [0006](adr/0006-email-exposure-and-spam.md) · [0007](adr/0007-single-page-progressive-enhancement.md) |

Purpose: the Coding Agent should not have to make any design decision. If something is not covered here, the Coding Agent asks the PM before building it. It must not improvise.

Contact values (email, LinkedIn URL) are not repeated in this document. The single source is `docs/product-brief.md` §8. Where this document shows `<EMAIL>`, the Coding Agent uses the approved email from the brief.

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
│   └── workflows/
│       ├── pages.yml               deploy site/ to GitHub Pages on push to main
│       └── checks.yml              PR guard: no private/, no phone pattern, no inline styles/scripts
├── design/                         source files, NOT deployed
│   └── og-image.svg                source of the Open Graph image (§10.2)
├── docs/                           SDLC artifacts (public in the repo, not deployed)
│   ├── architecture.md
│   └── adr/0001 … 0007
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

| Section | Contents and components | Heading |
|---|---|---|
| Hero `#top` | Eyebrow line (mono): "Yerevan, Armenia". `h1` with two spans: name (`hero__name`) and headline A1 (`hero__role`, "Applied AI Solution Builder" in the accent color). Sub-line paragraph. CTAs: primary `button--primary` "Email me" (mailto, ADR 0006) and ghost `button--ghost` "See how this site was built" → `#how-built`. Monogram (§4.8) on the right at ≥ 48em, above the text on mobile. Static background grid motif. | h1 |
| About `#about` | 2–3 short paragraphs (≤ 120 words total). A fact list `dl.facts`: Based in / Experience / Focus / Open to (E31 wording "Open to …"). | h2 |
| Expertise `#expertise` | 3 `card`s in a grid: Program delivery · Data & reporting · AI & automation tools. Each card has a `ul.chip-list` of skills (E27, E30). No proficiency bars or percentages. | h2, h3 per card |
| Experience `#experience` | `ol.timeline` with 6 `li.timeline__item`s, newest first. Each item: role (h3), employer, `<time>` range, "Contract Based" tag on Microsoft. Microsoft and IDT get ≤ 4 bullets each. Digitain ×3 and Ucom get ≤ 2 bullets each. Education as a small `dl` at the end (E28). | h2, h3 per role |
| Projects `#projects` | 2 `project-card`s: (1) Agentic Career Intelligence Platform: components and design principles, a "Private repository, walkthrough on request" note, no link (brief R5). (2) This portfolio: "10-agent AI SDLC", links to `#how-built` and to the public repo. | h2, h3 per card |
| AI & Automation `#ai` | Two-column at ≥ 64em: left, "What I use" (Make.com, Claude Code, Copilot-based agents with E5 wording). Right, "What I studied" (course topics, E29; name/provider/date only once D5 is closed). | h2, h3 |
| Work with me `#services` | 2 `service-card`s: AI SDLC implementation for companies · Websites and applications for businesses. Each has "What you get" (3 bullets) and a link "Email me about a project" (mailto with the project subject, ADR 0006). | h2, h3 |
| How this site was built `#how-built` | (a) Intro of 2 sentences: 10 AI agents, Nvard approves every gate. (b) `ol.relay`: 8 phases with agent(s) and gate (§6.4, the signature effect). (c) `dl.stats`: 6 numbers plus "As of <time>" (ADR 0005). (d) Links to the repo and to `docs/task-log.md` on GitHub. | h2, h3 |
| Contact `#contact` | Large heading, one sentence, the email address as visible text inside a mailto link, a "Copy email" button (JS only, `hidden` by default), LinkedIn and GitHub links with inline SVG icons and visible text. No phone (D1). | h2 |
| Footer | © 2026 Nvard Baghdasaryan · LinkedIn · GitHub · "Built by a 10-agent AI SDLC, directed by Nvard" → `#how-built`. | none |

The 10 agents (use these names on the site, matching the renamed agent files): Product Owner, Solution Architect, Business Analyst, Program Manager, Coding Agent, Code Reviewer, Security Reviewer, QA & Accessibility, CI/CD Integration Agent, Project Summary Agent.

### 3.4 Document outline and landmarks

`a.skip-link` ("Skip to content" → `#main`) · `header.site-header` (banner) containing `nav.site-nav[aria-label="Primary"]` · `main#main` · `footer.site-footer`. Exactly one `h1`. No heading levels are skipped. Sections use `aria-labelledby`. `scroll-margin-top: calc(var(--header-h) + var(--space-4))` is set on every `[id]` target.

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
| `--fs-3xl` | `clamp(2.25rem, 1.6rem + 3.4vw, 4.5rem)` | h1 name (36 px at 320 px fits "Baghdasaryan" without wrapping) |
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
1. Every `transition`, `animation` and `scroll-behavior: smooth` lives in `motion.css`, inside `@media (prefers-reduced-motion: no-preference)`. Under `reduce`, nothing moves, and all content and relay nodes appear in their final state.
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
| Halo | A radial gradient behind the tile, `rgb(var(--accent-rgb) / 0.18)` fading to transparent over 200% of tile size. Decorative |
| Favicon | `img/favicon.svg`: a 32×32 viewBox, `--color-bg` rounded square (rx 7), "NB" drawn as **paths** (not `<text>`, because favicons cannot load webfonts). Geometric strokes on a 32-unit grid, stroke width 3.5, letters in the accent color, plus the signal dot at the top-right. `favicon.ico` (32×32) and `apple-touch-icon.png` (180×180, no transparency, bg color fill) are exported from the same SVG once, by hand |

### 4.9 Background motif

Hero only: a 48 px grid of 1 px lines in `rgb(255 255 255 / 0.04)`, made with two `linear-gradient`s, masked by a radial gradient so it fades out toward the edges. It is pure CSS, with no image request. It is static in every motion mode.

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
| 6 | `motion.css` | Every `transition`/`animation`/`@keyframes`, reveal states, relay sequence, scroll progress, all inside `@media (prefers-reduced-motion: no-preference)` | Static styling |

CSS budget: ≤ 20 KB total uncompressed is the target. Up to 30 KB is the hard cap.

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
| `nav.js` | `data-js="nav-toggle"`, `data-js="nav-menu"` | Below 64em: removes `hidden` from the toggle button, adds `.is-enhanced` to `.site-header`, and turns the link list into a disclosure panel. `aria-expanded`, `aria-controls`. Closes on Escape (focus returns to the toggle), on link click, and on outside click. It is not modal, so there is no focus trap and no scroll lock. | Links render as a horizontally scrollable row under the brand (fully usable) | Panel opens instantly |
| `active-section.js` | `.site-nav a[href^="#"]` | `IntersectionObserver` with `rootMargin: "-45% 0px -50% 0px"`. Sets `aria-current="true"` on the link of the section crossing the middle of the viewport, and removes it from the others. | No highlight | Same (no motion involved) |
| `reveal.js` | `[data-reveal]` (section headers, cards, timeline items) | On init, it adds `.is-reveal-pending` **only to elements below the current viewport**. That avoids a flash of disappearing content. When an element intersects (threshold 0.15), it removes the class and unobserves. | Everything visible | Returns immediately and adds nothing |
| `relay.js` | `data-js="relay"` on `ol.relay` | If the relay is below the viewport at init, it sets `data-relay="idle"` (nodes dimmed). When 40% of the relay is visible, it sets `data-relay="run"`, and CSS steps the signal through the 8 phases once. On `animationend` of the last node, it sets `data-relay="done"` (all lit). | All nodes lit (final state) | Returns immediately: final state |
| `copy-email.js` | `data-js="copy-email"` (button, `hidden` in HTML) | Removes `hidden` if `navigator.clipboard` exists. On click, it copies the address (read from the adjacent mailto link's text, so it is never hard-coded twice) and updates a polite live region (`role="status"`) to "Email copied". The message resets after 3 s. | Button stays hidden. The address is visible as text | Same |

The scroll progress bar is **not JS**. It is a CSS scroll-driven animation (`animation-timeline: scroll()`) inside `@supports` in `motion.css`. Browsers without support do not show it. It is decorative (`aria-hidden="true"`), so nothing is lost. This removes a scroll listener and a module.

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
- Cost: about 1 KB JS and about 2 KB CSS. It animates only `opacity`/`transform`/`box-shadow` on a handful of elements, once.
- Anything beyond this spec (particles, loops, canvas) needs a new ADR (RAID R3).

### 6.5 Local development caveat (for the README)

ES modules do not load from `file://` (the browser blocks them). Run a local static server from `site/`, for example `python3 -m http.server 8000 --directory site`, then open `http://localhost:8000`. Python ships with macOS, so nothing needs to be installed.

---

## 7. Responsive breakpoints

Mobile-first. Media queries use `em` (they respect user font size). Base styles target 320 px.

| Name | Query | Layout changes |
|---|---|---|
| base | (none) 320 px+ | Single column. Nav as a scrollable row (no JS) or toggle (JS). Monogram above the hero text. Stats 2-up. Relay vertical |
| `sm` | `min-width: 30em` (480 px) | Hero CTAs side by side |
| `md` | `min-width: 48em` (768 px) | Hero 2 columns (text 7fr, monogram 5fr). Expertise 2-up. Projects 2-up. Services 2-up. Stats 3-up |
| `lg` | `min-width: 64em` (1024 px) | Inline nav (toggle hidden). Expertise 3-up. Timeline with a date column (11rem) plus content. AI & Automation 2 columns. Stats 6-up. Relay horizontal |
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
| CSS total (uncompressed) | ≤ 20 KB | 30 KB |
| JS total (uncompressed) | ≤ 8 KB | 15 KB |
| Fonts (2 woff2) | ≤ 110 KB | 140 KB |
| Images loaded by the page | ≤ 10 KB (favicon only; all other graphics are inline SVG/CSS) | 30 KB |
| Requests (first load) | ≤ 12 | 15 |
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

---

## 9. Deployment

Full rationale is in ADR 0003.

### 9.1 Pipeline

| Workflow | Trigger | Steps |
|---|---|---|
| `pages.yml` | `push` to `main`, `workflow_dispatch` | checkout → configure-pages → upload-pages-artifact (`path: site`) → deploy-pages. Permissions: `contents: read`, `pages: write`, `id-token: write`. `concurrency: pages`, with `cancel-in-progress: false` |
| `checks.yml` | `pull_request` to `main` | Shell-only guards (no npm): (1) fail if any tracked path starts with `private/`; (2) fail if `site/` contains `tel:` or the country-code pattern `\+374`; (3) fail if `site/**/*.html` contains `style="` or an inline `<script>` without `src` (except `type="application/ld+json"`); (4) fail if `site/` references `http://` |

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
| Focus visible | `:focus-visible { outline: 2px solid var(--color-signal); outline-offset: 3px; }` on all interactive elements. Never `outline: none` without a replacement |
| Target size (2.5.8) | All interactive targets ≥ 44×44 CSS px (above the 24 px AA minimum). Inline prose links are exempt |
| Focus not obscured (2.4.11) | `scroll-margin-top` on targets, and `scroll-padding-top: var(--header-h)` on `html`, so the sticky header never hides focused elements |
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
