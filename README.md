# Nvard Baghdasaryan · Portfolio

Personal portfolio of a Technical Program Manager and Applied AI Solution Builder, built through a governed, 10-agent AI delivery process.

**Live site:** https://nvardbaghdasaryan.github.io/

This repository holds **two projects in one**:

1. **The product:** a single-page portfolio website for Nvard Baghdasaryan, based in Yerevan, Armenia.
2. **The process:** a full software development life cycle (SDLC: the steps from idea to release) run by a team of 10 AI agents in Claude Code. Nvard is the accountable human owner. She set the scope, made every content and design decision, and approved every phase gate. No phase started without her sign-off.

The site is the deliverable. The way it was delivered is the case study: program management applied to an AI team.

---

## 1. The portfolio

**What it is.** A dark, single-page site that presents Nvard as a Technical Program Manager with Microsoft-scale delivery experience and as an Applied AI Solution Builder. Its main call to action is to email her.

**Sections:** Hero · About me · Expertise · Experience · Projects · AI & Automation · Work with me · How this site was built · Education & Certifications · Let's talk (contact).

**Stack**

- Vanilla HTML5, CSS3 (custom properties for design tokens) and JavaScript modules. No frameworks, no npm packages, no build step ([ADR 0001](docs/adr/0001-vanilla-stack-no-framework.md)).
- Self-hosted fonts, no third-party requests ([ADR 0004](docs/adr/0004-font-loading.md)).
- Hosted on GitHub Pages. A GitHub Actions workflow publishes **only the `site/` folder**, so docs and agent files never go to the web server ([ADR 0003](docs/adr/0003-hosting-and-deployment.md), [`pages.yml`](.github/workflows/pages.yml)).
- A pull-request check, "Privacy and CSP guard", blocks private data and unsafe code before merge ([`checks.yml`](.github/workflows/checks.yml)).

**Quality bar**

- Accessibility: WCAG 2.2 AA (the international web accessibility standard).
- Motion respects the "reduce motion" system setting.
- All content is readable with JavaScript turned off. JavaScript only adds enhancements.
- Layouts tested from 320 px to 1920 px wide.
- Strict Content Security Policy (CSP: a browser rule listing what the page may load). It starts from `default-src 'none'` and allows only the site's own files.
- Size and speed budgets set by the architecture and enforced by QA ([ADR 0008](docs/adr/0008-budget-revision-after-sprint-1.md)).

---

## 2. The SDLC

Nvard's team structure:

```text
                 Nvard Baghdasaryan
                  Human Product Owner
                          │
                   Program Manager
                          │
      ┌───────────────────┼──────────────────┐
      │                   │                  │
  Discovery           Development        Verification
      │                   │                  │
 Product Owner       Coding Agent       Code Reviewer
 Architect                              Security Reviewer
 Business Analyst                       QA Agent
                          │
                       Release
                          │
                    CI/CD Agent
                    Summary Agent
```

Nvard is the Product Owner of record. The main Claude Code session acts as the Program Manager: it hands work to the other agents and records every handoff in the [task log](docs/task-log.md).

### Phases and gates

A **gate** is a checkpoint at the end of a phase. Work stops until Nvard approves it, and each approval is a `GATE | … | APPROVED` line in the task log.

| Phase | Gate artifact |
|---|---|
| 0 Discovery | [Product brief](docs/product-brief.md) |
| 1 Architecture | [Architecture](docs/architecture.md) + [ADRs](docs/adr/) (Architecture Decision Records) |
| 2 Requirements | [Backlog](docs/backlog/README.md): one file per task, with Given/When/Then acceptance criteria |
| 3 Planning | [Sprint plan](docs/sprint-plan.md) + [RAID log](docs/raid-log.md) (Risks, Assumptions, Issues, Dependencies) |
| 4–5 Build + Verify | Per sprint: all tasks DONE, then a sprint review with Nvard |
| 6 Release | Live site URL ([release checklist](docs/release-checklist.md)) |
| 7 Report | README, CHANGELOG, final status report |

### How a task moves

```text
TODO → IN PROGRESS → IN REVIEW → (CHANGES REQUESTED ↺) → DONE
```

- Tasks are built in **waves**: a group of independent tasks built in parallel by separate Coding Agents on one branch.
- Each wave goes through **three review gates in parallel**: Code Review, Security Review, and QA & Accessibility.
- Each gate writes one report per wave with a separate **PASS or FAIL for every task**. A FAIL sends back only that task.
- Only when all three gates pass is the wave merged into `main`. Before the GitHub remote existed, a local merge commit stood in for each pull request. Since release, `main` is protected and changes arrive through real pull requests.

