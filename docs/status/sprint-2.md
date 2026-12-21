# Sprint 2 Status Report: Content

| Field | Value |
|---|---|
| Sprint | 2 of 3 build sprints (Content) |
| Period | 2026-12-21 (started after the Sprint 1 review gate, closed the same day) |
| Product owner | Nvard Baghdasaryan (approves every phase gate and sprint review) |
| Prepared by | Project Summary Agent, from `docs/task-log.md`, `docs/sprint-plan.md`, `docs/raid-log.md`, the 12 Sprint 2 review reports (waves 2a0, 2a, 2b, 2c), ADR 0005, ADR 0008 and `git log` |
| Status of this report | Input for the Sprint 2 review with Nvard |
| Overall status | **GREEN** for delivery and quality. **AMBER** for copy approval (all new wording is waiting for Nvard), the CSS budget (little room left for Sprint 3) and items that need the GitHub remote |

---

## 1. Summary

**Sprint goal:** "Every section filled with evidence-backed copy, readable with JS off" (`docs/sprint-plan.md`).

**Result: goal met, pending Nvard's wording approval.** All 11 planned tasks and the 2 tasks added during the sprint are DONE. Each one passed all three review gates (code, security, QA and accessibility) and reached `main` through a merge commit. Two of the three exit criteria are met: all sections are present, and the code reviewer found every career claim traced to an evidence ID. The third, "Nvard approves About and Services wording", is the purpose of this review (section 8).

**What exists now**

- **A complete page.** All 9 sections have real content: Hero, About, Expertise, Experience, Projects, AI & Automation, Work with me, How this site was built, Contact. The whole page reads the same with JavaScript turned off. QA compared full-page screenshots with JavaScript on and off at 5 widths, and they were identical.
- **Evidence-backed career copy.** Every career statement sits next to a hidden comment naming its evidence ID (for example `<!-- evidence: E1 -->`). The code reviewer checked every claim in every section against the evidence file and found no invented metrics, employers, titles, dates, tools or certifications.
- **A public project link.** After Nvard made the Agentic Career Intelligence Platform repository public, the Projects card now links to it (task P4-40).
- **"How this site was built".** A static diagram of the 8 phases, 10 agents and Nvard's gates (the "relay"), plus 6 build stats counted from the task log.
- **Search and sharing data.** Page title, description, social-sharing tags, a machine-readable profile (JSON-LD, a standard format search engines read), `robots.txt` and `sitemap.xml`. The share image comes in Sprint 3.
- **Sprint 1 clean-up.** Named size tokens, one scroll offset (links now land 80 px from the top instead of 144 px) and a visible chip border.

**What does not exist yet**

- **Interactivity.** The mobile menu, active-link highlight, scroll reveal, the animated "Agent Relay", the copy-email button and the scroll progress bar are Sprint 3.
- **A live site.** Nothing is online yet. Publishing needs the GitHub remote (RAID D7) and the Release task (P4-36).

---

## 2. Delivery

Plan: 11 tasks in waves 2a to 2c. A **wave** is a group of tasks built in parallel by separate Coding Agents on one branch, then reviewed and merged together. One wave (2a0) and one task in wave 2b were added during the sprint.

| Task | Description | Wave | Status | Notes |
|---|---|---|---|---|
| **P4-39** (added) | Sprint 1 clean-up: tokens, single scroll offset, chip border, comment trim | 2a0 | DONE | Added from the Sprint 1 review decisions. CSS cut from 24,022 B to 21,499 B with no visual change |
| P4-09 | Hero: name, role, sub-line, 2 buttons, CSS monogram, grid background | 2a | DONE | 1 fix round (QA D1). Copy waiting for Nvard |
| P4-10 | About: 3 paragraphs (102 words) and a fact list | 2a | DONE | Copy waiting for Nvard |
| P4-11 | Expertise: 3 cards of skill chips | 2a | DONE | Chip selection waiting for Nvard |
| P4-12 | Experience: 6 roles, 16 bullets, Education | 2a | DONE | Bullets waiting for Nvard |
| P4-13 | Projects: 2 cards (career platform, this portfolio) | 2a | DONE | 1 fix round (code review M1), fixed with Nvard's wording |
| P4-14 | AI & Automation: "What I use" and "Skills I've gained" | 2a | DONE | 3 wording questions for Nvard |
| P4-16 | Work with me: 2 offer cards | 2b | DONE | Offer wording waiting for Nvard |
| P4-17 | How this site was built: intro and static relay of 8 phases | 2b | DONE | Intro waiting for Nvard |
| P4-19 | Contact: email, LinkedIn, GitHub, reserved space for the copy button | 2b | DONE | Copy waiting for Nvard |
| P4-27 | Search and social tags, JSON-LD profile, `robots.txt`, `sitemap.xml` | 2b | DONE | Share image tags left for P4-29 (by design) |
| **P4-40** (added) | Link the public career-platform repository on Projects card 1 | 2b | DONE | Added after Nvard's decision. Wording waiting for Nvard |
| P4-18 | Build stats (6 numbers counted from the task log) | 2c | DONE | Heading and "As of" wording waiting for Nvard |

