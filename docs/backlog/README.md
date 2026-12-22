# Backlog: Nvard Baghdasaryan Portfolio (v1)

| Field | Value |
|---|---|
| Phase | 2 Requirements (task P2-01) |
| Owner (agent) | Business Analyst |
| Approver | Nvard Baghdasaryan |
| Status | IN REVIEW, awaiting the Phase 2 gate |
| Date | 2026-12-19 |
| Inputs | `CLAUDE.md`; `docs/product-brief.md` (APPROVED); `docs/architecture.md` incl. "Gate outcome (2026-12-19)" (APPROVED); ADRs 0001–0007; `private/cv-evidence.md` (cited by ID only) |
| Amended | 2026-12-21, after the Sprint 1 review and the approved architecture amendments A1–A7 (ADR 0008): new task P4-39; dated amendment notes in existing specs (see §9). Later 2026-12-21, after the wave 2a reviews and Nvard's E32 decision: new task P4-40; notes on P4-09, P4-10, P4-13 (see §10). After the Sprint 2 review: new task P4-41; Lighthouse ACs replaced by manual checks in P4-23, P4-27, P4-30, P4-32, P4-36; notes on P4-11, P4-14 (see §11) |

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
| [P4-09](P4-09-hero.md) | Hero: headline, CTAs, NB monogram, grid motif | E2 Content | Must | M | P4-04, P4-05, P4-06, P4-39 (CSS) | TODO |
| [P4-10](P4-10-about.md) | About with fact list | E2 Content | Must | S | P4-04, P4-05, P4-39 (CSS) | TODO |
| [P4-11](P4-11-expertise.md) | Expertise: three skill cards | E2 Content | Must | S | P4-05, P4-06, P4-39 (CSS) | TODO |
| [P4-12](P4-12-experience-timeline.md) | Experience timeline (6 roles) and education | E2 Content | Must | L | P4-04, P4-05, P4-39 (CSS) | TODO |
| [P4-13](P4-13-projects.md) | Projects: Career Intelligence Platform + this site | E2 Content | Must | M | P4-05, P4-06, P4-39 (CSS) | TODO |
| [P4-14](P4-14-ai-automation.md) | AI & Automation (tools used, skills gained) | E2 Content | Must | M | P4-05, P4-06, P4-39 (CSS) | TODO |
| [P4-15](P4-15-course-details.md) | Course name, provider, date | E2 Content | Must | S | P4-14 | CANCELLED (D5) |
| [P4-16](P4-16-services.md) | Work with me (Services) | E2 Content | Should | M | P4-05, P4-06 | TODO |
| [P4-17](P4-17-how-built-relay.md) | How built: intro, static Agent Relay, repo links | E2 Content | Must | M | P4-04, P4-05 | TODO |
| [P4-18](P4-18-build-stats.md) | How built: build stats block | E2 Content | Must | S | P4-17 | TODO |
| [P4-19](P4-19-contact.md) | Contact | E2 Content | Must | S | P4-04, P4-05, P4-06 | TODO |
| [P4-20](P4-20-js-skeleton.md) | JS module skeleton and `main.js` | E3 Interactivity | Must | S | P4-01 | TODO |
| [P4-21](P4-21-mobile-menu.md) | Mobile menu (`nav.js`) and mobile header (§6.2.1) | E3 Interactivity | Should | L | P4-07, P4-20, P4-39 | TODO |
| [P4-22](P4-22-active-nav.md) | Active section highlight | E3 Interactivity | Could | S | P4-07, P4-20 | TODO |
| [P4-23](P4-23-scroll-reveal.md) | Scroll reveal | E3 Interactivity | Could | S | P4-20, P4-11 | TODO |
| [P4-24](P4-24-agent-relay-animation.md) | Agent Relay signature animation | E3 Interactivity | Should | M | P4-17, P4-20 | TODO |
| [P4-25](P4-25-copy-email.md) | Copy email button | E3 Interactivity | Should | S | P4-19, P4-20 | TODO |
| [P4-26](P4-26-scroll-progress.md) | CSS scroll progress + smooth scroll | E3 Interactivity | Could | S | P4-07, P4-39 | TODO |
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
| [P4-39](P4-39-sprint1-cleanup.md) | Sprint 1 CSS cleanup: §4.10 tokens, single scroll offset, chip border, comment trim (added 2026-12-21) | E1 Foundation | Must | M | P4-02, P4-04, P4-06, P4-07, P4-08 (all DONE) | TODO |
| [P4-40](P4-40-acip-repo-link.md) | Projects card 1: link the public Agentic Career Intelligence Platform repo, drop "private" (added 2026-12-21, wave 2b) | E2 Content | Must | S | P4-13 | TODO |
| [P4-41](P4-41-ai-tools.md) | Add n8n, Lovable, converge.ai, OpenCode to Expertise tools and AI "What I use" (added 2026-12-21, Sprint 3 wave 3a) | E2 Content | Must | S | P4-11, P4-14 (both DONE) | TODO |

