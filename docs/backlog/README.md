# Backlog: Nvard Baghdasaryan Portfolio (v1)

| Field | Value |
|---|---|
| Phase | 2 Requirements (task P2-01) |
| Owner (agent) | Business Analyst |
| Approver | Nvard Baghdasaryan |
| Status | IN REVIEW, awaiting the Phase 2 gate |
| Date | 2026-12-19 |
| Inputs | `CLAUDE.md`; `docs/product-brief.md` (APPROVED); `docs/architecture.md` incl. "Gate outcome (2026-12-19)" (APPROVED); ADRs 0001–0007; `private/cv-evidence.md` (cited by ID only) |

Build task IDs use `P4-nn` because they are built in Phase 4. Contact values are not repeated here: `<EMAIL>` and the LinkedIn URL mean the approved values in product-brief.md §8.

---

## 1. Index

| ID | Title | Epic | Priority | Size | Depends on | Status |
|---|---|---|---|---|---|---|
| [P4-01](P4-01-document-shell.md) | Document shell, `site/` scaffold, file-ownership regions | E1 Foundation | Must | M | none | TODO |
| [P4-02](P4-02-design-tokens.md) | Design tokens (palette A) | E1 Foundation | Must | S | P4-01 | TODO |
| [P4-03](P4-03-self-hosted-fonts.md) | Self-hosted fonts and license | E1 Foundation | Must | S | P4-01 | TODO |
| [P4-04](P4-04-base-styles.md) | Base styles: font-face, reset, typography, focus, skip link | E1 Foundation | Must | M | P4-02, P4-03 | TODO |
| [P4-05](P4-05-layout-primitives.md) | Layout primitives: container, section, grid | E1 Foundation | Must | S | P4-02 | TODO |
| [P4-06](P4-06-shared-components.md) | Shared components: button, card, chip | E1 Foundation | Must | S | P4-02 | TODO |
| [P4-07](P4-07-site-header-nav.md) | Site header and primary nav (no-JS baseline) | E1 Foundation | Must | M | P4-04, P4-05, P4-06 | TODO |
| [P4-08](P4-08-footer.md) | Footer | E1 Foundation | Must | S | P4-05 | TODO |
| [P4-09](P4-09-hero.md) | Hero: headline, CTAs, NB monogram, grid motif | E2 Content | Must | M | P4-04, P4-05, P4-06 | TODO |
| [P4-10](P4-10-about.md) | About with fact list | E2 Content | Must | S | P4-04, P4-05 | TODO |
| [P4-11](P4-11-expertise.md) | Expertise: three skill cards | E2 Content | Must | S | P4-05, P4-06 | TODO |
| [P4-12](P4-12-experience-timeline.md) | Experience timeline (6 roles) and education | E2 Content | Must | L | P4-04, P4-05 | TODO |
| [P4-13](P4-13-projects.md) | Projects: Career Intelligence Platform + this site | E2 Content | Must | M | P4-05, P4-06 | TODO |
| [P4-14](P4-14-ai-automation.md) | AI & Automation (tools used, skills gained) | E2 Content | Must | M | P4-05, P4-06 | TODO |
| [P4-15](P4-15-course-details.md) | Course name, provider, date | E2 Content | Must | S | P4-14 | CANCELLED (D5) |
| [P4-16](P4-16-services.md) | Work with me (Services) | E2 Content | Should | M | P4-05, P4-06 | TODO |
| [P4-17](P4-17-how-built-relay.md) | How built: intro, static Agent Relay, repo links | E2 Content | Must | M | P4-04, P4-05 | TODO |
| [P4-18](P4-18-build-stats.md) | How built: build stats block | E2 Content | Must | S | P4-17 | TODO |
| [P4-19](P4-19-contact.md) | Contact | E2 Content | Must | S | P4-04, P4-05, P4-06 | TODO |
| [P4-20](P4-20-js-skeleton.md) | JS module skeleton and `main.js` | E3 Interactivity | Must | S | P4-01 | TODO |
| [P4-21](P4-21-mobile-menu.md) | Mobile menu (`nav.js`) | E3 Interactivity | Should | M | P4-07, P4-20 | TODO |
| [P4-22](P4-22-active-nav.md) | Active section highlight | E3 Interactivity | Could | S | P4-07, P4-20 | TODO |
| [P4-23](P4-23-scroll-reveal.md) | Scroll reveal | E3 Interactivity | Could | S | P4-20, P4-11 | TODO |
| [P4-24](P4-24-agent-relay-animation.md) | Agent Relay signature animation | E3 Interactivity | Should | M | P4-17, P4-20 | TODO |
| [P4-25](P4-25-copy-email.md) | Copy email button | E3 Interactivity | Should | S | P4-19, P4-20 | TODO |
| [P4-26](P4-26-scroll-progress.md) | CSS scroll progress + smooth scroll | E3 Interactivity | Could | S | P4-07 | TODO |
| [P4-27](P4-27-seo-head.md) | SEO/social head, JSON-LD, robots, sitemap | E4 Quality & SEO | Must | S | P4-01, P4-28 | TODO |
| [P4-28](P4-28-favicon-set.md) | Favicon set | E4 Quality & SEO | Must | S | none | TODO |
| [P4-29](P4-29-og-image.md) | Open Graph share image | E4 Quality & SEO | Should | M | none (merge with/after P4-27) | TODO |
| [P4-30](P4-30-accessibility-pass.md) | Accessibility hardening pass | E4 Quality & SEO | Must | M | all built sections + E3 | TODO |
| [P4-31](P4-31-responsive-pass.md) | Responsive and cross-browser pass | E4 Quality & SEO | Must | M | P4-30 | TODO |
| [P4-32](P4-32-performance-pass.md) | Performance and budget pass | E4 Quality & SEO | Must | S | P4-31, P4-27, P4-28 | TODO |
| [P4-33](P4-33-claim-audit.md) | Content integrity and privacy audit | E4 Quality & SEO | Must | S | all content tasks | TODO |
| [P4-34](P4-34-pr-checks-workflow.md) | PR guard workflow (`checks.yml`) | E5 CI/CD | Must | S | none | TODO |
| [P4-35](P4-35-pages-deploy-workflow.md) | Pages deploy workflow + repo settings | E5 CI/CD | Must | S | P4-34 | TODO |
| [P4-36](P4-36-release-rename.md) | Release checklist incl. account + repo rename | E5 CI/CD | Must | M | all Must; P4-35; **DEP-2** | TODO (BLOCKED) |

