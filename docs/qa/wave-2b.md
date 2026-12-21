# QA & Accessibility Report: Wave 2b

- Branch: `feature/wave-2b` (uncommitted changes in the working tree, compared with `main` at `4fa177b`)
- Tasks: P4-16 Work with me, P4-17 How this site was built (static relay), P4-19 Contact, P4-27 SEO head, P4-40 ACIP repo link
- Date: 2026-12-21
- Agent: QA & Accessibility
- Tools used:
  - Headless Google Chrome, driven over the DevTools protocol by the Python client from wave 2a. It gave computed styles, real `Tab`/`Shift+Tab`/`Enter` key events, screenshots, `Log`/`Audits`/`Network` events, the full accessibility tree, `prefers-reduced-motion` emulation, disabled scripts, and `PerformanceObserver` for LCP and CLS.
  - A Python PNG decoder for pixel reads, and a WCAG contrast function.
  - Two local servers on a frozen copy: port 8861 for **after** (working-tree `site/`) and port 8862 for **before** (`git archive main site`). Ports 8640 and 8765 were not touched. Both servers and every browser were stopped at the end.
  - The repo's own guard script `.github/scripts/pr-checks.sh`, run locally.
  - Lighthouse and the Schema.org validator were **not** run (not approved). The JSON-LD was checked by hand (see P4-27).
  - Nothing was sent to external services. No external link was opened.