**Definition of Done:** every acceptance criterion met; PASS from all three gates; merged through a pull request (never committed straight to `main`); task log updated.

**Human in the loop.** Agents never decide scope, content or design on their own. Those decisions go to Nvard and are logged as `DECISION` lines. Agents also never create GitHub resources, push, or change settings without her explicit OK.

**Content integrity.** Every career claim on the site traces to an evidence ID in a private, gitignored evidence file. Nothing may be invented: no metrics, employers, titles, dates or testimonials. Reviewers check this, and the evidence file is never committed.

---

## 3. The agents

| # | Agent | Phase | What it does | Owns |
|---|---|---|---|---|
| 1 | [Product Owner](.claude/agents/product-owner.md) | 0 Discovery | Turns Nvard's interview answers into the product brief: vision, audience, goals, metrics, scope | `docs/product-brief.md` |
| 2 | [Solution Architect](.claude/agents/solution-architect.md) | 1 Architecture | Designs the technical blueprint (structure, design tokens, budgets) and records decisions as ADRs | `docs/architecture.md`, `docs/adr/` |
| 3 | [Business Analyst](.claude/agents/business-analyst.md) | 2 Requirements | Breaks the brief and architecture into small, testable tasks with Given/When/Then criteria | `docs/backlog/` |
| 4 | [Program Manager](.claude/agents/program-manager.md) | 3 Planning + all | Plans sprints and dependencies, assigns work, routes it through the gates, keeps the logs | sprint plan, task log, RAID log |
| 5 | [Coding Agent](.claude/agents/coding-agent.md) | 4 Build | Implements exactly one task to its acceptance criteria; several run in parallel | source code in `site/` |
| 6 | [Code Reviewer](.claude/agents/code-reviewer.md) | 5 Verify | Checks code against the criteria, architecture and conventions, and every claim against the evidence | `docs/reviews/` |
| 7 | [Security Reviewer](.claude/agents/security-reviewer.md) | 5 Verify | Audits for secrets, personal-data exposure, unsafe code and third-party resources | `docs/security-reviews/` |
| 8 | [QA & Accessibility](.claude/agents/qa-accessibility.md) | 5 Verify | Tests in a real browser across widths, by keyboard, with JS off and reduced motion, against WCAG and budgets | `docs/qa/` |
| 9 | [CI/CD Integration Agent](.claude/agents/cicd-integration.md) | 6 Release | Handles branches, commits and pull requests, and the GitHub Pages deployment | git, `.github/` |
| 10 | [Project Summary Agent](.claude/agents/project-summary.md) | 7 Report | Writes the sprint status reports, CHANGELOG and this README in plain language | `README.md`, `docs/status/`, `CHANGELOG.md` |

---

## 4. Project report

### Timeline

| Date | Milestone |
|---|---|
| 2026-12-19 | Sprint 0 (setup) done. Phases 0–3 approved: brief, architecture, backlog, sprint plan. Sprint 1 started |
| 2026-12-21 | Sprint 1 review approved, plus architecture amendments. Sprint 2 built and approved |
| 2026-12-22 | Sprint 3 approved. Nvard's redesign (wave 4a) and release prep. First push; site live |

### Sprints and waves

- **Sprint 1, Foundation:** accessible page shell, design tokens, fonts, navigation, footer and the pull-request guard. 14 of 14 tasks DONE ([report](docs/status/sprint-1.md)).
- **Sprint 2, Content:** every section filled with evidence-backed copy, readable without JavaScript. 13 of 13 tasks DONE ([report](docs/status/sprint-2.md)).
- **Sprint 3, Interactivity & Quality:** mobile menu, scroll effects, the Agent Relay animation, share image, then full accessibility, responsive, performance and claim audits. 12 of 12 tasks DONE, none sent back ([report](docs/status/sprint-3.md)).
- **Wave 4a and release prep:** Nvard reviewed the page and asked for a redesign of the hero, About, Experience and Projects, a new Education & Certifications section, and a simpler contact block. Two follow-up tasks covered the share image and an email fallback. All went through the same three gates.
- **Release:** Nvard created the repository and set up GitHub Pages and branch protection. A privacy scan of every tracked file and all commits found no private data before the first push.