## 2. Totals

| Epic | Tasks | Must | Should | Could | S | M | L |
|---|---|---|---|---|---|---|---|
| E1 Foundation | 9 | 9 | 0 | 0 | 5 | 4 | 0 |
| E2 Content sections | 13 | 12 | 1 | 0 | 7 | 5 | 1 |
| E3 Interactivity | 7 | 1 | 3 | 3 | 5 | 1 | 1 |
| E4 Quality & SEO | 7 | 6 | 1 | 0 | 4 | 3 | 0 |
| E5 CI/CD | 3 | 3 | 0 | 0 | 2 | 1 | 0 |
| **Total** | **39** | **31** | **5** | **3** | **23** | **14** | **2** |

Totals updated 2026-12-21: P4-39 added (E1, Must, M); P4-21 re-sized M → L (§6.2.1 scope). Later the same day: P4-40 added (E2, Must, S). After the Sprint 2 review: P4-41 added (E2, Must, S). P4-37 and P4-38 (Sprint 1 guard tasks) are not in this index or these totals; see `docs/task-log.md`.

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
- GA11 (added 2026-12-21, architecture A2–A4, applies after P4-39 merges) Targets use `var(--target-min)`, borders `var(--border-width)`, no raw numeric `z-index` outside `tokens.css`, no `scroll-margin` anywhere; CSS comments follow the §5.1 comment rule; QA reports each task's CSS byte delta against its §8.2 allowance.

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

**Sprint 2 start (added 2026-12-21).** P4-39 goes first in wave 2a and merges before any section task touches CSS. P4-09, P4-10, P4-11, P4-12, P4-13 and P4-14 depend on P4-39 for CSS (new tokens, chip border, single scroll offset, freed CSS bytes). Their HTML copy drafting can start in parallel, but their branches are cut from `main` after P4-39 merges. Later CSS tasks (P4-16 to P4-19, P4-21, P4-23, P4-24, P4-26) also build on P4-39; P4-21 and P4-26 list it explicitly because they edit the header. Updated critical path into Sprint 2: P4-39 → P4-12 (L) → … as above.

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

## 9. Amendments after the Sprint 1 review (2026-12-21)

Source: architecture.md "Amendments after Sprint 1 review (2026-12-21)" A1–A7, ADR 0008, and the gate line "Architecture amendments A1–A7 (post Sprint 1) | APPROVED | 2026-12-21" in `docs/task-log.md`. Superseded ACs are not deleted; each carries a dated "Amended 2026-12-21 (architecture A…)" note.

| Spec | Change | Architecture |
|---|---|---|
| P4-39 (new) | Tokens §4.10 + `--color-border-accent`; literals → tokens; single scroll offset; chip border; comment rule; CSS ≤ 22,522 B | A2, A3, A4, A5 |
| P4-04 | AC5 superseded (single `scroll-padding-top`, no `scroll-margin`); AC3/AC6 values now tokens | A3, A4 |
| P4-06 | AC4 extended with the decorative chip border; AC1/AC2 values now tokens | A4, A5 |
| P4-07 | AC1 (Contact outside the `ul`) and AC5 (row grid + edge fade) superseded, delivered by P4-21; AC3/AC7 note | A3, A4, A6 |
| P4-11 | Chips inside cards expect the border; no chip styling in the section block | A5 |
| P4-21 | Contact outside the list, two-row header with JS, panel max height + internal scroll (568×320), no-JS edge fade, header write access, AC7/AC8/M-07.1 re-test, no `innerHTML`, ≤ 450 B; re-sized L | A6 |
| P4-17 | New AC10: static relay CSS ≤ 700 B | A2 |
| P4-24 | AC9 CSS part: relay motion CSS ≤ 900 B (was ~2 KB) | A2 |
| P4-26 | AC5: 80 px landing from the single offset; AC6: bar inside the header, no `z-index` | A3, A4 |
| P4-30 | AC2: single-offset 2.4.11 check; AC4: `--target-min`; new AC10 edge fade, AC11 chip border | A3, A4, A5, A6 |
| P4-32 | AC2 CSS ≤ 28 KB (cap 30 KB); AC3 requests ≤ 16 (cap 18) | A1, A2 |
| P4-09–P4-14, P4-16–P4-19, P4-21, P4-23, P4-24, P4-26 | "CSS allowance: N B (architecture §8.2)" line in Notes | A2 |