- Scratch work is in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-2b/`: scripts `t1.py` to `t6.py`, output `t1.out` to `t6.out`, and screenshots in `shots/`.
- Between the two frozen copies, only `index.html`, `components.css` and `sections.css` differ, plus the new `robots.txt` and `sitemap.xml`. The JS files are byte-identical.
- No repo files were changed except this report. Nothing was committed.

## Verdict

| Task | Verdict | Summary |
|---|---|---|
| P4-16 Work with me | **PASS** | 2 service cards, each with an "I help …" sentence, 3 bullets, a project mailto and an on-page proof link. 1-up below 48em, 2-up from 48em, equal height. Every link is at least 44 px tall. `data-reveal` is on the header and both cards. AC7 (offer wording) is pending Nvard. Note N1: the link rows of the two cards do not line up. |
| P4-17 How built, static relay | **PASS** | 8-item ordered list, read as phase, agent(s) and gate. All 10 agent names match §3.3. Vertical rail below 64em, 8 columns from 64em, no overflow. The connectors are pseudo-elements and are not announced. With JS off or reduced motion, the relay shows the lit state. 0 transitions and 0 keyframes. 696 B of 700 B. AC9 (intro copy) is pending Nvard. The repo and task-log links are "pending rename" (P4-36). Notes N2 and N3 are cosmetic. |
| P4-19 Contact | **PASS** | The address is visible text in the mailto. LinkedIn and GitHub links have hidden, unfocusable SVG icons. No `tel:`, phone or form. The reserved copy button is invisible, cannot take focus, is not in the accessibility tree, and keeps its 44 px row. Every target is at least 44 px. At 320 the address wraps inside the link with no horizontal scroll (accepted). AC7 (heading and sentence) is pending Nvard. |
| P4-27 SEO head | **PASS** | Icons, OG and Twitter tags are in §10.1 order. `og:title` matches `<title>` and `og:description` matches the meta description. The JSON-LD parses and matches §10.2 exactly, with no `telephone` and no `worksFor`. `robots.txt` and `sitemap.xml` are correct. The absolute URLs use only the two approved prefixes. The `og:image` tags are left out until P4-29 (accepted). AC6: Lighthouse was not run because it is not approved. A manual check of the SEO audit items passes (see below). |
| P4-40 ACIP repo link | **PASS** | Card 1 has one ghost button to the exact repo URL. It has no `target` attribute, works with JS off, is at least 44 px, shows a visible focus ring and comes in reading order. The word "private" is gone from card 1. Nothing else in `projects` changed. AC7 is a partial pass: the cards are equal height, but the link rows do not line up (accepted and moved to Sprint 3, P4-30). AC10 (wording) is pending Nvard. |

**Wave 2b: 5 PASS, 0 FAIL.** No Critical, Major or Minor defects. Three cosmetic notes (N1 to N3) and one note on the open wave 2a item (N4) are listed at the end. Content integrity and evidence wording are left to the Code Review. This report checks behavior, layout, accessibility and performance only.

## Budgets and cross-cutting checks

### CSS (§8.2, `wc -c`)

| File | Before (`main`) | After (branch) | Delta |
|---|---|---|---|
| `tokens.css` | 4,061 | 4,061 | 0 |
| `base.css` | 4,240 | 4,240 | 0 |
| `layout.css` | 5,231 | 5,231 | 0 |
| `components.css` | 8,708 | 9,722 | +1,014 |
| `sections.css` | 2,249 | 2,384 | +135 |
| `motion.css` | 717 | 717 | 0 |
| **Total** | **25,206** | **26,355** | **+1,149** |

- **Against the target of 28,672 B:** 2,317 B under. **Against the hard cap of 30,720 B:** 4,365 B under.
- **Against the §8.2 running-total line:** the line after P4-19 is 26,422 B, but it includes 300 B for P4-18, which is not built yet. Without P4-18 the line is 26,122 B, so the total is **233 B over**. All of that was carried in from earlier waves: `main` was already 334 B over its line after P4-14 (25,206 against 24,872). This wave used **101 B less** than its allowances (1,149 B against 1,250 B).
- The task log has a mid-wave entry of "CSS total 27,454 B". I could not reproduce that number. `wc -c` on the six files in the working tree gives 26,355 B. The PM may want to check it.

### CSS delta per task

Measured as the bytes inside each task's block markers, after minus before. The block sum equals the file-level delta (1,149 B).

| Task | Blocks | Delta (B) | Allowance (B) | Over / under |
|---|---|---|---|---|
| P4-16 | `service-card` +63, `services` 0 | 63 | 200 | −137 |
| P4-17 | `relay` +696, `how-built` 0 | **696** | 700 (AC10 cap) | −4. The coding agent reported 689 B. The 7 B difference is in how the markers are counted. Both are under the cap. |
| P4-19 | `contact-links` +54, `copy-email` +201, `contact` +135 | 390 | 350 | +40 (+11%), within the 20% rule. The PM has accepted it. |
| P4-27 | none | 0 | 0 | 0 |
| P4-40 | none | 0 | 0 | 0 (AC8 PASS) |
| **Sum** | | **1,149** | 1,250 | −101 |

### Other budgets

| Metric | Measured | Target / cap | Result |
|---|---|---|---|
| HTML `index.html` | 30,216 B (was 22,268 B), 6,946 B gzip | ≤ 45 KB / 60 KB | PASS |
| Requests (first load, cache off) | **16** at 1440: 1 HTML, 2 fonts, 6 CSS, 6 JS, `assets/img/favicon.svg`. Chrome now picks the SVG icon in place of `favicon.ico`. **15** at 375 with mobile emulation (no icon fetch). 0 third-party. All return 200. | ≤ 16 / cap 18 | PASS |
| Total first-load transfer | **132,324 B** (about 129 KB) at 1440, 131,746 B at 375 | ≤ 200 KB / < 500 KB | PASS |
| CSS gzip (all 6 files together) | 6,782 B | (information) | Info |
| JS | unchanged (stubs) | ≤ 8 KB | PASS |
| Console messages, CSP violations, exceptions, Audits issues (1440 and 375, JS on, 5 s wait) | 0 / 0 / 0 / 0 | 0 | PASS |
| CLS (JS on, scrolled top to bottom: 375×812 and 320×640 mobile, 1440×900) | **0** `layout-shift` entries | 0 | PASS |
| LCP element (information) | `p.hero__sub` at 375 and 320 mobile (108 / 48 ms, unthrottled). Unchanged by this wave. | | Info |
| Horizontal overflow | `scrollWidth == clientWidth` at 320, 375, 768, 1024 and 1440, JS on and off. 0 elements extend past the viewport (the scrollable nav row is not counted, by design). 0 children of relay nodes, service cards or contact overflow their parent. | none | PASS |
| PR guard script (`pr-checks.sh`, run on the working tree) | All 6 checks pass. The sitemap `xmlns` is an exempt namespace URI. | pass | PASS |
| Markup | 0 duplicate IDs. Tags are balanced (stdlib parser). | | PASS |

## Cross-cutting accessibility

| Test | Measured | Result |
|---|---|---|
| Headings | One `h1`. Order: … h2 Work with me, then h3 "AI SDLC implementation for companies" and its h4 "What you get", then h3 "Websites and applications for businesses" and its h4 "What you get". Then h2 How this site was built and h2 "Let's talk". **No skipped levels** at any width, JS on or off. The relay nodes are list items with no headings, which is correct for an 8-item list. | PASS |
| Landmarks (accessibility tree) | banner, navigation "Primary", main, contentinfo. 9 named regions; Contact is now named "Let's talk" (from its h2). | PASS |
| Relay semantics (P4-17 AC6) | The accessibility tree has a `list` "Phases, agents and gates" with **8 `listitem`s**. Each reads as phase, agent(s), gate, for example "0 Discovery / Product Owner / Gate: Nvard", and "5 Verify / Code Reviewer / Security Reviewer / QA & Accessibility / Gate: Nvard". The connectors are `::before` with `content: ""`, so nothing decorative is announced. `role="list"` keeps list semantics under `list-style: none`. | PASS |
| Copy-email reserve (P4-19 AC2/AC5) | `button[hidden]` computes to `visibility: hidden` and keeps its box (136–142 × 44 px). `focus()` does not take focus. It is never a Tab stop. It is **not in the accessibility tree**. `p[role=status]` is in the tree, empty, 0 × 0 px. Showing the button causes **0 px** shift at 320, 375, 768 and 1440. Status text "Email copied", "Copy failed" and "Copied" causes 0 px shift at all widths. The longer fallback sentence causes 59 px shift at 320 and 375 (already in the task log as a follow-up for P4-25; not a P4-19 defect). | PASS |
| Inline SVG icons | Both have `aria-hidden="true"` and `focusable="false"`, sit next to visible text, are 24 × 24, and do not appear in the accessibility tree. Link names are "LinkedIn" and "GitHub". | PASS |
| Tab order (5 widths, JS on and off) | 27 stops per cycle, the same at every width. In the new areas the order is: card 1 "View the code on GitHub" → card 2 "See how this site was built" → "View the repository on GitHub" → services "Email me about a project" → "See how this site was built" → "Email me about a project" → "See my projects" → how-built "View the repository on GitHub" → "See the full task log" → the email address → LinkedIn → GitHub → footer. The order is logical. No traps. The hidden copy button is skipped. | PASS |
| Visible focus | Every stop, forward and backward, shows a solid outline and matches `:focus-visible`. | PASS |
| Focus not obscured (2.4.11) | Forward `Tab` from the top and `Shift+Tab` from the bottom, at all 5 widths, JS on and off, 700 px viewport: **0** focused elements under the pinned header or below the viewport. | PASS |
| Targets (2.5.8) | **0** links or buttons in `main` or the footer are under 44 px. New ones: services links 44 px tall (59.6 when wrapped at 320), relay links 44 px, email link 44–64.5 px, profile links 135–152 × 44 px, card 1 link 238 × 59.6 at 320 and 44 px tall elsewhere. | PASS |
| Anchor landing | `Enter` on every `#…` link, starting from `scrollY` 0 and from 1500, at all 5 widths, JS on and off, 700 px viewport. **Every target lands at 79.5–80.4 px**, including the new `#services`, `#how-built` and **`#contact`**, which landed at 221–267 px in wave 2a. `#top` and `#main` at 1024 and up still land at 64 px at `scrollY` 0, as before (wave 2a0 N1). Taller viewports: see N4. | PASS |
| No-JS | Full-page screenshots with JS off are **byte-identical** to JS on at all 5 widths (SHA-1: 320 `e1c766d004aa`, 375 `fdef629e6550`, 768 `bd85c17e54df`, 1024 `0d3928998010`, 1440 `6f064ae9dd26`). With JS off, 0 `.js` resources load. All 23 `[data-reveal]` elements compute to `opacity: 1`, `visibility: visible`, `transform: none`. The relay has no `data-relay` attribute, so it is lit. The copy button stays hidden. The email address is visible and selectable, and the mailto is a plain link. | PASS |
| Reduced motion | Under `reduce`, **0** elements on the page have a transition or animation. Under `no-preference`, only the existing hover transitions on `.button` and `.card` apply (24 elements, including the new service cards and links). Nothing in the relay animates in either mode (`transition` and `animation` are none on `.relay` and all of its descendants). | PASS |