## 2. Totals

| Epic | Tasks | Must | Should | Could | S | M | L |
|---|---|---|---|---|---|---|---|
| E1 Foundation | 8 | 8 | 0 | 0 | 5 | 3 | 0 |
| E2 Content sections | 11 | 10 | 1 | 0 | 5 | 5 | 1 |
| E3 Interactivity | 7 | 1 | 3 | 3 | 5 | 2 | 0 |
| E4 Quality & SEO | 7 | 6 | 1 | 0 | 4 | 3 | 0 |
| E5 CI/CD | 3 | 3 | 0 | 0 | 2 | 1 | 0 |
| **Total** | **36** | **28** | **5** | **3** | **21** | **14** | **1** |

MoSCoW follows product-brief.md §5. Enhancements are not listed in the brief's scope table, so they are ranked by value: the JS skeleton is Must (all enhancements need it); the relay animation, mobile menu and copy-email are Should (the content they enhance works without them); active nav, reveal and the progress bar are Could. Brief "Could" items (CV PDF, light theme) are not decomposed (architecture.md §2 reserves but excludes the CV PDF in v1).

## 3. Global acceptance criteria (apply to every task; reviewers check them in addition to each task's ACs)

- GA1 No raw hex, pixel sizes or durations outside `tokens.css` (images such as SVG favicons excepted); media queries use `em`.
- GA2 No `style="…"` attributes, no inline executable `<script>`, no `innerHTML`, no `target="_blank"` (architecture.md §5.3, §6.1, §10.3).
- GA3 No phone number, no `tel:`, nothing from `private/` other than evidence IDs in comments; `checks.yml` passes.
- GA4 Every career claim is followed by `<!-- evidence: E.. -->`; the brief §6 ownership boundaries are respected.
- GA5 All content is readable and all links work with JS disabled.
- GA6 All transitions/animations/`scroll-behavior` live in `motion.css` inside `@media (prefers-reduced-motion: no-preference)`; only opacity/transform (plus color/background/box-shadow for states) animate.
- GA7 No horizontal page scroll at 320, 375, 768, 1024, 1280, 1440, 1920 px.
- GA8 Keyboard operable, visible focus, targets ≥ 44×44 px (prose links exempt), contrast per architecture.md §4.2.
- GA9 Zero console errors and zero CSP violations; W3C Nu validator: zero errors.
- GA10 The task edits only its own region/block (ownership map in P4-01 Notes). Branch `feature/<TASK-ID>-<slug>`, PR to `main`.

## 4. Avoiding file conflicts

`index.html` and the CSS files are shared by many tasks (one HTML file is an architectural choice, AT-2). P4-01 therefore creates the whole skeleton up front with **owner-labelled regions** (`<!-- region:about (P4-10) -->`) in the HTML and **owner-labelled blocks** in each CSS file, separated by blank lines. Every later task writes only inside its own region/block, so content tasks can be developed in parallel. The PM should still **merge PRs that touch the same file one at a time**, rebasing each on `main` first. JS modules, fonts, icons and workflows are separate files, so they never conflict. The QA passes P4-30 to P4-32 touch many files and run when no other build PR is open.

