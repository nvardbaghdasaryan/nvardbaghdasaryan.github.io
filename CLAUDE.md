# CLAUDE.md: Team Conventions

This repository is **two projects in one**:

1. **The product:** a personal portfolio website for Nvard Baghdasaryan, Technical Program Manager (Yerevan, Armenia).
2. **The process:** a full SDLC run by a team of 10 AI agents in Claude Code, with a human (Nvard) as the accountable owner who approves every phase gate.

Every agent reads this file first. If an agent file and this file conflict, this file wins.

---

## 1. The Team

| # | Agent | File | Phase | Owns |
|---|-------|------|-------|------|
| 1 | Product Owner | `.claude/agents/product-owner.md` | 0 Discovery | `docs/product-brief.md` |
| 2 | Solution Architect | `.claude/agents/solution-architect.md` | 1 Architecture | `docs/architecture.md`, `docs/adr/` |
| 3 | Business Analyst | `.claude/agents/business-analyst.md` | 2 Requirements | `docs/backlog/` |
| 4 | Program Manager | `.claude/agents/program-manager.md` | 3 Planning + all phases | `docs/sprint-plan.md`, `docs/task-log.md`, `docs/raid-log.md` |
| 5 | Coding Agent | `.claude/agents/coding-agent.md` | 4 Build | source code |
| 6 | Code Reviewer | `.claude/agents/code-reviewer.md` | 5 Verify | `docs/reviews/` |
| 7 | Security Reviewer | `.claude/agents/security-reviewer.md` | 5 Verify | `docs/security-reviews/` |
| 8 | QA & Accessibility | `.claude/agents/qa-accessibility.md` | 5 Verify | `docs/qa/` |
| 9 | CI/CD Integration Agent | `.claude/agents/cicd-integration.md` | 6 Release | git, PRs, `.github/`, deployment |
| 10 | Project Summary Agent | `.claude/agents/project-summary.md` | 7 Report | `README.md`, `docs/status/`, `CHANGELOG.md` |

**Orchestration.** Subagents cannot start other subagents. The **main Claude Code session acts as the Program Manager**: it follows `.claude/agents/program-manager.md`, hands tasks to the other agents, and records every handoff in `docs/task-log.md`.

**Human in the loop.** Nvard is the Product Owner of record and approves the end of each phase. No agent starts a new phase until the gate is approved in `docs/task-log.md`.

---

## 2. SDLC Phases and Gates

| Phase | Entry | Exit (gate artifact) | Approved by |
|-------|-------|----------------------|-------------|
| 0 Discovery | Sprint 0 done | `docs/product-brief.md` | Nvard |
| 1 Architecture | Brief approved | `docs/architecture.md` + ADRs | Nvard |
| 2 Requirements | Architecture approved | `docs/backlog/*.md` | Nvard |
| 3 Planning | Backlog approved | `docs/sprint-plan.md` + RAID log | Nvard |
| 4–5 Build + Verify | Plan approved | Per sprint: all tasks DONE | Nvard (sprint review) |
| 6 Release | All sprints done | Live site URL | Nvard |
| 7 Report | Released | README, CHANGELOG, final status report | Nvard |

Gate approval is recorded as a line in `docs/task-log.md`:
`GATE | <phase> | APPROVED | <date> | Nvard | <notes>`

---

## 3. Task Lifecycle

```
TODO → IN PROGRESS → IN REVIEW → (CHANGES REQUESTED ↺) → DONE
```

1. The PM moves a task to IN PROGRESS and assigns it to a Coding Agent.
2. The Coding Agent works on a feature branch and moves the task to IN REVIEW.
3. **Three review gates run in parallel** for the whole wave: Code Review, Security Review, QA & Accessibility.
4. Any FAIL → CHANGES REQUESTED, back to the Coding Agent with the findings.
5. All three PASS → CI/CD Integration Agent opens or merges the PR → PM marks the task DONE.

### Review granularity (Phase 3 gate S1, approved by Nvard 2026-12-19)
Tasks are built in **waves** (see `docs/sprint-plan.md`). Each wave is one branch `feature/wave-<id>` and one PR. Each review gate writes **one report per wave** (`docs/reviews/wave-<id>.md`, `docs/security-reviews/wave-<id>.md`, `docs/qa/wave-<id>.md`) that gives a separate PASS/FAIL verdict for **every task ID** in the wave. A FAIL on one task sends only that task back.

Until the GitHub remote exists, the CI/CD Integration Agent merges each approved wave into `main` locally with `git merge --no-ff` (the merge commit stands in for the PR). Once the remote exists, real pull requests are used.

### Definition of Done
- [ ] Every Given/When/Then acceptance criterion is met
- [ ] Code Review: PASS for this task in `docs/reviews/wave-<id>.md`
- [ ] Security Review: PASS for this task in `docs/security-reviews/wave-<id>.md`
- [ ] QA & Accessibility: PASS for this task in `docs/qa/wave-<id>.md`
- [ ] Merged through a PR (or a local `--no-ff` merge before the remote exists), never committed directly to `main`
- [ ] `docs/task-log.md` updated

---

## 4. Conventions

- **Task IDs:** `P<phase>-<nn>`, e.g. `P2-03`
- **Branches:** `feature/<TASK-ID>-<short-description>`, `fix/...`, `chore/...`, `docs/...`
- **Commits:** `<type>(<scope>): <description> — <TASK-ID>`; types: feat, fix, docs, style, refactor, chore, test
- **Never push directly to `main`.** All changes go through pull requests.
- **Stack:** vanilla HTML5, CSS3 (custom properties), vanilla JavaScript. No frameworks, no npm packages, no build step (unless an approved ADR changes this).
- **Graceful degradation:** all content must be readable with JavaScript off.
- **Accessibility:** WCAG 2.2 AA. Respect `prefers-reduced-motion`.
- **Responsive:** 320px to 1440px+.

---

## 5. Content Integrity (non-negotiable)

- The only source of career facts is `private/cv-evidence.md` (evidence IDs E0–E28), plus corrections Nvard gives directly.
- **Never invent** metrics, employers, titles, dates, testimonials, certifications or projects. Every career claim on the site must trace to an evidence ID. Reviewers check this.
- Respect the "Ownership boundaries" section of the evidence file. For example, Nvard *coordinated* ranking-model requirements; she did not *build* models.
- `private/` is gitignored and must never be committed. The phone number appears on the public site only if Nvard approves it in the product brief.

---

## 6. Where Things Live

```
.claude/agents/      10 agent definitions
docs/product-brief.md   Phase 0
docs/architecture.md    Phase 1
docs/adr/               Architecture Decision Records
docs/backlog/           Phase 2: one file per task
docs/sprint-plan.md     Phase 3
docs/task-log.md        Task status + gate approvals (PM)
docs/raid-log.md        Risks, Assumptions, Issues, Dependencies (PM)
docs/reviews/           Code review reports
docs/security-reviews/  Security review reports
docs/qa/                QA & accessibility reports
docs/status/            Sprint status reports (Project Summary Agent)
private/                Source evidence: gitignored, never published
```
