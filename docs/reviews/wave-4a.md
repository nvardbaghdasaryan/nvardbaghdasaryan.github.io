# Code Review: wave-4a (P4-42, P4-43)

Reviewer: Code Reviewer agent · Date: 2026-12-22 · Branch `feature/wave-4a` vs `main` (commits b952b9e..32e7db9)
Source of ACs: Nvard's direct change requests of 2026-12-22 (task-log, product-brief D11, ADR 0008 amendment). No backlog files.

| Task | Verdict |
|------|---------|
| P4-42 Hero, About, Experience, Projects | **FAIL** (1 major: M1) |
| P4-43 Education & Certifications, Contact | **PASS** (minors only) |

Checks run: `bash .github/scripts/pr-checks.sh .` → PASS (6/6). HTML tag-balance and duplicate-id parse → clean. Grep in `site/` for `copy-email`, `copyEmail`, `.monogram`, `--monogram-*`, `--node-*`, `hero__sub`, `contact__email`, `experience__edu`, `project-card__muted` → no matches outside one `og:image:alt` string (m6). Headless Chrome (local server on 127.0.0.1, now stopped): scroll-driven branch active at 1440 and 500 px. At scroll 0, `.hero__title` and `.hero__ctas` have opacity 0, `.hero__hello` and the cue are visible. Measured sizes: CSS total **33,565 B**, JS total **5,680 B**.

---

## P4-42: FAIL

| AC | Status | Evidence |
|----|--------|----------|
| AC1 Hero | MET | `index.html:95` "Hello, I’m"; `:96-99` h1 unchanged; subline gone; `:101-104` "View my work" `button--primary` → `#projects`, then "Email me" `button--ghost` mailto. Monogram HTML, `block:monogram` (components.css) and the 4.8 token group (tokens.css) removed. Centred: `sections.css:6-12,49-53` (grid, `text-align: center`, `justify-content: center`) |
| AC2 Hero motion | MET | `motion.css:75-97` block `hero-motion`. Everything sits inside `@media (prefers-reduced-motion: no-preference)`. The pin and the scroll-in sit inside `@supports (animation-timeline: scroll())` (`:83-94`). Fallback = load entrance `reveal` with 120/300 ms stagger (`:77-80`). Reduced motion: no rule applies, so the hero is static and the cue stays `display: none` (`sections.css:44-46`). Focus: `.hero .hero__ctas:focus-within { animation: none }` (0,3,0) beats the (0,2,0) scroll rules, so a focused CTA is never invisible. JS-off: pure CSS, same behaviour as JS-on, all content reachable by scrolling. Specificity of the cascade checked: shorthand at `:86` sets the timeline after the shorthand, and the ranges at `:87-88,90` override at equal specificity, later in source order |
| AC3 About | MET | `index.html:115` "About me"; `:119-130` matches Nvard's text (with the 2026-12-22 revision of paragraphs 1–3) word for word. Curly U+2019 apostrophes and U+201C/U+201D quotes throughout; only straight `'` in the file is in the CSP meta. Valid markup. Facts agree with evidence: E0 (8+ years), E1/E2 (Bing answer-ranking, 50+ teams, 100+ answers, "supporting"), E6/E8 (monolith → microservices, 40+ partner integrations), E5 (Copilot agents), E20/E24 (data analytics), E30 (10-agent SDLC), E32 (career platform). `dl.facts` kept (`:132-142`). Evidence comment incomplete (m7) |
| AC4 Experience | MET | `index.html:212-243` Microsoft + IDT visible; `:244-292` `<details class="more">` with `<summary>` "Explore more" and `<ol start="3">` holding the other four roles. Native: works with JS off and by keyboard (summary is focusable, Enter/Space toggles). Marker hidden in both engines (`sections.css:87-94`), +/− state glyph (`:96-102`). Education no longer in Experience |
| AC5 Projects | **PARTIAL** | Structure MET: `index.html:306-316,331-338` window previews `aria-hidden="true"`; titles, descriptions, `ul.tag-list` mono tags, "View on GitHub ↗" with ↗ `aria-hidden`; URLs `.../agentic-career-intelligence-platform` (E32, D10) and `.../nvardbaghdasaryan.github.io` (same as the existing `#how-built` links); portfolio card also links `#how-built` (`:349`). The agent file list at `:335` matches `.claude/agents/` exactly (10 files). **Content: NOT MET**, see M1 |