## Contrast (WCAG 2.2 AA, pixel-measured)

Method: the text of each element was made transparent through the CSSOM, the viewport was captured, and the **brightest** background pixel inside the element's box was taken as the worst case. Text color comes from the computed style. Measured at 320 and 1440. The results were the same at both widths.

| New pair | Foreground | Background (worst pixel) | Ratio | Required | Result |
|---|---|---|---|---|---|
| Relay gate "Gate: Nvard" / "Next: 3 parallel reviews", signal, 13 px (≥ 64em) / 16 px | `#4FD8EB` | surface `(18,21,28)` | **10.75** | 4.5 | PASS (matches the CSS comment, 10.74) |
| Relay phase number, accent, 600 weight, 13–16 px | `#9D8CFF` | surface | 6.64 | 4.5 | PASS |
| Relay phase name and agent names, text, 13–16 px | `#F2F4F8` | surface | 16.59 | 4.5 | PASS |
| Relay node border, lit state (UI, non-text) | `#9D8CFF` | surface | 6.64 | 3 | PASS |
| Relay node border, `idle` state (only used by P4-24) | `#3A4150` (border-strong) | surface | 1.78 | n/a while static | Info for P4-24 (see N3) |
| Relay intro paragraph | text | surface | 16.59 | 4.5 | PASS |
| Service card offer, h4, bullets | text | surface-2 `(26,30,39)` | 15.15 | 4.5 | PASS |
| Contact email link, accent, 20–28 px, underlined | `#9D8CFF` | bg `(11,13,18)` | **7.06** | 4.5 | PASS |
| Contact sentence | text | bg | 17.65 | 4.5 | PASS |
| Profile links: text / ghost border / icon (`currentColor`) | text / muted / text | bg | 17.65 / 9.02 / 17.65 | 4.5 / 3 / 3 | PASS |
| Copy status (muted, empty for now) | `#A9B1C1` | bg | 9.02 | 4.5 | PASS (matches the CSS comment) |
| Primary and ghost buttons in service cards | as in wave 2a | | 7.06 / 15.15 | 4.5 | PASS |