## 10. Amendments after the wave 2a reviews and the E32 decision (2026-12-21)

Sources: `docs/task-log.md` lines for wave 2a (P4-09 QA D1, P4-13 code review M1, P4-10 PM decision) and the line "E32 | DECISION | Nvard" (repo made public). Superseded ACs are kept, each with a dated note.

| Spec | Change | Source |
|---|---|---|
| P4-40 (new) | Card 1 links the public repo with `.button.button--ghost`; "private" dropped from the intro; no other fact changes; 0 B CSS | Nvard E32 decision |
| P4-13 | AC3 (and AC2 "private set") superseded by P4-40 for card 1; AC4 "PR-only changes" replaced by "Every build wave reaches the main branch only after all three review gates pass." until real PRs exist | E32 decision; code review M1 |
| P4-09 | AC6 ratio: 2fr/1fr from 48em to 63.99em, 7fr/5fr from 64em; name size `calc(var(--fs-3xl) * .78)` accepted | QA D1; PM acceptance |
| P4-10 | AC2 "completed course" wording superseded by brief D5 (skills only, no course mention) | Brief D5; PM decision |

**Dependencies and parallelism (wave 2b).** P4-40 depends only on P4-13 (DONE, merged in wave 2a). It touches only card 1 in region `projects` and no CSS, so it can run in parallel with any other wave 2b task that does not edit region `projects`.

## 11. Amendments after the Sprint 2 review (2026-12-21)

Sources: `docs/task-log.md` gate line "GATE | Sprint 2 review | APPROVED | 2026-12-21" and the P4-41 TODO line; Nvard's decisions at the review (add four tools from E34 in both places, spelling "n8n", "Lovable", "converge.ai", "OpenCode"; keep "at Microsoft"; Lighthouse declined, manual checks only; wording approval carried into Sprint 3). Superseded ACs are kept, each with a dated note.

| Spec | Change | Source |
|---|---|---|
| P4-41 (new) | 4 tools added to Expertise "AI & automation tools" chips and AI "What I use" list, after Claude Code; E34 evidence comments; 0 B CSS; wrap/balance checks at 320–1440; final lists go to Nvard with the open wording approval | E34; Nvard decisions |
| P4-11 | AC4 superseded by P4-41 (n8n now allowed as a tool, E34); other E29 topics still excluded | E34 |
| P4-14 | AC2 extended by P4-41; "at Microsoft" kept; AC7 approval open into Sprint 3 | Nvard decisions |
| P4-27 | AC6 Lighthouse SEO score → manual SEO checklist (a)–(j) | Lighthouse declined |
| P4-30 | AC1 Lighthouse Accessibility score → manual a11y checklist (axe only if Nvard approves the extension separately); AC13 Lighthouse SEO → re-run P4-27 AC6 checklist | Lighthouse declined |
| P4-32 | AC1 scores → DevTools-measured LCP, CLS, long tasks, console/CSP/404 checks, SEO checklist; AC3 lever wording; AC5 evidence = manual table + DevTools screenshots | Lighthouse declined |
| P4-36 | AC6 live Lighthouse → manual SEO, accessibility and performance checklist on the live URL | Lighthouse declined |
| P4-23 | AC7 Lighthouse CLS → DevTools CLS measurement | Lighthouse declined |

Not amended: P4-09 AC7 (Lighthouse LCP/CLS) is DONE; its LCP-is-hero-text and CLS checks are re-verified by hand under P4-32 AC1 (amended). Brief G5 still names Lighthouse targets; the PM should record the change (RAID) since this backlog cannot edit the brief. README §8 note 6 ("E29 skills appear only under Skills I've gained") now has one exception: n8n is also a tool (E34, P4-41).

**Dependencies and parallelism (wave 3a).** P4-41 depends only on P4-11 and P4-14 (both DONE). It edits `site/index.html` regions `expertise` and `ai` only, with no CSS and no JS, so it can run in parallel with P4-21, P4-22, P4-23, P4-24, P4-25, P4-26 and P4-29, none of which edit those two regions. P4-23 adds no `data-reveal` to these regions (its only markup change is in `how-built`), so there is no overlap. P4-30 (accessibility pass) and P4-33 (claim audit) must run after P4-41 merges, because they check its content.