### Findings for P4-42

- **[major] M1: plugin names shown on the site, against B2.** `index.html:312-313` print the two plugin identifiers that product-brief O3 lists. B2 (Phase 2 gate, task-log line 25), O3 ("CLOSED (B2: plugin names not shown)") and D10 ("E32 facts unchanged: … no plugin names (B2)") all forbid this. Nvard's 2026-12-22 requests do not lift B2. The text is visible on screen, so `aria-hidden` does not change this. Nothing is invented (E32 backs every phrase in the mock, including eligibility, evidence score, claim audit, ATS keywords, the apply/investigate/skip verdict and vacancy-as-data), but it breaks an approved publication boundary. **Required fix:** replace the identifiers with the plain component names the brief allows (§6 row E32: "job finder", "CV–JD fit analyzer", "evidence-based CV tailor"), e.g. `✓ fit analyzer` / `✓ CV tailor`. Alternatively, Nvard records a decision (D12) that lifts B2 for this preview, and the PM logs it before merge.
- **[minor] m1: the hero no longer meets architecture IA principle 1** (`docs/architecture.md:163`: name, headline and "Email me" in the first screen, CTA above the fold). In the scroll-driven branch, the h1 and both CTAs are opacity 0 at scroll 0 (measured), so the first screen shows only "Hello, I’m" and the "Scroll" cue. Nvard asked for this effect, so it is not a defect. The Architect should record it as an amendment to §3 and §4 (hero row at `:197`), and QA should note the LCP effect (opacity-0 elements are not LCP candidates).
- **[minor] m2: static styling and layout live in `motion.css`.** The §5 table allows one exception (the relay lit look). `motion.css:84-85,90-91` add the hero pin layout (`min-block-size`, `position: sticky`, grid) and the cue's whole presentation (position, colour, font, tracking, uppercase). It is defensible, because they only make sense with the timeline. Record it as a second accepted exception in §5, or move the cue presentation into `sections.css` and keep only `display: block` plus the animation in `motion.css`. The 300-character one-line rule at `:90` is also hard to read.
- **[minor] m3: raw values against the tokens rule** (§4 "never … raw pixel sizes or raw durations"): `motion.css:79-80` 120ms/300ms, `:92` `3rem`, `blur(8px)`; `sections.css:73` `2px` border; `components.css:337` 1.25em/2.5em, `:344` 18rem. Tokenize or record them as accepted literals (wave-2a precedent: n2).
- **[minor] m4: `.project-card__links` lost its row gap.** `components.css:281` changed `gap` to `column-gap` only. The same class is reused in `#how-built` (`index.html:533-536`, B9). At ≤ 500 px the two ghost buttons wrap with 0 px between rows (measured: 88 px = 2 × 44 px). Fix: `gap: var(--space-3) var(--space-5)`.
- **[minor] m5: new generic class names inside `block:project-card`.** `.window*` and `.tag-list` (`components.css:300-382`) are not prefixed and are not listed in the §5 file-ownership table. Add them to §5 (or give them their own block marker).
- **[minor] m7: the About evidence comment is incomplete.** `index.html:117` lists E0, E1, E2, E5, E6, E8, E20, E24, E30, E32, but paragraph 2 (enterprise IT transformation, process improvements, technology implementations) relies on E10/E14/E22. Add them.
- **[nit] n1:** `data-reveal` on the four timeline items inside the closed `<details>` (`index.html:247,258,269,280`) never animates. While the details is closed, their rects are zero at init, so reveal.js never marks them pending. Harmless; remove the attribute or leave it.
- **[nit] n2:** `.hero .hero__title` / `.hero .hero__ctas` add a `.hero` qualifier only to win source order against `.hero__inner > :not(.hero__hello)`. A one-line comment would help the next editor.
- **[nit] n3:** the About wording "working on the architectural transformation …" (`index.html:121`) is Nvard's own approved wording, so it is not a finding. It sits at the edge of the E6–E8 boundary (no architecture-design claim); "working on" stays within it.