## Test matrix per task

### P4-16 Work with me

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Structure | Label "06 Work with me", `h2` "Work with me". 2 `article.service-card`s with `h3`s "AI SDLC implementation for companies" and "Websites and applications for businesses". `<!-- evidence: E31 -->` after each card. | PASS |
| AC2 | Card contents | Each card has one sentence starting "I help …", then an `h4` "What you get", then a `ul` with exactly **3** `li` (6 in total), then "Email me about a project" → `mailto:…?subject=Portfolio%20inquiry%20(project)`. | PASS |
| AC3 | Proof links, no claims (layout view) | AI SDLC card → `#how-built` (lands at 80 px); websites card → `#projects` (lands at 80 px). The region has no digits, prices, "guarantee" or client names (grep). Full wording audit: Code Review. | PASS |
| AC4 | Not framed as past jobs | Present-tense offers ("I help …"). The wording check belongs to Code Review. | PASS (layout view) |
| AC5 | Columns and targets | Columns: one 288 / 343 / 706 px column at 320, 375 and 767. Two columns of 343 + 343 at 768, 468 + 468 at 1024, 532 + 532 at 1440. Equal card heights from 768 (712 / 712, 584 / 584, 563 / 563). Every link is 44 px tall or more. | PASS |
| AC6 | `data-reveal` | On `header.section__header` and on both cards. Visible with JS off. | PASS |
| AC7 | Wording approval | | **Pending Nvard** (Sprint 2 review) |