**Totals:** 13 of 13 DONE (11 planned + 2 added). 0 carried over as unfinished tasks.

**Merges into `main`** (local `--no-ff` merges, because the GitHub remote does not exist yet; each merge commit stands in for a pull request, PR):

| Wave | Tasks | Merge commit |
|---|---|---|
| Sprint 2 prep | Architecture amendments, ADR 0008, P4-39 spec | `962df72` |
| 2a0 | P4-39 | `a6ce566` |
| 2a | P4-09, P4-10, P4-11, P4-12, P4-13, P4-14 | `4fa177b` |
| 2b | P4-16, P4-17, P4-19, P4-27, P4-40 | `7069768` |
| 2c | P4-18 | `6fa44ff` |

`git log` shows 23 commits for the sprint (from `b9de74a` to `6fa44ff`): 5 merge commits, 13 task commits (one per task), 4 review-report commits and 1 architecture commit. Nothing was committed directly to `main`.

---

## 3. Quality

### Review reports and verdicts

- **12 review reports:** 4 waves × 3 gates.
- **39 task verdicts:** 13 tasks × 3 gates. The first pass gave **37 PASS and 2 FAIL**:
  - P4-13, code review, M1 (major): the Projects card said "Changes reach the main branch only through reviewed pull requests, never direct commits". That was untrue: there is no remote yet, so no pull request has existed, and 13 planning-document commits went straight to `main`. (Every `site/` change did go through a reviewed wave merge.)
  - P4-09, QA, D1 (minor): at exactly 768 px wide, the two hero buttons wrapped onto two rows.
- **3 targeted re-checks** were added to the reports after fixes: code review for P4-13, QA for P4-09 and QA for P4-12 (all wave 2a).
- **Final result:** 39 of 39 PASS. No critical, high or medium security findings in any wave.

### Rework rounds

| Task | What happened | Outcome |
|---|---|---|
| P4-13 | Code review M1 (above). Nvard chose the replacement wording: "Every build wave reaches the main branch only after all three review gates pass." | 1 fix round. Code re-check PASS; the reviewer checked the claim against all 5 wave merges in the history |
| P4-09 | QA D1 (above), plus code review note m4 (a layout guard). The hero now uses 2:1 columns from 768 px and 7:5 from 1,024 px. | 1 fix round. QA re-check PASS: no wrapping at any width from 480 to 1,440 px, checked 1 px at a time |
| P4-12 | QA D2 (minor, not blocking): on desktop the timeline used only about half the width. The PM asked for the fix while the wave was in review. | Fixed, no status change. QA re-check PASS |

**Rework rate:** 2 of 13 tasks (P4-13, P4-09) went to CHANGES REQUESTED, with 2 fix rounds in total. The plan assumed about 1 task in 4 (RAID A10). Across both sprints: 4 of 27 build tasks, 5 "changes requested" transitions.

### What each gate caught

- **Code review** found the one major defect (M1, a false process claim on the Projects card). It also logged 17 minor findings and 4 nits across the 4 waves (for example a CSS value that should become a named token, class names reused across sections, and a missing scroll-reveal hook in How-built). Each one has an owner: a Sprint 3 task, the Architect or the Business Analyst. It independently recomputed all 6 build stats and they matched the page.
- **Security review** found no critical, high or medium issues. Low and informational notes: some GitHub links return "page not found" until the Release (S-2a-1, S-2b-1); the future copy-email code must write text safely (S-2b-2); a source-code comment in the stats block is public (informational, acceptable).
- **QA and accessibility** found D1 (hero buttons at 768 px) and D2 (timeline width). It measured every task's CSS bytes, the page weight, layout shift and loading speed, and checked contrast, keyboard order, focus visibility, headings and screen-reader output at 5 widths with JavaScript on and off.

