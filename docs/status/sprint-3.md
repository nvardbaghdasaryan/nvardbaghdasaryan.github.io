# Sprint 3 Status Report: Interactivity & Quality

| Field | Value |
|---|---|
| Sprint | 3 of 3 build sprints (Interactivity & Quality) |
| Period | 2026-12-21 (started after the Sprint 2 review gate) to 2026-12-22 |
| Product owner | Nvard Baghdasaryan (approves every phase gate and sprint review) |
| Prepared by | Project Summary Agent, from `docs/task-log.md`, `docs/sprint-plan.md`, `docs/raid-log.md`, `docs/backlog/`, the 16 Sprint 3 report files (12 wave reports for waves 3a to 3d, plus the task records `docs/qa/P4-30.md`, `P4-31.md`, `P4-32.md` and `docs/reviews/P4-33.md`), `site/index.html` and `git log` |
| Status of this report | Input for the Sprint 3 review with Nvard |
| Overall status | **GREEN** for delivery and quality. **AMBER** for three things that need Nvard: the site wording has never been approved (section 9), the manual Safari check is not done yet (section 10), and the Release needs the GitHub repository (section 11) |

---

## 1. Summary

**Sprint goal:** "Enhancements, Agent Relay, and the accessibility, responsive, performance and integrity passes" (`docs/sprint-plan.md`).

**Result: goal met.** All 11 planned tasks and the 1 task added at the Sprint 2 review (P4-41) are DONE. That is 12 tasks in 4 waves. Every task passed all three review gates (code, security, QA and accessibility) **on the first try**. No task was sent back for changes this sprint. Each wave reached `main` through a merge commit.

**Exit criteria** (from the sprint plan):

| Criterion | Result |
|---|---|
| Lighthouse targets met (brief G5) | Nvard declined Lighthouse at the Sprint 2 review, so manual checklists replace it (RAID I3). Lighthouse is Google's automated page-quality score. The accessibility and search checklists passed (P4-30). The speed checklist passed except one item that is over target but under the hard limit (the "long task", section 4) |
| Full-page claim and privacy audit PASS | **Met.** P4-33 checked 68 claims on the page: 67 PASS and 1 not applicable. It found 0 private data and 0 banned phrases |
| Reduced motion and no-JavaScript verified | **Met.** QA checked both in every wave. "Reduced motion" is a phone or computer setting for people who get dizzy from animation |

**What a visitor gets now**

- **A working phone menu.** On small screens the section links fold into a "Menu" button. The Contact button always stays visible.
- **Motion that helps, and turns off when asked.** Sections fade in as you scroll. The "Agent Relay" diagram lights up step by step, once. A thin progress bar under the header shows how far down the page you are. All of this switches off for people who set "reduce motion", and the page is complete without JavaScript.
- **Small helpers.** The menu underlines the section you are reading. A "Copy email" button copies the address in one click.
- **A share card.** Links to the site shared on LinkedIn or in chats now show a picture with Nvard's name and headline.
- **Four more AI tools listed.** n8n, Lovable, converge.ai and OpenCode now appear in Expertise and in AI & Automation.
- **A checked, faster page.** Accessibility, layout, speed and content were each checked over the whole page, and the problems found were fixed.

**What does not exist yet**

- **A live site.** Nothing is online yet. Publishing needs the GitHub repository (RAID D7) and the Release task (P4-36). See section 11.

---

## 2. Delivery

A **wave** is a group of tasks built in parallel by separate Coding Agents on one branch, then reviewed and merged together.

| Task | What it means for a visitor | Wave | Status |
|---|---|---|---|
| P4-21 | Mobile menu: below about 1,000 px wide, the 6 section links sit behind a "Menu" button. Contact stays visible outside the menu. Opens with a short fade, closes with Escape, a click outside or a link click | 3a | DONE |
| P4-22 | Active section: the menu underlines the section you are reading, and screen readers announce it as the current one | 3a | DONE |
| P4-23 | Scroll reveal: content fades in gently as it comes into view. Keyboard users see it at once | 3a | DONE |
| P4-24 | Agent Relay animation: the 8 phases in "How this site was built" light up in order, once, when the diagram scrolls into view | 3a | DONE |
| P4-25 | Copy email: a button that copies the email address and says "Email copied" (or "Copy failed") | 3a | DONE |
| P4-26 | Scroll progress: a thin bar under the header that fills as you scroll. Decorative only; hidden under reduced motion | 3a | DONE |
| P4-29 | Share image: the picture shown when the site link is shared (1200 × 630 px), plus its 5 tags | 3a | DONE |
| **P4-41** (added) | AI tools: n8n, Lovable, converge.ai and OpenCode added to both tool lists, spelled as Nvard gave them | 3a | DONE |
| P4-30 | Accessibility pass against WCAG 2.2 AA (the international web accessibility standard). 5 fixes: the page no longer jumps when you Tab through the header; the "AI" menu link is now big enough to tap; card buttons line up at the bottom; relay agent names no longer run together | 3b | DONE |
| P4-33 | Content integrity and privacy audit: every claim on the page traced to the evidence file; two hidden evidence notes corrected | 3b | DONE |
| P4-31 | Responsive and cross-browser pass: Contact heading spacing now matches the other sections; long words no longer overflow at large text sizes on phones | 3c | DONE |
| P4-32 | Performance pass: CSS and JavaScript trimmed back under budget with no visible change | 3d | DONE |