### P4-17 How this site was built (static relay)

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Label, h2, intro | "07 How this site was built", `h2`, then a 2-sentence intro ("…built in Claude Code by a team of 10 AI agents…", "Nvard approves every phase gate…"). | PASS |
| AC2 | `ol.relay[data-js="relay"]` | 8 `li.relay__node` in the required order, from 0 Discovery to 7 Report. Node 5 holds 3 `relay__agent` lines. Phase number, phase name and agent(s) are text. | PASS |
| AC3 | Gates and names | Nodes 0–3, 5, 6 and 7 show "Gate: Nvard". Node 4 shows "Next: 3 parallel reviews". All 10 agent names match architecture §3.3 exactly. | PASS |
| AC4 | JS off and reduced motion | No `data-relay` attribute in either case. Border `rgb(157,140,255)` (accent) on every node and connector, so it is the lit state. Screenshots with JS off are identical to JS on. The relay has no motion under `reduce`. | PASS |
| AC5 | Layout | One column (vertical rail) at 320–1023. `repeat(8, 1fr)` at 1024 (8 × 109.5 px) and 1440 (8 × 125.5 px). No page scroll at 320 or at 1024, and nothing overflows inside a node. Connectors: `::before`, 2 × 12 px vertical below 64em, 12 × 2 px horizontal from 64em. They are not in the accessibility tree. | PASS |
| AC6 | Screen reader | An 8-item list. Each item reads as phase, agent(s), gate. No glyphs. | PASS |
| AC7 | Links | "View the repository on GitHub" → `…/nvardbaghdasaryan.github.io`; "See the full task log" → the exact URL in the AC. Both 44 px. They were not opened (no outside services). They 404 until the repo rename (P4-36, accepted), so they are marked "pending rename". | PASS (pending rename) |
| AC8 | States, no motion | `[data-relay=idle]` sets border-strong on nodes, and the connectors follow through `border: inherit`. `run`, `done` and no attribute all show the lit accent state. The `relay` block has no `transition` and no `@keyframes`. | PASS |
| AC10 | ≤ 700 B | `relay` +696 B, `how-built` 0 B | PASS |
| AC9 | Intro approval | | **Pending Nvard** |

### P4-19 Contact

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Structure | Label "08 Contact", `h2` "Let's talk" (section title size, the same as the other h2s), one sentence, and the address as the visible text of `<a class="contact__email" href="mailto:…?subject=Portfolio%20inquiry">`. Font size 20 px at 320, up to 28 px at 1440. | PASS |
| AC2 | Copy button markup and reserved space | `button[type=button][data-js=copy-email][hidden]` "Copy email" (it also has `button button--ghost`, an accepted deviation), then an empty `p[role=status].copy-email__status`. The space is reserved: 0 px shift when the button is shown, and 0 px shift for short status messages (see Cross-cutting). | PASS |
| AC3 | Profile links | LinkedIn → the brief §8 URL; GitHub → `https://github.com/nvardbaghdasaryan`. Both have visible text and an SVG with `aria-hidden="true"` and `focusable="false"`. No `target`. | PASS |
| AC4 | No phone, no form | grep: 0 `tel:`, 0 `+374`, 0 `<form>`/`<input>`. The guard script's phone checks pass. The address is plain text, not obfuscated. | PASS |
| AC5 | JS off | The address is visible and selectable, and the mailto is a plain `href`. The button is not shown (`visibility: hidden`), cannot be focused, and is not in the accessibility tree. | PASS |
| AC6 | Targets, 320 px | Email link 288 × 64.5 at 320 (wraps as ".c / om", accepted), 320 × 44 at 375, 44 px tall from 768. LinkedIn 147.5 × 44 and GitHub 135.6 × 44. The copy button box is 136 × 44 or larger. No horizontal scroll at 320. | PASS |
| AC7 | Copy approval | | **Pending Nvard** |