---

## P4-43: PASS

| AC | Status | Evidence |
|----|--------|----------|
| AC1 Section 08 | MET | `index.html:542-587` `region:education`, label `08`, h2 "Education & Certifications", placed after `#how-built` (07) and before Contact (`:589`). Degrees `:553-562` match E28 (titles, schools, years). Removed from Experience |
| AC2 Certifications | MET | `:569-575` Claude Code 101 · Claude Academy · `<time datetime="2026-11-28">Nov 2026</time>` · https verify link identical to E35, accessible name "Verify the Claude Code 101 badge". `:576-581` Agentic AI · Ardy Academy · "Certificate of completion", no date, no link, no verification claim (E36). D11 present in brief. Emblems are inline SVG with `aria-hidden="true" focusable="false"`. Evidence comments E35/E36 present |
| AC3 Contact | MET | `:590-604` section 09: one `button--primary contact__cta` "Email me" (mailto), plus `ul.contact-links` with GitHub and LinkedIn logo links, `aria-label` "GitHub"/"LinkedIn", SVGs `aria-hidden`. Address text and copy button gone. `modules/copy-email.js` deleted; `main.js` import and loop entry removed; no reference left in `site/` |
| AC4 Budgets | MET | CSS 33,565 B ≤ 34,816 B cap (ADR 0008 amendment, architecture §3 and §8 updated). JS 5,680 B ≤ 15 KB cap (and under the 8 KB target). Requests: −1 (copy-email.js), no new assets |

### Findings for P4-43

- **[minor] m3 (shared):** raw values in the new blocks: `components.css:488-489` 1.75rem, `:497` 12rem, `:515` 7.5rem, `:550` 22px, `:555` 8px (SVG text, user units), `:556` `.08em` (duplicates `--tracking-label: 0.08em`, so use the token), `:567` `.04em`; `sections.css:140` `2px`, `:183` 18rem.
- **[minor] m6: the OG image still shows the NB monogram.** `index.html:39` `og:image:alt` describes the monogram, which is accurate for the current `og-image.png`, but the social preview now carries a brand element Nvard removed from the page. Ask Nvard whether the OG image should be regenerated. If it is, update the alt (also architecture `:763-768`).
- **[minor] m8: stale architecture references** (docs only, not blockers): `docs/architecture.md:107,123,197,243,258,271,315,378,410-444` (§4.8 monogram), `:461` (`.monogram`, `.copy-email` in the §5 table; `.cert`, `.window`, `.tag-list`, `.degree` missing), `:494` (copy-email row layout), `:525,540,642` (copy-email module), `:593-596,625` (monogram breakpoints), `:663,672` (byte table), `:815` (live region now none). The Architect should update these in one pass.
- **[nit] n4:** the recorded CSS total (33,541 B in architecture §8 note, ADR 0008 amendment and task-log) differs from the measured 33,565 B (+24 B, probably the later About commit). The headroom is 1,251 B, not 1,275 B. Correct the figure.
- **[nit] n5:** the contrast comment `components.css:564` "muted on surface-2 7.74:1" sits above `.cert__name`, but the muted colour is on `.cert__meta`. Move it. `.cert__name` uses the `font` shorthand, which resets `line-height` to `normal` (harmless here).
- **[nit] n6:** the verify link reuses `.project-card__link` outside its block (`index.html:573`), same pattern as B9. Either accept it or rename the class to a shared one. `.degrees`/`.degree` are component-like but live in `sections.css` (`:132-160`).
- **[nit] n7:** the section label says "08 Education" while the h2 says "Education & Certifications". Other sections repeat the title. The primary nav has no link to `#education` (reachable by scrolling only).
- **[nit] n8:** `components.css:491-492`: no blank line before `/* == /block:contact-links == */` and `/* == block:cert … */` (format consistency).