**Totals:** 12 of 12 DONE (11 planned + 1 added). 0 carried over.

**Documentation work, no task ID:**
- Architecture amendment (2026-12-22): records what was built in wave 3a (B1 to B12), and two follow-ups from the wave 3b code review.
- ADR 0008 amendment: Nvard's budget decision (fixes may pass the CSS target, never the cap). An ADR is an Architecture Decision Record, a short note explaining one design decision.
- Product brief decision D10: the career-platform repository is public and linked (Nvard's decision from Sprint 2). The brief was also aligned with the newer tool evidence.

**Merges into `main`** (local `--no-ff` merges, because the GitHub remote does not exist yet; each merge commit stands in for a pull request):

| Wave | Tasks | Merge commit |
|---|---|---|
| 3a | P4-21, P4-22, P4-23, P4-24, P4-25, P4-26, P4-29, P4-41 | `913baff` |
| 3b | P4-30, P4-33 (plus the architecture, ADR and brief amendments) | `d80d56c` |
| 3c | P4-31 | `ccd71a1` |
| 3d | P4-32 | `67ecd7f` |

`git log` shows 28 commits for the sprint (after `4c1222b`, up to `1a19334`): 12 task commits (one per task), 4 review-report commits, 4 "task done" log commits and 8 merge commits (4 wave merges and 4 merges of the "done" log updates). Every commit on `main` itself is a merge. Nothing was committed directly to `main`.

---

## 3. Quality

### Review results per wave

| Wave | Tasks | Verdicts (tasks × 3 gates) | First pass | Sent back |
|---|---|---|---|---|
| 3a | 8 | 24 | 24 PASS, 0 FAIL | 0 |
| 3b | 2 | 6 | 6 PASS, 0 FAIL | 0 |
| 3c | 1 | 3 | 3 PASS, 0 FAIL | 0 |
| 3d | 1 | 3 | 3 PASS, 0 FAIL | 0 |
| **Total** | **12** | **36** | **36 PASS, 0 FAIL** | **0** |

**No "changes requested" in Sprint 3.** The task log has no CHANGES REQUESTED line after the sprint started. All 5 such lines in the log are from Sprints 1 and 2 (P4-38 once, P4-07 twice, P4-13 once, P4-09 once). Across all three sprints, 4 of 39 build tasks needed a fix round, with 5 fix rounds in total. The plan assumed about 1 task in 4 (RAID A10).

Some acceptance criteria were met only in part, on purpose. The PM accepted each one and wrote down why before review (section 5). Reviewers counted them as PASS with a note, not as failures.

### What each gate found

- **Code review:** no critical or major findings. 15 minor findings across the 4 waves, 2 of them about documents. Examples: JavaScript was 197 bytes over its target after wave 3a (fixed by P4-32); a card-alignment rule depended on the exact order of elements (fixed by P4-32); two architecture lines no longer matched what was built (fixed by the Architect the same day). The reviewer confirmed that every CSS line P4-32 removed had no visible effect.
- **Security review:** no critical, high or medium findings. 3 low findings: a size check missing in the share-image generator (fixed in P4-30); a full scratchpad folder path in one report (removed by the PM); test servers that used other port numbers than briefed (process note). 8 informational notes. The phone number search found **0 hits** in every wave, including the share image and all screenshots.
- **QA and accessibility:** **0 defects** in all 4 waves. QA tested at up to 11 screen widths with JavaScript on and off and with reduced motion. It found no sideways scrolling, a layout shift of 0, and no console or security-policy errors.

### Content integrity and privacy (P4-33)

- **Claims:** 68 claims checked against the evidence file: 67 PASS, 1 not applicable. Ownership limits are respected (for example, Bing ranking work is "managed" and "coordinated", not "built").
- **Banned phrases:** 12 of 12 "do not say" phrases from the brief: 0 hits.
- **Privacy:** 0 hits for private data in `site/` and `design/`. All 45 hidden evidence comments hold evidence IDs only, never text from the evidence file.
- **Fixes:** 2 hidden comments corrected (spacing, and a missing evidence ID on the About fact list). No visible text changed.

---

## 4. Budgets and speed

Measured by QA in wave 3d with headless Chrome (a browser run by script, without a window), as a phone on a slowed connection and CPU, cache off.

| Metric | Now | Target / hard cap | Status |
|---|---|---|---|
| CSS (style code) | **28,670 B** | 28,672 B / 30,720 B (ADR 0008) | Within target, 2 B to spare |
| JavaScript | **7,337 B** | 8,192 B / 15,360 B | Within target |
| HTML | 32,170 B | 45 KB / 60 KB | Within |
| Requests on first load | **16**, 0 third-party | 16 / 18 | Within |
| Total first load | **142,235 B (about 142 KB)** | 200 KB | Within |
| LCP | **about 0.6 s** (620 ms median, QA) | 1.8 s / 2.5 s | Within |
| CLS | **0** in every run | 0 / 0.01 | Within |
| Longest task while loading | **about 57 to 73 ms** (median: QA 56.6 ms, P4-32 record 73.3 ms) | 50 ms / 150 ms | Over target, under cap (accepted, section 5) |
| Console errors, security-policy errors, missing files | 0 / 0 / 0 | 0 | Within |

Terms used above:
- **LCP** (Largest Contentful Paint) is how long the biggest visible item takes to appear. Here it is the hero sub-line.
- **CLS** (Cumulative Layout Shift) measures how much the page jumps while it loads. 0 means it does not jump at all.
- A **long task** is a stretch of time when the browser is too busy to react to a tap. Here it is the browser's first layout of the page, not any script, and it is the same on the version before P4-32.

### CSS budget story

| Step | CSS total | What happened |
|---|---|---|
| Sprint 2 end | 26,669 B | |
| After wave 3a | **28,660 B** | 7 features added. The scroll progress bar (P4-26) used 446 B against a 300 B allowance. **Nvard accepted it as is.** Only 12 B of the 350 B reserve was left for the accessibility fixes |
| After wave 3b | **29,202 B** | P4-30 accessibility fixes, +542 B. **Nvard's rule: fixes may go over the 28,672 B target, but never over the 30,720 B cap** |
| After wave 3c | **29,361 B** | P4-31 layout fixes, +159 B (689 B over target, 1,359 B under cap) |
| After wave 3d | **28,670 B** | P4-32 removed 691 B of repeated or unused code. No visible change: reviewers compared every element's position and style at 4 widths, and the screenshots were identical |

JavaScript followed the same pattern: 8,389 B after wave 3a (197 B over target), then 7,337 B after P4-32, which removed comments only.

---

## 5. Known limitations accepted

Each one is recorded in the task log or the RAID log. None hides content or breaks WCAG 2.2 AA.

| # | Limitation | Why it was accepted | Where recorded |
|---|---|---|---|
| 1 | **Phone menu closes instantly** (P4-21 AC7). It opens with a fade but closes with no fade | A closing fade needs extra code and leaves links clickable while they fade out | Task log, P4-21 |
| 2 | **No-JavaScript menu row on phones:** with JavaScript off, a link that is half under the right-edge fade is not scrolled fully clear when it gets keyboard focus (Chrome) | The link stays partly visible, which meets the AA rule. The other part of the same issue (the page jumping when Tabbing through the header) was fixed in P4-30 | RAID I4 |
| 3 | **Header name at text-only 200% zoom on small phones:** at 320 and 375 px wide with text enlarged to 200%, "Nvard Baghdasaryan" in the header causes sideways scrolling (61 px and 6 px). The stats labels are tight there too | This case is stricter than WCAG. Wrapping the name would overlap the menu row. The WCAG test cases pass | RAID I5 |
| 4 | **Long task of about 57 to 73 ms** against a 50 ms target | It is the browser's first layout, not a script, and it is well under the 150 ms cap. Single cold runs went higher on both the old and new versions. Re-measure on the live site at Release, on a quiet machine | Task log, P4-32 |
| 5 | **Relay under reduced motion:** the diagram shows the lit steps with an accent border but without the glow and gradient line | The glow is part of the animation. The "lit" look is still clear | Task log, P4-24; architecture AT-5 |
| 6 | **Not tested by agents:** Safari, Firefox and real phones | No Firefox on this Mac and no downloads; Safari automation would need a system setting Nvard chose not to turn on. Agents tested Chrome, Edge and phone sizes in Chrome. Safari is Nvard's manual check (section 10) | Task log, P4-31 decision |

Also accepted earlier and still true: the progress bar does not show in browsers that lack the needed feature (Firefox today) (RAID R14).

---

## 6. Decisions made in Sprint 3

### Nvard's decisions

| Date | Decision | Effect |
|---|---|---|
| 2026-12-21 (Sprint 2 review) | Defer wording approval to Sprint 3; keep "at Microsoft"; keep Make.com and Claude Code in both lists and add n8n, Lovable, converge.ai and OpenCode; no Lighthouse; retry the W3C validator | New task P4-41; manual checklists replace Lighthouse (RAID I3); wording is section 9 of this report |
| 2026-12-22 | **Accept P4-26 as is** (+446 B against a 300 B allowance), no trim | Reserve for accessibility fixes dropped to 12 B |
| 2026-12-22 | **Fixes may exceed the CSS target, never the cap** | P4-30 and P4-31 could fix what they found. P4-32 then brought CSS back under the target |
| 2026-12-22 | One more W3C HTML validator check in wave 3b. The W3C validator is an online checker for correct HTML; using it sends the page to an outside service | Tried: the service returned HTTP 503 (unavailable) again. Moved to the release checks |
| 2026-12-22 | **Cross-browser coverage:** agents test Chrome, Edge and phone sizes; Nvard checks Safari by hand; Firefox and real phones recorded as untested; Safari automation not turned on | P4-31 AC2 partial by agreement |

### Program Manager decisions

The PM recorded each of these in the task log. None changes visible wording.

- **Sprint shape:** wave 3a ran in three batches (at most 4 Coding Agents at once). Tasks that share the header waited for the mobile menu to finish.
- **Partial criteria accepted:** P4-21 instant close (AC7) and the no-JavaScript fade (AC14); P4-24 gate lights within its step, not after it (AC2); P4-31 browsers (AC2, per Nvard's decision).
- **Design and code deviations accepted:** share image site address in the Inter font (the alternative font raised licence questions); share-image generator kept in `design/og/` so it can be rebuilt; relay script 1,295 B (planned about 1 KB); relay lit look under reduced motion without glow; scroll reveal built as a keyframe animation; P4-30's header fix counted as part of the one scroll-offset rule.
- **Routing:** the Contact heading gap and the 200% zoom overflow went from P4-30 to P4-31; the JavaScript overrun, the card-alignment coupling and unused tokens went to P4-32.
- **Budget:** class renames skipped, because they would push CSS back over target; one-line animation rules accepted; ADR 0004's font loading rule kept over a spec line that said otherwise.
- **Audit follow-ups:** the two evidence-comment fixes applied; the local username replaced by "the local username" in the audit report (RAID R27); scratchpad paths removed from reports.
- **Process:** future review briefs must keep test servers on the local machine only, and restate the port ranges.
- **Long task:** accepted now, re-measured on the live site at Release.

---

## 7. RAID highlights

RAID stands for Risks, Assumptions, Issues and Dependencies (`docs/raid-log.md`).

| ID | Item | Status |
|---|---|---|
| R33 | CSS reserve used up before the accessibility fixes | Open, but CSS is back under target (28,670 B). The log says it **can close at this review** |
| R30 | CSS allowances are tight | Still Open with Sprint 2 figures (29 B reserve). Superseded by R33; the PM can close or update it |
| R26, R29, R31 | Phone menu hides Contact; no scroll cue; P4-21 could undo earlier header fixes | P4-21 is merged and QA confirmed the header regression checks (AC15). The log still shows "closes when P4-21 merges" or Open; the PM can close them |
| I4 | Page jump on header focus; JS-off fade clearance | Closed: the jump is fixed (P4-30); the fade clearance is an accepted limitation |
| I5 | Header name at text-only 200% zoom on small phones | Accepted limitation (section 5) |
| I3 | Lighthouse declined; manual checklists stand in | Closed (backlog amended) |
| R32 | When the repo goes public, `docs/` becomes readable: a course mention, internal decisions, older scratchpad paths, and screenshots that show the email address | Open; cleanup and Nvard's decision before Release (section 11) |
| R27 | Old GitHub username is free and could be registered by someone else | Partly closed; hold the old name and update CV and LinkedIn links |
| D7 | GitHub repository and settings | Open; blocks real PRs and the Release |
| D1 | Professional headshot | Open (the monogram stands in) |
| R1, R4, R5 | Invented claims, AI positioning ahead of evidence, target roles read as past titles | Open, controlled: P4-33 found no issues |

---

## 8. Build stats refresh

The "How this site was built" section shows 6 counts from the task log (ADR 0005). The page still shows the Sprint 2 values.

| Stat | On the page ("As of 21 Dec 2026") | Recount on `main` `1a19334` (ADR 0005 A3 commands) |
|---|---|---|
| AI agents | 10 | 10 |
| Gates approved | 6 | 7 |
| Tasks done | 30 | 43 |
| Review reports | 21 | 40 |
| Changes requested | 5 | 5 |
| Logged handoffs | 165 | 253 |

**Plan:** the PM refreshes the numbers and the "As of" date **after Nvard approves the Sprint 3 gate**. That way the gate itself is counted. Gates approved will then go up by one, and the close-out log lines will add to the handoffs. The refresh is a small change that goes through the three review gates like any other.

Note: "Review reports" counts every report file in the three review folders. That includes the 4 task records from this sprint (P4-30, P4-31 and P4-32 in `docs/qa/`, P4-33 in `docs/reviews/`).

---

## 9. SITE WORDING FOR APPROVAL

This is the main purpose of this review. Nvard deferred wording approval at the Sprint 2 review, so **no wording on the page has been approved as a whole yet**. Everything below is quoted exactly from `site/index.html` at `main` `1a19334`, in page order. Hidden evidence comments are not shown. HTML codes are shown as the character a visitor sees (for example `&amp;` as "&").

**How to answer:** "Approve all", or "Approve all except W34, W153 …" with the new text for each.

**Flags used below:**
- **NEW:** added or first shown in Sprint 3.
- **DECIDED:** Nvard already chose this text; listed for completeness.
- **QUESTION:** needs an answer (questions are listed at the end of this section).

### 9.1 Browser tab, search results and link previews (not on the page itself)

| # | Where | Text |
|---|---|---|
| W1 | Browser tab title | Nvard Baghdasaryan \| TPM & Applied AI Solution Builder |
| W2 | Search-result description | Technical Program Manager and Applied AI Solution Builder in Yerevan, Armenia. 8+ years of delivery, from Microsoft Bing programs to AI agents I build. |
| W3 | Share preview, site name | Nvard Baghdasaryan |
| W4 | Share preview, title | Nvard Baghdasaryan \| TPM & Applied AI Solution Builder |
| W5 | Share preview, description | Technical Program Manager and Applied AI Solution Builder in Yerevan, Armenia. 8+ years of delivery, from Microsoft Bing programs to AI agents I build. |
| W6 | Share image description for screen readers (**NEW**, P4-29) | NB monogram beside the name Nvard Baghdasaryan and the headline Technical Program Manager & Applied AI Solution Builder |
| W7 | Text drawn inside the share image (**NEW**, P4-29; from the image generator, not `index.html`) | "NB" / "Nvard Baghdasaryan" / "Technical Program Manager &" / "Applied AI Solution Builder" / "nvardbaghdasaryan.github.io" |
| W8 | Search-engine profile (JSON-LD), name | Nvard Baghdasaryan |
| W9 | Search-engine profile (JSON-LD), job title | Technical Program Manager and Applied AI Solution Builder |
| W10 | Search-engine profile (JSON-LD), location | Yerevan, AM |
| W11 | Email subject when a visitor clicks "Email me", the Contact address or the footer "Email" link | Portfolio inquiry |
| W12 | Email subject when a visitor clicks "Email me about a project" | Portfolio inquiry (project) |

Share preview tags are Open Graph tags, which LinkedIn, Slack and most chat apps read. JSON-LD is a profile format that search engines read. Notes:
- The JSON-LD profile has **no description field**, so there is no JSON-LD description to approve.
- There are no separate X/Twitter title or description tags. X falls back to W4 and W5.

### 9.2 Header and navigation

| # | Text | Note |
|---|---|---|
| W13 | Skip to content | Appears only when a keyboard user presses Tab first |
| W14 | Nvard Baghdasaryan | Header name, links to the top |
| W15 | Primary | Screen-reader name of the menu |
| W16 | Menu | Screen-reader name of the phone menu button. The button is shown on phones **since Sprint 3** (P4-21); the word itself is unchanged |
| W17 | About | Menu link |
| W18 | Experience | Menu link |
| W19 | Projects | Menu link |
| W20 | AI | Menu link |
| W21 | Work with me | Menu link |
| W22 | How it's built | Menu link |
| W23 | Contact | Button, always visible |

### 9.3 Hero

| # | Text |
|---|---|
| W24 | NB (the monogram tile; screen readers skip it) |
| W25 | Yerevan, Armenia |
| W26 | Nvard Baghdasaryan |
| W27 | Technical Program Manager & Applied AI Solution Builder |
| W28 | AI-native delivery: 8+ years shipping programs, from Microsoft Bing to fintech, now built with AI agents. |
| W29 | Email me |
| W30 | See how this site was built |

### 9.4 About

| # | Text | Note |
|---|---|---|
| W31 | 01 About | Section label |
| W32 | Program delivery, now with applied AI | Heading |
| W33 | I am a Technical Program Manager with 8+ years of experience managing software delivery, IT transformation and cross-functional projects. Most recently, at Microsoft, I managed initiatives supporting Bing answer ranking across 50+ internal feature teams responsible for 100+ answer experiences. | |
| W34 | I am also an Applied AI Solution Builder. My skills include workflow automation, LLM integration and AI agent design, and I work with tools such as Make.com and Claude Code. | **QUESTION Q1:** names only Make.com and Claude Code, while both tool lists now also show n8n, Lovable, converge.ai and OpenCode |
| W35 | I am open to AI Product Owner, AI/ML Program Manager and TPM roles. I also help companies bring AI into their software development lifecycle, and I help businesses with websites and applications. | |
| W36 | Based in: Yerevan, Armenia | Fact list |
| W37 | Experience: 8+ years | Fact list |
| W38 | Focus: Technical program management and applied AI | Fact list |
| W39 | Open to: AI Product Owner, AI/ML Program Manager and TPM roles; AI SDLC and website/app projects | Fact list |

### 9.5 Expertise

| # | Text | Note |
|---|---|---|
| W40 | 02 Expertise | Section label |
| W41 | Expertise | Heading |
| W42 | Program delivery | Card title. **QUESTION Q3** (chip selection) |
| W43 | Technical Program Management | Chip |
| W44 | Software Delivery Management | Chip |
| W45 | Cross-Functional Technical Leadership | Chip |
| W46 | Program Governance | Chip |
| W47 | Risk & Issue Management | Chip |
| W48 | Dependency Management | Chip |
| W49 | Stakeholder & Change Management | Chip |
| W50 | SDLC Management | Chip |
| W51 | Agile Delivery | Chip |
| W52 | Delivery Planning & Tracking | Chip |
| W53 | Azure DevOps | Chip |
| W54 | Jira | Chip |
| W55 | Data & reporting | Card title |
| W56 | Data-Driven Decision Making | Chip |
| W57 | Performance Tracking & Reporting | Chip |
| W58 | Power BI & Data Analytics | Chip |
| W59 | Power BI/Titan | Chip |
| W60 | DAX | Chip |
| W61 | SQL | Chip |
| W62 | Advanced MS Excel | Chip |
| W63 | AI & automation tools | Card title |
| W64 | Copilot Studio | Chip |
| W65 | Copilot-based agents | Chip |
| W66 | Make.com | Chip. **DECIDED:** keep in both lists |
| W67 | Claude Code | Chip. **DECIDED:** keep in both lists |
| W68 | n8n | Chip. **NEW** (P4-41) |
| W69 | Lovable | Chip. **NEW** (P4-41) |
| W70 | converge.ai | Chip. **NEW** (P4-41), spelling as Nvard gave it |
| W71 | OpenCode | Chip. **NEW** (P4-41) |

### 9.6 Experience

| # | Text | Note |
|---|---|---|
| W72 | 03 Experience | Section label |
| W73 | Experience | Heading |
| W74 | Program Manager | Role 1 title |
| W75 | Microsoft | Employer |
| W76 | Contract Based | Tag |
| W77 | Aug 2024 – Jul 2026 | Dates |
| W78 | Managed initiatives supporting Bing answer-ranking enhancements across 50+ internal feature teams responsible for 100+ answer experiences, aligning product and engineering stakeholders on requirements, milestones and delivery. | |
| W79 | Coordinated the rollout of ranking-signal requirements for consumption by answer-ranking models, partnering with engineers to document implementation guidance, address dependencies and drive all targeted teams through delivery. | |
| W80 | Set up and managed partner issue and feature-request intake, including triage, prioritization, assignment, escalation and production follow-through; achieved 95% on-time partner-request closure. | |
| W81 | Created and used Copilot-based agents to streamline stakeholder follow-ups, deadline and status communications, quality reporting and management updates. | |
| W82 | Engineering Program Manager | Role 2 title |
| W83 | IDT | Employer |
| W84 | Jul 2023 – Sep 2024 | Dates |
| W85 | Managed cross-functional engineering delivery for a digital payments platform modernization, supporting the migration from a monolithic architecture to microservices. | |
| W86 | Coordinated delivery of wallet and transaction microservices across engineering, QA, system analysis and product stakeholders, managing requirements, risks, dependencies and release readiness. | |
| W87 | Managed workstreams involving the migration or refactoring of 40+ existing partner integrations, aligning implementation priorities, cross-service dependencies and release activities. | |
| W88 | Owned delivery prioritization, resource coordination, scope tradeoffs, escalation and readiness decisions within assigned engineering workstreams. | |
| W89 | Corporate IT Unit Manager | Role 3 title |
| W90 | Digitain | Employer |
| W91 | Jun 2022 – Apr 2023 | Dates |
| W92 | Led enterprise IT transformation initiatives, including a Microsoft 365 migration for 2,000+ users and employee IT provisioning improvements. | |
| W93 | Increased operational efficiency by 20% and reduced overall IT costs by 15% by developing, documenting and implementing comprehensive IT strategies, procedures and playbooks across the unit. | |
| W94 | IT Project Manager | Role 4 title |
| W95 | Digitain | Employer |
| W96 | Feb 2021 – Jun 2022 | Dates |
| W97 | Reduced manual processing time by 25% by introducing and integrating new IT systems that streamlined core business processes. | |
| W98 | Achieved a 95% on-time delivery rate by applying data analytics to sprint planning, backlog refinement and delivery tracking across cross-functional teams. | |
| W99 | Data and System Analyst (HR, HRIS) | Role 5 title |
| W100 | Digitain | Employer |
| W101 | Jul 2018 – Jan 2021 | Dates |
| W102 | Established and maintained HR dashboards and reports with key metrics such as turnover rates and recruitment effectiveness, supporting informed decision-making by senior leadership. | |
| W103 | Directed the implementation of HRM software and led software integrations with IT architectures, streamlining processes and improving efficiency across the organization. | |
| W104 | Data Analyst / Department Coordinator | Role 6 title |
| W105 | Ucom | Employer |
| W106 | Feb 2017 – Jun 2018 | Dates |
| W107 | Identified and analyzed debt collection issues and trends, implementing solutions to optimize collection efficiency and minimize losses. | |
| W108 | Overhauled and updated financial and collection reports on accounts receivable, improving accuracy and transparency for stakeholders. | |
| W109 | Education | Sub-heading |
| W110 | Master in Public Administration | Degree |
| W111 | Public Administration Academy (PAARA), 2013–2015 | School and years |
| W112 | Bachelor of Economics | Degree |
| W113 | Armenian State University of Economics, 2008–2012 | School and years |

### 9.7 Projects

| # | Text | Note |
|---|---|---|
| W114 | 04 Projects | Section label |
| W115 | Projects | Heading |
| W116 | Agentic Career Intelligence Platform | Card 1 title |
| W117 | A set of Claude skills and agents that I built for my own job search. | |
| W118 | Components | Sub-heading |
| W119 | Job finder | |
| W120 | CV–JD fit analyzer: eligibility check, evidence-based scoring and an apply / investigate / skip verdict | |
| W121 | Evidence-based CV tailor: a master evidence file with stable evidence IDs, a claim audit, an ATS keyword matrix and before/after scoring with the same rubric | |
| W122 | Design principles | Sub-heading |
| W123 | Evidence IDs | Chip |
| W124 | Claim audit | Chip |
| W125 | No invented claims | Chip |
| W126 | Vacancy text is data, not instructions | Chip |
| W127 | View the code on GitHub | Button |
| W128 | This portfolio: a 10-agent AI SDLC | Card 2 title |
| W129 | I directed the build of this site; a team of AI agents did the building. | |
| W130 | 10 AI agents with named roles, from Product Owner and Solution Architect to Code Reviewer and CI/CD Integration | |
| W131 | 8 phases, from Discovery to Report, each closed by my approval gate | |
| W132 | Three review gates run in parallel: code, security, and QA & accessibility | |
| W133 | Every build wave reaches the main branch only after all three review gates pass. | **DECIDED** (Sprint 2) |
| W134 | See how this site was built | Button |
| W135 | View the repository on GitHub | Button (link works only after Release) |

### 9.8 AI & Automation

| # | Text | Note |
|---|---|---|
| W136 | 05 AI & Automation | Section label |
| W137 | AI & Automation | Heading |
| W138 | What I use | Card title |
| W139 | Copilot-based agents, created and used at Microsoft to streamline stakeholder follow-ups, deadline/status communications, quality reporting and management updates | **DECIDED:** keep "at Microsoft" |
| W140 | Copilot Studio | |
| W141 | Make.com | **DECIDED:** keep in both lists |
| W142 | Claude Code | **DECIDED:** keep in both lists |
| W143 | n8n | **NEW** (P4-41) |
| W144 | Lovable | **NEW** (P4-41) |
| W145 | converge.ai | **NEW** (P4-41) |
| W146 | OpenCode | **NEW** (P4-41) |
| W147 | Skills I've gained | Card title |
| W148 | Chatbot systems | Chip |
| W149 | Workflow automation with n8n and Make.com | Chip |
| W150 | LLM integration with GPT, Claude and Gemini APIs | Chip |
| W151 | RAG systems and vector databases | Chip |
| W152 | AI agent design and deployment | Chip |
| W153 | AI automations for email, social content, CRM and reporting | Chip. **QUESTION Q2** |
| W154 | Building an AI-powered MVP | Chip |
| W155 | Connecting AI with Projects, MCP, Skills and Schedules | Chip |
| W156 | Local LLM deployment | Chip |

### 9.9 Work with me

| # | Text | Note |
|---|---|---|
| W157 | 06 Work with me | Section label |
| W158 | Work with me | Heading |
| W159 | AI SDLC implementation for companies | Card 1 title |
| W160 | I help companies bring AI agents into their software development lifecycle, with clear roles, review gates and a human approval at every phase. | |
| W161 | What you get | Sub-heading |
| W162 | A phased delivery plan, from discovery to release, with an approval gate at the end of each phase | |
| W163 | AI agent roles defined for your workflow, from requirements to build and review | |
| W164 | Review gates for code, security and accessibility before any change is merged | |
| W165 | Email me about a project | Button |
| W166 | See how this site was built | Button |
| W167 | Websites and applications for businesses | Card 2 title |
| W168 | I help businesses plan and launch a website or a web application, from the first requirements to a live release. | |
| W169 | What you get | Sub-heading |
| W170 | Clear requirements and an agreed scope before the build starts | |
| W171 | A responsive build that works from phone to desktop, with accessibility checked along the way | |
| W172 | Regular progress updates and a release plan you approve | |
| W173 | Email me about a project | Button |
| W174 | See my projects | Button |

### 9.10 How this site was built (relay and stats)

| # | Text | Note |
|---|---|---|
| W175 | 07 How this site was built | Section label |
| W176 | How this site was built | Heading |
| W177 | This site was built in Claude Code by a team of 10 AI agents, each with one role in an 8-phase software delivery lifecycle. Nvard approves every phase gate, and every wave of work passes three parallel reviews (code, security, and QA & accessibility) before it is merged. | **QUESTION Q4** (third person) |
| W178 | Phases, agents and gates | Screen-reader name of the relay diagram |
| W179 | 0 Discovery · Product Owner · Gate: Nvard | Relay step |
| W180 | 1 Architecture · Solution Architect · Gate: Nvard | Relay step |
| W181 | 2 Requirements · Business Analyst · Gate: Nvard | Relay step |
| W182 | 3 Planning · Program Manager · Gate: Nvard | Relay step |
| W183 | 4 Build · Coding Agent · Next: 3 parallel reviews | Relay step |
| W184 | 5 Verify · Code Reviewer · Security Reviewer · QA & Accessibility · Gate: Nvard | Relay step |
| W185 | 6 Release · CI/CD Integration Agent · Gate: Nvard | Relay step |
| W186 | 7 Report · Project Summary Agent · Gate: Nvard | Relay step |
| W187 | Build stats | Sub-heading |
| W188 | As of 21 Dec 2026 | Date line. The date and numbers will be refreshed (section 8); approve the format |
| W189 | AI agents | **DECIDED** label (Sprint 2) |
| W190 | Gates approved | **DECIDED** label (Sprint 2) |
| W191 | Tasks done | **DECIDED** label (Sprint 2) |
| W192 | Review reports | **DECIDED** label (Sprint 2) |
| W193 | Changes requested | **DECIDED** label (Sprint 2) |
| W194 | Logged handoffs | **DECIDED** label (Sprint 2) |
| W195 | View the repository on GitHub | Button (works only after Release) |
| W196 | See the full task log | Button (works only after Release) |

### 9.11 Contact

| # | Text | Note |
|---|---|---|
| W197 | 08 Contact | Section label |
| W198 | Let’s talk | Heading (curly apostrophe; see Q5) |
| W199 | Email is the best way to reach me about a role or a project. | |
| W200 | baghdasaryan.nvard@gmail.com | The email link (address approved for the site in the brief) |
| W201 | Copy email | Button. Shown **since Sprint 3** (P4-25) when the browser allows copying; the word was reserved in Sprint 2 |
| W202 | Email copied | **NEW** status message (P4-25), read out by screen readers, clears after 3 seconds |
| W203 | Copy failed | **NEW** status message (P4-25) |
| W204 | LinkedIn | Button |
| W205 | GitHub | Button |

### 9.12 Footer

| # | Text |
|---|---|
| W206 | © 2026 Nvard Baghdasaryan |
| W207 | LinkedIn |
| W208 | GitHub |
| W209 | Email |
| W210 | Built by a 10-agent AI SDLC, directed by Nvard |

### 9.13 Questions

| # | Item | Question |
|---|---|---|
| Q1 | W34 | The About paragraph says "tools such as Make.com and Claude Code". Both tool lists now also have n8n, Lovable, converge.ai and OpenCode (P4-41 noted this for you). Keep it as is ("such as" already means "for example"), add some tools, or add all four? |
| Q2 | W153 | Keep the words "social content" in this chip? (Open from Sprint 2.) |
| Q3 | W42 to W54 | Is the chip selection right? The Program delivery card shows 12 of the 16 delivery skills in your evidence file. (Open from Sprint 2.) |
| Q4 | W177, W179 to W186, W210 | These speak about "Nvard" in the third person, while About, Projects and Work with me use "I". Keep the mix (it reads like a caption), or change to "I"? |
| Q5 | W22, W147, W198 | Small typography point: "Let’s talk" uses a curly apostrophe, while "How it's built" and "Skills I've gained" use a straight one. Make them all the same? |

---

## 10. Waiting for Nvard

1. **Wording approval** (section 9): 210 items, 5 questions.
2. **Manual Safari check** in `docs/qa/P4-30.md`, about 5 to 8 minutes in total:
   - "Manual check for Nvard: Safari + VoiceOver" (6 steps, about 5 minutes). VoiceOver is the screen reader built into the Mac. The steps check landmarks, headings, the phone menu, the header focus fix and the copy button.
   - "Safari layout add-on for P4-31" (4 steps, about 3 minutes, VoiceOver off). It checks window widths, the hero name, the relay and the menu.
   - Please note your Safari and macOS versions and anything that differs, and pass it to the PM. If step 5 of the first list fails, the fix goes back to the task that owns it.
3. **The Sprint 3 gate.** After the gate the PM records it, refreshes the build stats (section 8), and reviews the RAID log (section 7).

---

## 11. Next: Release (Phase 6)

**Goal:** the live site at `https://nvardbaghdasaryan.github.io/`, built from task P4-36 and the open parts of P4-01, P4-34 and P4-35.

**Steps that need Nvard**

| # | Step | Why | Source |
|---|---|---|---|
| 1 | **Create the GitHub repository** `nvardbaghdasaryan.github.io` and connect it | Unlocks real pull requests, the release and the GitHub address. The account rename is done; the repository is not | RAID D7, D5; brief G3 |
| 2 | **Turn on GitHub Pages and protect `main`** | Pages source = GitHub Actions; a rule on `main` requiring a pull request and the "Privacy and CSP guard" check, no force push, no bypass; the Pages environment limited to `main` | P4-35 AC3 to AC5, P4-34 AC7 |
| 3 | **Decide what the public `docs/` folder may say** | Before the repository goes public, the PM lists what `docs/` reveals. Nvard decides whether the "no course details" rule (D5) also covers the documents. Older reports (waves 1a to 3a) still name full scratchpad folder paths; they will be replaced with "a scratchpad folder". Some screenshots show the email address as an image | RAID R32; security 3b F1, 3c F2 |
| 4 | **Approve going public after the history scan** | The CI/CD agent and the Security Reviewer search every tracked file and the full git history for the private phone number and for anything from `private/`. If anything matches, the release stops | P4-36 AC10 (S-2b-1) |
| 5 | **Approve a W3C validator retry** | The online HTML check sends the page to an outside service. It has returned HTTP 503 (service unavailable) on every attempt so far | P4-01 AC9 |
| 6 | **Optional: approve a share-preview check** | P4-36 AC7 suggests an outside tool such as LinkedIn Post Inspector to confirm the share card. Outside services need Nvard's approval | P4-36 AC7 |
| 7 | **Approve the live URL** (Phase 6 gate) | Release ends with the `v1.0.0` tag and the gate | P4-36 AC8 |
| 8 | **After release: update profile links and hold the old username** | Update the CV, LinkedIn and GitHub profile links. Optionally register the old GitHub username as a pointer, so nobody else can take it | P4-36 AC9; RAID R27 |

**Steps the agents do at Release**

- **Sitemap date:** set `<lastmod>` in `sitemap.xml` (now 2026-12-21) to the release date (P4-36 AC5).
- **Links that do not work yet:** the repository and task-log buttons, the canonical address and the share image address show "page not found" until the repository is public. Every one must return HTTP 200 on the live site (P4-36 AC4; security S-2a-1, S-2b-1).
- **Speed re-measure on the live site:** QA repeats the accessibility, search and speed checklists by hand on the live address. This includes the long task, measured on a quiet machine and reported as a median (P4-36 AC6; P4-32 decision).
- **Build stats:** refreshed again with a current "As of" date (P4-36 AC5).

Then Phase 7 (Report): the README, the CHANGELOG and the final status report.

---

## 12. How the AI team worked this sprint

- **Nvard set the limits and kept the decisions that matter.** When the progress bar went over its budget, she accepted it and set a clear rule for what came next: fixes may pass the target, never the hard cap. She decided which browsers the agents would test and which she would check herself, instead of turning on remote control of Safari. She approved each use of an outside service one at a time.
- **The Program Manager kept 12 tasks moving without rework.** Wave 3a ran 8 tasks in three batches and ordered them so that tasks sharing the header did not collide. Every partial criterion was decided and written down before review, so the reviewers judged against a known agreement and nothing had to go back.
- **Quality passes found real problems, and the budget recovered.** The accessibility pass fixed a page jump that keyboard users would have felt. The layout pass fixed text overflow at large text sizes. Those fixes pushed CSS 689 bytes over target. The performance pass then removed 691 bytes with no visible change, and two independent reviewers proved it.
- **Integrity was checked across the whole page.** The claim audit traced all 68 claims to evidence and found no private data. Reviewers also caught local folder paths in documents before they could become public.
- **Merges stayed controlled.** Until the GitHub remote exists, the CI/CD Integration Agent merged each approved wave into `main` locally with `git merge --no-ff`. The automatic privacy check passed on every merge. Nothing was committed directly to `main`.