### P4-27 SEO head

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | `slot:icons-social` order and values | The DOM head order matches §10.1: 6 stylesheets → `icon favicon.ico 32x32` → `icon favicon.svg image/svg+xml` → `apple-touch-icon` → `og:type` website → `og:site_name` "Nvard Baghdasaryan" → `og:title` (equal to `document.title`) → `og:description` (equal to the meta description) → `og:url` `https://nvardbaghdasaryan.github.io/` → `twitter:card` `summary_large_image` → module script → JSON-LD. All 3 icon files exist and return 200. The `og:image`, `og:image:alt`, `og:image:width`, `og:image:height` and `twitter:image` tags are left out until P4-29 (PM accepted). | PASS (partial by design, accepted) |
| AC2 | JSON-LD, checked by hand | One `script[type="application/ld+json"]`. `JSON.parse` succeeds in Chrome. `@context` `https://schema.org`, `@type` Person. Its keys are `name`, `jobTitle`, `email` (`mailto:` + the brief §8 address), `url`, `sameAs` (the brief §8 LinkedIn URL and the GitHub profile), and `address` (a PostalAddress with `addressLocality` "Yerevan" and `addressCountry` "AM"). These are exactly the keys and values in §10.2. All of them are valid schema.org properties of Person or PostalAddress, and `addressCountry` uses an ISO 3166-1 alpha-2 code. **No `telephone`, no `worksFor`.** No CSP violation (data block). The Schema.org validator was not run (not approved). | PASS (validated by hand) |
| AC3 | `robots.txt` | Served with status 200. Exactly `User-agent: *`, `Allow: /`, `Sitemap: https://nvardbaghdasaryan.github.io/sitemap.xml`, ASCII, with a final newline. | PASS |
| AC4 | `sitemap.xml` | Parses as XML (Python `xml.etree`). Root `urlset` in the 0.9 sitemap namespace, one `<url>` with `<loc>` `https://nvardbaghdasaryan.github.io/` and `<lastmod>` `2026-12-21`, which matches `YYYY-MM-DD`. | PASS |
| AC5 | Absolute URLs | All absolute URLs in `index.html` start with `https://nvardbaghdasaryan.github.io/`, `https://github.com/nvardbaghdasaryan`, `https://www.linkedin.com/in/nvard-baghdasaryan` (brief §8, which the AC implicitly allows for `sameAs`) or `https://schema.org` (`@context`). 0 `nanchik`. The only `http://` strings are XML namespace identifiers (sitemap `xmlns`, SVG `xmlns`) and the OFL licence text. The guard script exempts all of these by design. | PASS |
| AC6 | Lighthouse SEO ≥ 95 | **Not run (not approved).** Checked by hand against the Lighthouse SEO audit items: page returns 200; `<title>` and meta description present; viewport meta present; `lang="en"`; `robots.txt` valid with nothing blocked; links have descriptive text and real `href`s; no images without `alt` (the page has no `<img>`); smallest font 13 px; tap targets 44 px or more; canonical present. The canonical points to the production URL, so it may be flagged until release (as the AC expects). | Not run. Manual equivalent passes. A real score needs Nvard's approval of Lighthouse. |