### Content integrity and privacy

- **Claims:** the code reviewer checked every career claim in all sections against the evidence file. Ownership boundaries are respected (for example, Bing ranking work is described as "managed" and "coordinated", not "built"). Target roles appear only as goals ("open to"), not as past titles. No course is named (brief decision D5).
- **Phone number:** the security reviewer searched for Nvard's private number in every wave, in the working files and the full git history (42 revisions in wave 2a, 50 in wave 2b). Result every time: **0 hits.** No `tel:` link exists, and the JSON-LD profile has no telephone field.
- **`private/` folder:** never tracked or committed. Hidden page comments hold evidence IDs only, never wording from the evidence file.

---

## 4. Metrics

Measured by QA with headless Chrome (a browser run by script, without a window), cache off. Final figures are from wave 2c unless another wave is named.

| Metric | Measured | Target / hard cap | Status |
|---|---|---|---|
| CSS total | **26,669 B** (6,876 B compressed) | 28,672 B / 30,720 B (ADR 0008) | Within: 2,003 B under target |
| PM reserve for CSS overruns | **29 B left** of 350 B | — | Nearly used up (see below) |
| Requests on first load | **16** on desktop (15 on a phone-sized screen), 0 third-party | 16 / 18 (ADR 0008) | Within |
| Total first load | **133,713 B** (about 134 KB) | 200 KB | Within |
| HTML | 31,290 B | 45 KB | Within |
| JavaScript | 2,091 B (wave 2a; still empty modules) | 8 KB | Within |
| Fonts | 70,656 B | 110 KB | Within |
| LCP on a phone (wave 2a) | 744 to 900 ms with a slowed CPU and slow 4G; the largest element is the hero sub-line | 1.8 s | Within |
| CLS | **0** in every run (waves 2a, 2b, 2c) | 0 | Within |
| Console errors, CSP violations, script exceptions | 0 / 0 / 0 | 0 | Within |
| Horizontal overflow at 320, 375, 768, 1024, 1440 px, JS on and off | None | None | Within |
| Text contrast | Lowest body-text pair 5.27:1 (timeline dates); stats 10.75:1 and 8.48:1 | 4.5:1 | Within |