---

## Conventions, architecture, progressive enhancement (both tasks)

- Vanilla HTML/CSS/JS, no new dependencies, no build step. No inline `style`/`<script>`/handlers (pr-checks 3, 4, 6).
- Block and region markers are present and correctly named for every new or changed block: `block:hero-motion (P4-42)` in motion.css, `block:cert (P4-43)` in components.css, `block:education (P4-43)` in sections.css, `region:education (P4-43)` in index.html. Monogram and copy-email markers were removed along with their code.
- Dead CSS: none left from the removed features (checked `.monogram`, `.hero__sub`, `.hero__inner` columns, `.project-card__muted`, `.copy-email*`, `.contact__email`, `.experience__edu*`, tokens 4.8). `.hero__cue { display: none }` in sections.css is the intended default for the non-supporting and reduced-motion paths.
- JS-off: every section is readable. `<details>` is native. The hero animation is CSS-only. Contact no longer depends on JS at all.
- Content integrity: every career claim checked against E0–E36. Nothing is invented or inflated. One publication-boundary breach (M1).

## Required before merge
1. Fix M1 (or Nvard records a decision lifting B2), then re-review P4-42 only.
2. Recommended in the same pass (not blocking): m4 row gap, m7 evidence comment, the `.08em` → `--tracking-label` swap.
3. The Architect picks up m1, m2, m5, m8 and n4 as documentation updates.

---

## Re-review 2026-12-22: P4-42

Scope: the uncommitted working-tree fixes on `feature/wave-4a` (`git diff` against 32e7db9). P4-43 stays as reviewed above (PASS).

**Final verdict P4-42: PASS** (minors only)

| Item | Status | Evidence |
|------|--------|----------|
| M1 plugin names (B2) | FIXED | `index.html:312-313` now read "fit analyzer" and "CV tailor", which are the plain component names product-brief §6 (E32 row) allows. Grep for both plugin identifiers in `site/` → 0 matches. Mock text is still fully backed by E32 |
| AC5 Projects | MET | Content issue resolved; structure unchanged from the first review |
| m4 row gap | FIXED | `components.css:281` `gap: var(--space-3) var(--space-5)`, so wrapped buttons in `#how-built` get a row gap again |
| m7 evidence comment | FIXED | `index.html:117` adds E10, E14, E22 |
| m3 raw values | PARTLY FIXED | `components.css:556` uses `var(--tracking-label)`. The remaining literals were accepted by the PM as minor (unchanged) |
| m1, m2, m5, m8 docs | ADDRESSED | `docs/architecture.md` §8.3 amendment: records the hero first-screen change as Nvard's request, the `hero-motion` exception in motion.css, the removed classes and the new class owners. It supersedes the stale lines. The old lines stay in place for history, which is acceptable |
| m6 OG image | LOGGED | RAID I6, open for Nvard |
| QA D1 | OK | `sections.css:97,101` `content: "+" / ""` and `"−" / ""`: the glyph is now excluded from the summary's accessible name. In engines without alt-text support for `content`, the whole declaration is dropped and the toggle shows no glyph. The "Explore more" label and the native behaviour are unaffected (nit, acceptable) |

Checks: `bash .github/scripts/pr-checks.sh .` → PASS (6/6). CSS total 33,599 B ≤ 34,816 B cap (headroom 1,217 B). JS unchanged (5,680 B). No new findings.

Remaining open items, all minor/nit and accepted by the PM: the rest of m3 (raw literals), n1–n8.