### Build stats

Counted on 2026-12-22 at `main` commit `30cc4bd`, using the commands in [ADR 0005](docs/adr/0005-build-stats-data.md) (amendment A3). The site's own stats were counted earlier, at the release commit, so they are slightly lower.

| Stat | Value |
|---|---|
| AI agents | 10 |
| Gates approved | 8 (4 phase gates, 3 sprint reviews, 1 architecture amendment) |
| Tasks done | 48 (4 planning documents, 43 build tasks, 1 sprint close-out) |
| Review reports | 55 |
| Changes requested | 6 |
| Logged handoffs | 283 |
| Commits in `main` history (`git rev-list --count main`) | 121 |

One task was cancelled by Nvard's decision (P4-15). The release task (P4-36) stays open until the live checks are done.

### What the review loop caught

Six times a task went back for changes:

- **Pull-request guard (P4-38):** code review found a narrow case where the guard could let a file through. The reviewer passed it with a recommendation; the PM chose to fix it before merge.
- **Header and navigation (P4-07, twice):** the name link in the header could take keyboard focus while off-screen (code review fail), then a current-section marker overlapped the Contact button (QA).
- **Hero (P4-09):** a layout ratio defect found by QA, plus a code review fix.
- **Projects (P4-13):** wording sent to Nvard, who chose the final sentence.
- **Redesign (P4-42):** internal tool names showed on the page against a brief decision. Code review failed it; it was fixed and re-reviewed.

Every merged task ended with PASS from all three gates. Minor findings were fixed or logged.

### Quality at release

From the latest QA reports ([wave 4a](docs/qa/wave-4a.md), [P4-45](docs/qa/P4-45.md), [release](docs/qa/release.md)):

| Measure | Result | Budget |
|---|---|---|
| CSS | 33,766 B (about 33.8 KB) | 34,816 B (34 KB) cap |
| JavaScript | 5,680 B (about 5.7 KB) | 8 KB target, 15 KB cap |
| HTML | 39,378 B | 45 KB target |
| Requests on first load | 14 (15 with the favicon), 0 third-party | 18 cap |
| CLS (how much the page jumps while loading) | 0 | 0.01 cap |
| LCP (time until the largest item appears) | about 0.6 s, measured in Sprint 3 before the redesign | 2.5 s cap |

The CSS cap was raised by Nvard during the redesign (ADR 0008 decision, logged 2026-12-22).

### Known, accepted limitations

- At 200% text-only zoom on very small phones, the header name causes a little sideways scroll (RAID I5). All WCAG AA cases pass.
- With JavaScript off on small screens, a focused nav link can sit partly under the edge fade (RAID I4). AA is met.
- Under reduced motion, the Agent Relay shows without its glow. The mobile menu closes instantly.
- Firefox and real phones were not tested by agents. Desktop Safari is covered by Nvard's manual checklist.

### What's next

- **Live checks are in progress:** link checks, SEO and accessibility spot-checks, speed on the live URL, validator, Safari with VoiceOver, and a link-preview check ([release checklist](docs/release-checklist.md), stage C).
- Tag `v1.0.0` and approve the Phase 6 (Release) gate.
- Publish the CHANGELOG and final status report, then the Phase 7 (Report) gate.

---

## 5. Repository map

```text
site/                 The website (the only folder published)
  index.html
  assets/css/  js/  fonts/  img/
docs/
  product-brief.md    Phase 0
  architecture.md     Phase 1
  adr/                Architecture Decision Records
  backlog/            Phase 2: one file per task
  sprint-plan.md      Phase 3
  task-log.md         Every handoff and gate approval
  raid-log.md         Risks, Assumptions, Issues, Dependencies
  reviews/            Code review reports
  security-reviews/   Security review reports
  qa/                 QA & accessibility reports
  status/             Sprint status reports
  release-checklist.md
.claude/agents/       The 10 agent definitions
.github/              Deploy and pull-request check workflows
design/og/            Generator for the social share image
CLAUDE.md             Team conventions every agent follows
```

## 6. Run locally

No install or build is needed. From the repository root:

```sh
cd site
python3 -m http.server 8080 --bind 127.0.0.1
```

Then open http://127.0.0.1:8080/ in a browser.

---

## Contact

To get in touch, use the [contact section of the site](https://nvardbaghdasaryan.github.io/#contact).

The site content, career details and wording are Nvard Baghdasaryan's own.