## 5. Can start immediately (no dependencies)

| Task | Agent | Note |
|---|---|---|
| P4-01 Document shell | Coding Agent | On the critical path; start first |
| P4-34 PR guard workflow | CI/CD Integration Agent | Merge early so it guards all later PRs |
| P4-28 Favicon set | Coding Agent | Values are fixed in architecture.md §4.8 |
| P4-29 OG image (Should) | Coding Agent | Design source only; merge with/after P4-27 |

Next wave as soon as P4-01 merges: P4-02, P4-03, P4-20 (and P4-35 once P4-34 is in). After P4-02: P4-05, P4-06; after P4-02 + P4-03: P4-04. Then all of E2 can be developed in parallel.

Critical path: P4-01 → P4-02 → P4-04 → P4-17 → P4-24 → P4-30 → P4-31 → P4-32 → P4-36.

## 6. Blocked tasks

| Task | Blocker | Owner | Impact if late |
|---|---|---|---|
| P4-36 Release + rename | DEP-2: Nvard renames account `nanchik` → `nvardbaghdasaryan` and repo → `nvardbaghdasaryan.github.io` (D2/G3, RAID D5) | Nvard | High: no final URL; absolute links stay "pending rename" |

Soft dependencies (not blocking, defaults in place): O3 plugin names (P4-13, default: omit), O4 availability (P4-10/P4-19, default: omit), O2 Make.com work (P4-14, default: no named projects). P4-28/P4-29 need a way to export PNG/ICO without npm; if no tool is available, Nvard may be asked to export them.

## 7. Decisions for Nvard at the Phase 2 gate

| # | Decision | Options | Recommendation |
|---|---|---|---|
| B1 | Microsoft bullets (architecture caps at 4; evidence has 5) | (a) E1 scope, E2 ranking-signal rollout, E4 intake + 95% closure, E5 Copilot agents; (b) swap E2 for E3 (quality reporting, "7.5 against the defined threshold") | (a): E3's score has no stated scale and reads unclear to outsiders; E5 is the strongest AI proof |
| B2 | Plugin names on the Projects card (brief O3) | Show `cv-jd-fit-analyzer` / `evidence-based-cv-tailor`, or describe the components without names | Describe without names (repo is private, names add little for visitors) |
| B3 | Brief "Could" items (downloadable CV PDF, light theme) | Defer past v1, or add tasks now | Defer: not in the architecture; keeps v1 focused |

Reminders (not decisions): course details are no longer needed (D5 resolved: skills only, P4-15 cancelled); the account and repo rename (DEP-2) must happen before Release.

## 8. Notes for the Architect and PM (found while decomposing)

1. **Reduced motion vs the progress bar:** architecture.md §4.7 says nothing moves under reduce, while ADR 0007 keeps the scroll progress bar under reduce. P4-26 defaults to §4.7 (bar hidden under reduce). The Architect should confirm.
2. **Relay node 4 gate marker:** CLAUDE.md §2 has one gate for "4–5 Build + Verify", but the relay shows Build and Verify as separate nodes. P4-17 defaults node 4 to "Next: 3 parallel reviews" and gives every other node "Gate: Nvard". The Architect should confirm.
3. **Hero evidence:** the approved sub-line mentions fintech, so the hero also cites E6 (and E32 for "built with AI agents"), beyond the E0/E1/E5/E33 listed in architecture.md §3.1.
4. **Monogram location:** architecture.md places the NB monogram in the Hero, not About; the backlog follows the architecture (P4-09).
5. **Meta description:** finalized in P4-01 AC8 without "built with Claude Code" (E32 does not state the tool), at 150 characters.
6. **Skills vs tools:** E29 skills (n8n, RAG, vector DBs, GPT/Gemini APIs) appear only under "Skills I've gained", never as tools in Expertise (P4-11 AC4).

### Gate outcome (2026-12-19, approved by Nvard)

| # | Choice |
|---|---|
| B1 | (a): show E1, E2, E4, E5; drop E3's "7.5" score |
| B2 | Describe components without plugin names |
| B3 | Defer the CV PDF and light theme to v1.1 (no tasks in v1) |
| Architecture clarifications | Accepted the BA defaults: progress bar hidden under reduced motion; relay node 4 = "3 parallel reviews"; hero cites E6 + E32; monogram stays in Hero |
| D5 (post-gate, Nvard) | AI & Automation shows the skills gained only, with no course details. P4-15 is cancelled: **35 active tasks** (27 Must). No task is blocked except P4-36 (rename). |