### P4-40 ACIP repo link

| AC | Test | Measured | Result |
|---|---|---|---|
| AC1 | Note swapped for link | `p.project-card__muted` "Private repository…" is gone. In its place is `p.project-card__links` > `a.button.button--ghost` "View the code on GitHub". | PASS |
| AC2 | URL and behavior | The `href` is exactly `https://github.com/nvardbaghdasaryan/agentic-career-intelligence-platform`, with no query string and no `target`. It is a plain link, so it works with JS off. The URL was not opened (no outside services). | PASS |
| AC3 | "private" gone | 0 matches for "private" (case-insensitive) in card 1. The intro reads "A set of Claude skills and agents that I built for my own job search." | PASS |
| AC4 | Card 1 diff | The diff against `main` shows exactly 2 changed lines in card 1: the intro sentence and the note-to-link swap. | PASS |
| AC5 | Evidence comment, plugin names | `<!-- evidence: E32 -->` is still after card 1. 0 matches for either plugin name. | PASS |
| AC6 | Target, focus, order | 238 × 59.6 at 320, 44 px tall from 375. The focus ring is visible. It is the first Tab stop in `projects`, before card 2's links. | PASS |
| AC7 | Equal height, link rows | Equal heights from 768 (757.5 / 757.5, 647.7 / 647.7, 562.6 / 562.6). **The link rows do not line up**: card 2's row is 148 px higher at 768, 173 px at 1024 and 85 px at 1440. The PM accepted this and moved it to Sprint 3 (P4-30). At 320 nothing overflows and the label wraps cleanly. | PARTIAL (accepted, not a FAIL) |
| AC8 | 0 B CSS | No CSS change for this task. It reuses `.project-card__links`. | PASS |
| AC9 | Nothing else changes | The diff for region `projects` touches only card 1. | PASS |
| AC10 | Wording approval | | **Pending Nvard** |

## Defects

None.

## Notes (no action needed for this wave)

- **N1 (P4-16, cosmetic).** At 768 px and wider, the two service cards are equal height, but their link rows do not line up. The AI SDLC card's "Email me about a project" sits 54 px lower than the websites card's at 768 (see `shots/services-768.png`). The AC does not require alignment. It is the same pattern as P4-40 AC7. The planned P4-30 fix (flex column with an auto margin on the link row) could cover `.service-card` too if it targets `.card`.
- **N2 (P4-17, cosmetic).** At 1024 px (109.5 px columns, 13 px text), the phase number moves to its own line in nodes 1 "Architecture" and 2 "Requirements", because the bold name does not fit beside it. In node 5, the three parallel agents wrap over 5 lines and are hard to tell apart as separate names (see `shots/howbuilt-1024.png`). At 1440 only "Security Reviewer" and "QA & Accessibility" wrap. Everything stays readable, and screen readers get the separate lines. P4-24 or P4-30 could add a small gap between `.relay__agent` lines.
- **N3 (for P4-24).** The `idle` border (`--color-border-strong`) measures 1.78:1 on the surface. This is fine for a transient "not yet lit" state during the animation. The final state must stay the lit accent state (6.64:1), and the idle state must never be the end state under reduced motion.
- **N4 (wave 2a item N2, `#contact` landing).** This is now resolved for the usual case: `#contact` lands at 80 px at every width when the viewport is up to about 815 px tall. Taller viewports run out of page below Contact. A direct load of `#contact` lands at 146 px at 320 × 900 and at 165 px at 1440 × 900. The `h2` stays fully visible under the header in both cases, and nothing is obscured. This is not a WCAG issue. A pixel-exact 80 px landing on tall screens would need extra space below Contact. I do not recommend that.

## Cleanup

- Servers on 8861 and 8862 stopped, and every headless Chrome closed. No listeners remain on those ports.
- Frozen copies and scripts stay in `/private/tmp/claude-501/s/410462753836/scratchpad/qa-2b/`.