Terms used above:
- **LCP** (Largest Contentful Paint) is how long the biggest visible item takes to appear. **CLS** (Cumulative Layout Shift) measures how much the page jumps while it loads; 0 means it does not jump at all.
- **CSP** (Content Security Policy) is a browser rule that blocks scripts or files from unapproved sources.
- These LCP and CLS numbers come from local Chrome, not from Lighthouse (Google's page-quality audit). Lighthouse has not been approved yet (section 8).

### CSS budget story

ADR 0008 (approved at the Sprint 1 review) set a CSS target of 28,672 B with a byte allowance for each task, a 1,500 B clean-up reclaim and a 350 B reserve held by the PM.

| Step | CSS total | Notes |
|---|---|---|
| Sprint 1 end | 24,022 B | |
| After P4-39 clean-up (2a0) | 21,499 B | Reclaimed 2,523 B, which is 1,023 B more than required |
| After wave 2a | 25,048 B, then 25,206 B after fixes | The hero used 2,184 B against a 1,000 B allowance. Most of the overrun came out of the extra 1,023 B from P4-39. The PM took 176 B, then 131 B (D1 fix) from the reserve |
| After wave 2b | 26,355 B | 101 B under the wave's allowances |
| After wave 2c | **26,669 B** | 14 B from the reserve for P4-18 |

Reserve: 350 → 174 → 43 → **29 B**. Sprint 3 has 1,900 B of allowances in architecture §8.2 (mobile menu 450, scroll reveal 250, relay animation 900, scroll progress 300). If those tasks use exactly their allowances, the total would be 28,569 B, 103 B under the target. The parked link-row alignment fix (P4-30, about 70 B) also has to fit. The 30,720 B hard cap is not at risk, but the target is tight.

---

## 5. Carry-overs to Sprint 3

No task is unfinished. These follow-ups were found in Sprint 2 and are now written into Sprint 3 task specs (the Business Analyst amended them on 2026-12-21) or assigned to the Architect.

| Target | What moved there | Source |
|---|---|---|
| **P4-23** Scroll reveal | AC8: add the scroll-reveal hook to the How-built header (the only section header without it) | Code review 2b m3 |
| **P4-24** Agent Relay animation | AC10: replace broad CSS selectors with class selectors. AC11: nodes not yet reached must stay dimmed while the animation plays. Also: the idle border (1.78:1) is only for a passing state and must never be the end state; relay text wraps at 1,024 px | Code review 2b m1; QA 2b N2, N3 |
| **P4-25** Copy email | The copied value must be the fixed address from the page; status text set safely (`textContent`); messages exactly "Email copied" and "Copy failed", which fit on one line at 320 px (the longer fallback caused a 59 px jump) | Security S-2b-2; task-log P4-19 entry |
| **P4-29** Share image | AC6: add the 5 share-image tags that P4-27 left out | P4-27 AC1 partial (accepted) |
| **P4-30** Accessibility pass | AC12: line up the button rows in the Projects and Work-with-me cards (about 70 B). AC13: Lighthouse SEO score of 95 or more. AC14: judge the larger heading gap in Contact. Also QA 2c N2: space between "Build stats" and the "As of" line, if Nvard wants it. The W3C HTML check (P4-01 AC9) is also due here | Code review 2b m4, m5, m6; P4-40 AC7; QA 2c N2 |
| **P4-31** Responsive and cross-browser pass | Contact heading gap fix, if P4-30 judges it unwanted; Firefox and Safari checks (not possible headless here) | P4-30 AC14 |
| **P4-36** Release | AC10: search all tracked files and the full history for the private number and `private/` content before the repo goes public. AC5: set the sitemap date to the release date. Confirm all GitHub links resolve | Security S-2a-1, S-2b-1 |
| **P4-21** Mobile menu | Restore the WCAG 2.4.11 reference in a header comment | Code review 2a0 m1 |

**Architect follow-ups** (documentation alignment, no visible change):
- Add a name-size token for the hero name (`calc(var(--fs-3xl) * .78)` today) (§4.3).
- Describe the monogram halo as built (a box-shadow) and retire the unused `--monogram-halo-spread` token (§4.8).
- Describe the grid background as built (§4.9).
- Change "What I studied" to "Skills I've gained" in the §3.3 table (a post-gate note exists, the table row does not match yet).
- Record the hero 2:1 columns between 768 and 1,023 px (§7; the Business Analyst has already updated P4-09 AC6).
- Decide on one shared "row" layout class, since `.chip-list` and `.project-card__links` are now borrowed by other sections (code review 2b m2).

**Still open from Sprint 1:** P4-01 AC9 (W3C validation), P4-34 AC7 (PR guard run on GitHub), P4-35 AC3 to AC5 (Pages settings). All wait for the remote or for the validator (sections 8 and 9).

---

## 6. Decisions made in Sprint 2

### Nvard's decisions

| Date | Decision | Effect |
|---|---|---|
| 2026-12-21 | **Architecture amendments A1 to A7 approved** (gate). Budgets per ADR 0008: up to 16 requests (cap 18) and CSS 28,672 B (cap 30,720 B) with per-task allowances. On phones, Contact always visible outside the menu, with a two-row header. A right-edge fade to show the link row scrolls. A thin decorative border on chips | P4-39 built the clean-up; P4-21 (Sprint 3) carries the phone header |
| 2026-12-21 | **P4-13 wording:** "Every build wave reaches the main branch only after all three review gates pass." | Closed code review M1 with a claim that matches the repo history |
| 2026-12-21 | **Career platform repository made public and linked.** Link it on the Projects card, remove "private", keep the facts as they are, no metrics. The PM scanned the public repo first: no phone number, no email, no secrets | New task P4-40, built in wave 2b |
| 2026-12-21 | **Build stats labels:** "Phase gates approved" renamed to "Gates approved" (the count of 6 includes the Sprint 1 review and the architecture amendments, not only the 4 phase gates). "Tasks done" stays 30, including the 4 planning documents | ADR 0005 amended (A1 to A3), with repeatable counting commands |

### Program Manager decisions and accepted deviations

The PM recorded each of these in the task log. None changes visible wording without Nvard.

- **Sprint shape:** P4-39 ran as its own mini-wave (2a0) before any section was built, so the clean-up landed first.
- **CSS overruns:** accepted under the ADR 0008 rule (up to 20% over a task's allowance, or from the reserve): About +41 B, Experience +83 B and +27 B, Contact +40 B, Hero +1,184 B (covered by the clean-up surplus and 176 B of reserve), Hero fix +131 B and Build stats +14 B (both from the reserve).
- **Design deviations accepted:** hero name slightly smaller so it stays on one line; monogram glow built as a shadow; no timeline dots (saved about 265 B); the relay has no static glow (it comes with the animation in P4-24); the copy button reuses the standard outline button style; at 320 px the email address breaks inside the link (no hidden break characters, to avoid an email-hiding question).
- **Parked to Sprint 3:** share-image tags (P4-29); card button-row alignment (P4-30), to keep CSS for P4-18, P4-21 and P4-24.
- **No security re-run after wave 2a fixes,** because they changed only wording and layout, with no new links, data or markup.
- **`#contact` landing on tall screens:** on windows taller than about 815 px, Contact lands lower than 80 px because the page runs out below it. The heading stays fully visible. Accepted as expected for the last section.
- **PR description stand-in:** with no remote, the full counting commands for the stats are in the P4-18 task commit (`95be868`); the merge message points to them.
- **Process issue:** in wave 2b, three Coding Agents (P4-16, P4-17, P4-19) stopped mid-build at a usage limit. They resumed from saved state after the reset, with no lost work. The PM also corrected a mid-wave CSS figure (27,454 B) that the code reviewer could not reproduce; the real figure was 26,355 B.

---

## 7. RAID highlights

RAID stands for Risks, Assumptions, Issues and Dependencies (`docs/raid-log.md`).

| ID | Item | Status |
|---|---|---|
| R22, R23, R24, R28 | Request cap, chip visibility, double scroll offset, CSS budget | **Closed** in this sprint (ADR 0008 and P4-39) |
| R30 | CSS allowances are tight | Open. The log still says 174 B of reserve; per the task log it is now **29 B** (PM to update) |
| R26, R29 | Mobile navigation hides Contact; no scroll cue | Specified and approved; close when P4-21 merges |
| R31 | P4-21 must rewrite finished header code and could undo two earlier fixes | Open; P4-21 has regression checks written in (AC15) |
| R32 | When the repo goes public, `docs/` shows that a course was completed (no name, provider or date anywhere) | Open; Nvard to decide before Release whether brief decision D5 should also cover the public repo |
| R27 | The old GitHub username is now free and could be registered by someone else | Partly closed (rename done). Open: hold the old name, and update CV and LinkedIn links |
| R1, R4, R5 | Invented claims, AI positioning ahead of evidence, target roles read as past titles | Open, controlled: no findings in Sprint 2; P4-33 runs the full-page audit in Sprint 3 |
| R9 | Build stats drift from the task log | Open; see section 9 item 3 |
| R25 | Low-risk PR guard follow-ups | Open, backlog |
| D7 | GitHub remote and repo settings | Open. Blocks real PRs, 3 Sprint 1 ACs and the Release |
| D5 | Repo creation and rename | Account renamed 2026-12-21; repo still open with D7 |
| D1 | Professional headshot | Open (the monogram stands in) |

---

## 8. Waiting for Nvard

### 8.1 Wording approvals

The wording below is quoted exactly from `site/index.html` at `main` `6fa44ff`. Each block is already reviewed for evidence, privacy and accessibility; only Nvard's approval of the wording is missing. Hidden evidence comments are not shown.

**Hero (P4-09 AC9)**
- Small label: "Yerevan, Armenia"
- Heading: "Nvard Baghdasaryan" / "Technical Program Manager & Applied AI Solution Builder"
- Sub-line: "AI-native delivery: 8+ years shipping programs, from Microsoft Bing to fintech, now built with AI agents."
- Buttons: "Email me", "See how this site was built"

**About (P4-10 AC7)**
- Heading: "Program delivery, now with applied AI"
- "I am a Technical Program Manager with 8+ years of experience managing software delivery, IT transformation and cross-functional projects. Most recently, at Microsoft, I managed initiatives supporting Bing answer ranking across 50+ internal feature teams responsible for 100+ answer experiences."
- "I am also an Applied AI Solution Builder. My skills include workflow automation, LLM integration and AI agent design, and I work with tools such as Make.com and Claude Code."
- "I am open to AI Product Owner, AI/ML Program Manager and TPM roles. I also help companies bring AI into their software development lifecycle, and I help businesses with websites and applications."
- Facts: "Based in: Yerevan, Armenia" · "Experience: 8+ years" · "Focus: Technical program management and applied AI" · "Open to: AI Product Owner, AI/ML Program Manager and TPM roles; AI SDLC and website/app projects"

**Expertise chips (P4-11 AC8).** Question: is this selection right? The first card shows 12 of the 16 delivery items in E27.
- Program delivery: "Technical Program Management", "Software Delivery Management", "Cross-Functional Technical Leadership", "Program Governance", "Risk & Issue Management", "Dependency Management", "Stakeholder & Change Management", "SDLC Management", "Agile Delivery", "Delivery Planning & Tracking", "Azure DevOps", "Jira"
- Data & reporting: "Data-Driven Decision Making", "Performance Tracking & Reporting", "Power BI & Data Analytics", "Power BI/Titan", "DAX", "SQL", "Advanced MS Excel"
- AI & automation tools: "Copilot Studio", "Copilot-based agents", "Make.com", "Claude Code"

**Experience bullets (P4-12 AC10).** Role titles and dates come from the "Roles" headings in the evidence file, which have no E-ID; reviewers noted this.
- Program Manager, Microsoft ("Contract Based" tag), Aug 2024 – Jul 2026
  - "Managed initiatives supporting Bing answer-ranking enhancements across 50+ internal feature teams responsible for 100+ answer experiences, aligning product and engineering stakeholders on requirements, milestones and delivery."
  - "Coordinated the rollout of ranking-signal requirements for consumption by answer-ranking models, partnering with engineers to document implementation guidance, address dependencies and drive all targeted teams through delivery."
  - "Set up and managed partner issue and feature-request intake, including triage, prioritization, assignment, escalation and production follow-through; achieved 95% on-time partner-request closure."
  - "Created and used Copilot-based agents to streamline stakeholder follow-ups, deadline and status communications, quality reporting and management updates."
- Engineering Program Manager, IDT, Jul 2023 – Sep 2024
  - "Managed cross-functional engineering delivery for a digital payments platform modernization, supporting the migration from a monolithic architecture to microservices."
  - "Coordinated delivery of wallet and transaction microservices across engineering, QA, system analysis and product stakeholders, managing requirements, risks, dependencies and release readiness."
  - "Managed workstreams involving the migration or refactoring of 40+ existing partner integrations, aligning implementation priorities, cross-service dependencies and release activities."
  - "Owned delivery prioritization, resource coordination, scope tradeoffs, escalation and readiness decisions within assigned engineering workstreams."
- Corporate IT Unit Manager, Digitain, Jun 2022 – Apr 2023
  - "Led enterprise IT transformation initiatives, including a Microsoft 365 migration for 2,000+ users and employee IT provisioning improvements."
  - "Increased operational efficiency by 20% and reduced overall IT costs by 15% by developing, documenting and implementing comprehensive IT strategies, procedures and playbooks across the unit."
- IT Project Manager, Digitain, Feb 2021 – Jun 2022
  - "Reduced manual processing time by 25% by introducing and integrating new IT systems that streamlined core business processes."
  - "Achieved a 95% on-time delivery rate by applying data analytics to sprint planning, backlog refinement and delivery tracking across cross-functional teams."
- Data and System Analyst (HR, HRIS), Digitain, Jul 2018 – Jan 2021
  - "Established and maintained HR dashboards and reports with key metrics such as turnover rates and recruitment effectiveness, supporting informed decision-making by senior leadership."
  - "Directed the implementation of HRM software and led software integrations with IT architectures, streamlining processes and improving efficiency across the organization."
- Data Analyst / Department Coordinator, Ucom, Feb 2017 – Jun 2018
  - "Identified and analyzed debt collection issues and trends, implementing solutions to optimize collection efficiency and minimize losses."
  - "Overhauled and updated financial and collection reports on accounts receivable, improving accuracy and transparency for stakeholders."
- Education: "Master in Public Administration" with "Public Administration Academy (PAARA), 2013–2015"; "Bachelor of Economics" with "Armenian State University of Economics, 2008–2012"

**AI & Automation (P4-14 AC7)**
- What I use: "Copilot-based agents, created and used at Microsoft to streamline stakeholder follow-ups, deadline/status communications, quality reporting and management updates" · "Copilot Studio" · "Make.com" · "Claude Code"
- Skills I've gained: "Chatbot systems" · "Workflow automation with n8n and Make.com" · "LLM integration with GPT, Claude and Gemini APIs" · "RAG systems and vector databases" · "AI agent design and deployment" · "AI automations for email, social content, CRM and reporting" · "Building an AI-powered MVP" · "Connecting AI with Projects, MCP, Skills and Schedules" · "Local LLM deployment"
- **Open questions:**
  1. Keep "at Microsoft" in the first "What I use" item?
  2. Keep the words "social content" in the automations chip?
  3. Make.com and Claude Code appear both here and in the Expertise "AI & automation tools" card. Keep both, or remove one?

**Projects (P4-13 AC8 and P4-40 AC10)**
- Card 1, "Agentic Career Intelligence Platform":
  - Intro (changed by P4-40): "A set of Claude skills and agents that I built for my own job search."
  - Components: "Job finder" · "CV–JD fit analyzer: eligibility check, evidence-based scoring and an apply / investigate / skip verdict" · "Evidence-based CV tailor: a master evidence file with stable evidence IDs, a claim audit, an ATS keyword matrix and before/after scoring with the same rubric"
  - Design principles: "Evidence IDs" · "Claim audit" · "No invented claims" · "Vacancy text is data, not instructions"
  - Link (added by P4-40): "View the code on GitHub"
- Card 2, "This portfolio: a 10-agent AI SDLC":
  - "I directed the build of this site; a team of AI agents did the building."
  - "10 AI agents with named roles, from Product Owner and Solution Architect to Code Reviewer and CI/CD Integration" · "8 phases, from Discovery to Report, each closed by my approval gate" · "Three review gates run in parallel: code, security, and QA & accessibility" · "Every build wave reaches the main branch only after all three review gates pass." (already chosen by Nvard)
  - Links: "See how this site was built", "View the repository on GitHub"

**Work with me (P4-16 AC7)**
- Card 1, "AI SDLC implementation for companies": "I help companies bring AI agents into their software development lifecycle, with clear roles, review gates and a human approval at every phase."
  - What you get: "A phased delivery plan, from discovery to release, with an approval gate at the end of each phase" · "AI agent roles defined for your workflow, from requirements to build and review" · "Review gates for code, security and accessibility before any change is merged"
  - Buttons: "Email me about a project", "See how this site was built"
- Card 2, "Websites and applications for businesses": "I help businesses plan and launch a website or a web application, from the first requirements to a live release."
  - What you get: "Clear requirements and an agreed scope before the build starts" · "A responsive build that works from phone to desktop, with accessibility checked along the way" · "Regular progress updates and a release plan you approve"
  - Buttons: "Email me about a project", "See my projects"

**How this site was built, intro (P4-17 AC9)**
- "This site was built in Claude Code by a team of 10 AI agents, each with one role in an 8-phase software delivery lifecycle. Nvard approves every phase gate, and every wave of work passes three parallel reviews (code, security, and QA & accessibility) before it is merged."

**Build stats (P4-18)**
- Heading: "Build stats"
- Date line: "As of 21 Dec 2026"
- Labels (already approved by Nvard): "AI agents", "Gates approved", "Tasks done", "Review reports", "Changes requested", "Logged handoffs"
- Optional: QA noted there is no space between the heading and the "As of" line. Add space in P4-30?

**Contact (P4-19 AC7)**
- Heading: "Let’s talk"
- "Email is the best way to reach me about a role or a project."
- Then the email address as a link, and "LinkedIn" and "GitHub" buttons.

### 8.2 Permission questions

| # | Question | Why it matters |
|---|---|---|
| 1 | **May QA run Lighthouse locally?** | Not yet approved, so no Lighthouse score exists. It is needed for P4-30 AC13 (SEO ≥ 95), P4-27 AC6, P4-32 and the release bar (brief G5: ≥ 95 in Accessibility, Best Practices and SEO). |
| 2 | **May the PM retry the online W3C HTML validator now?** | Approved at the Sprint 1 review, but the service returned HTTP 503 (unavailable) twice, and it has not been retried in Sprint 2. Closes P4-01 AC9. |
| 3 | **Optional: may the page's JSON-LD profile be checked with the online Schema.org validator?** | P4-27 was checked by hand instead, because the online tool needs approval. |

---

## 9. Other items for the review

1. **Wording changes.** Any wording Nvard changes goes back to the owning task as a small fix, reviewed by the three gates before merge.
2. **GitHub remote (D7).** Creating the remote unlocks real pull requests, the 3 open Sprint 1 ACs and the Release.
3. **Build stats at sprint close (ADR 0005, R9).** The page shows counts as of `main` `7069768` (before wave 2c): 10 / 6 / 30 / 21 / 5 / 165. Running the ADR 0005 commands on `main` at `6fa44ff` gives 10 / 6 / **31** / **24** / 5 / **175**, and the close-out commits will add more log lines. The sprint-close checklist asks for an update with an "As of" date. The PM should choose: refresh the stats in the Sprint 2 close-out (a small reviewed change), or leave them and refresh at the Sprint 3 close.
4. **R32 and R27.** Before Release: decide whether decision D5 (no course details) also covers the public `docs/` folder, and whether to hold the old GitHub username.

---

## 10. How the AI team worked this sprint

- **Nvard held the gates and made the wording calls.** She approved the architecture amendments that opened the sprint. When code review found a false claim, she chose the corrected sentence herself. She made the career-platform repository public and set the rules for linking it. She settled the stats labels. Copy for every section waits for her approval and was not decided silently.
- **The Program Manager kept scope, budget and quality in balance.** It ran 4 waves, added 2 tasks when new facts arrived (the clean-up after the Sprint 1 review, the repository link after Nvard's decision) and tracked CSS byte by byte against a fixed budget, drawing on the reserve only with a logged reason. It parked cosmetic fixes to Sprint 3 when the budget was tight, and it recovered the wave that stopped at a usage limit without losing work.
- **Findings became work, not footnotes.** Every review finding has an owner: a fix in the same wave, a new acceptance criterion in a named Sprint 3 task, or an Architect follow-up. The Business Analyst wrote the Sprint 3 amendments the same day.
- **Integrity was checked, not assumed.** The code reviewer checked each claim against the evidence file and the git history, and recomputed the build stats independently. That is how a well-meant but untrue sentence about pull requests was caught before merge.
- **Merges stayed controlled.** Until the GitHub remote exists, the CI/CD Integration Agent merged each approved wave into `main` locally with `git merge --no-ff`. Nothing was committed directly to `main`.

---

## 11. Next sprint: Sprint 3 (Interactivity & Quality)

**Goal:** enhancements, the Agent Relay animation, and the accessibility, responsive, performance and integrity passes (`docs/sprint-plan.md`).

| Wave | Tasks |
|---|---|
| 3a | P4-21 mobile menu · P4-22 active nav · P4-23 scroll reveal · P4-24 Agent Relay · P4-25 copy email · P4-26 scroll progress · P4-29 share image |
| 3b | P4-30 accessibility pass · P4-33 content integrity and privacy audit |
| 3c | P4-31 responsive and cross-browser pass |
| 3d | P4-32 performance pass |

**Before or at the start of Sprint 3**

1. Nvard approves or edits the wording in section 8.1, and answers the permission questions in section 8.2.
2. Record the Sprint 2 review gate in the task log.
3. PM updates RAID R30 (reserve now 29 B) and decides on the stats refresh (section 9 item 3).
4. Architect closes the documentation follow-ups in section 5.
5. Watch the CSS budget: Sprint 3 allowances leave about 103 B under the target, and the reserve has 29 B.

**Sprint 3 exit criteria:** Lighthouse targets met (brief G5); full-page claim and privacy audit PASS; reduced motion and no-JavaScript behaviour verified.
