# Sprint Plan (Phase 3)

| Field | Value |
|---|---|
| Owner | Program Manager (main session) |
| Status | APPROVED 2026-12-19 by Nvard (S1 per-wave reviews; S2 live sprint reviews) |
| Scope | 35 active backlog tasks (P4-15 cancelled per D5) in 3 build sprints + Release |
| Inputs | `docs/backlog/README.md`, `docs/architecture.md`, `docs/raid-log.md` |

## 1. Summary

| Sprint | Goal | Tasks | Exit criteria (sprint review with Nvard) |
|---|---|---|---|
| **1 Foundation** | A styled, empty, accessible page shell with navigation and footer, and the PR guard running | 12 | Shell renders at 320–1440 px with tokens and fonts; header/nav/footer pass all 3 reviews; PR guard blocks `private/` and phone patterns |
| **2 Content** | Every section filled with evidence-backed copy, readable with JS off | 11 | All sections present; every claim traced to an evidence ID; Nvard approves About and Services wording |
| **3 Interactivity & Quality** | Enhancements, Agent Relay, and the accessibility, responsive, performance and integrity passes | 11 | Lighthouse targets met (G5); full-page claim and privacy audit PASS; reduced-motion and no-JS verified |
| **Release** (Phase 6) | Live site at nvardbaghdasaryan.github.io | 1 (P4-36) | Nvard has renamed the account and repo; deploy succeeds; Nvard approves the live URL |

## 2. Dependency graph

The critical path is highlighted (violet border).

```mermaid
graph TD
  subgraph S1["Sprint 1: Foundation"]
    P4_01["P4-01 Document shell, site/ scaffold and"]
    P4_02["P4-02 Design tokens"]
    P4_03["P4-03 Self-hosted fonts and license"]
    P4_04["P4-04 Base styles: @font-face, reset, ty"]
    P4_05["P4-05 Layout primitives: container, sect"]
    P4_06["P4-06 Shared components: button, card, c"]
    P4_07["P4-07 Site header and primary navigation"]
    P4_08["P4-08 Footer"]
    P4_20["P4-20 JS module skeleton and main.js orc"]
    P4_28["P4-28 Favicon set from the NB monogram"]
    P4_34["P4-34 PR guard workflow"]
    P4_35["P4-35 GitHub Pages deploy workflow and r"]
  end
  subgraph S2["Sprint 2: Content"]
    P4_09["P4-09 Hero with headline, CTAs, NB monog"]
    P4_10["P4-10 About section with fact list"]
    P4_11["P4-11 Expertise: three skill cards"]
    P4_12["P4-12 Experience timeline"]
    P4_13["P4-13 Projects: Agentic Career Intellige"]
    P4_14["P4-14 AI & Automation section"]
    P4_16["P4-16 Work with me"]
    P4_17["P4-17 How this site was built: intro, st"]
    P4_18["P4-18 How this site was built: build sta"]
    P4_19["P4-19 Contact section"]
    P4_27["P4-27 SEO and social head: icons links, "]
  end
  subgraph S3["Sprint 3: Interactivity & Quality"]
    P4_21["P4-21 Mobile menu"]
    P4_22["P4-22 Active section highlight"]
    P4_23["P4-23 Scroll reveal"]
    P4_24["P4-24 Agent Relay signature animation"]
    P4_25["P4-25 Copy email button"]
    P4_26["P4-26 CSS-only scroll progress bar and s"]
    P4_29["P4-29 Open Graph share image"]
    P4_30["P4-30 Accessibility hardening pass"]
    P4_31["P4-31 Responsive and cross-browser pass"]
    P4_32["P4-32 Performance and budget pass"]
    P4_33["P4-33 Full-page content integrity and pr"]
  end
  subgraph S4["Release"]
    P4_36["P4-36 Release checklist, including the a"]
  end
  P4_01 --> P4_02
  P4_01 --> P4_03
  P4_02 --> P4_04
  P4_03 --> P4_04
  P4_02 --> P4_05
  P4_02 --> P4_06
  P4_04 --> P4_07
  P4_05 --> P4_07
  P4_06 --> P4_07
  P4_05 --> P4_08
  P4_04 --> P4_09
  P4_05 --> P4_09
  P4_06 --> P4_09
  P4_04 --> P4_10
  P4_05 --> P4_10
  P4_05 --> P4_11
  P4_06 --> P4_11
  P4_04 --> P4_12
  P4_05 --> P4_12
  P4_05 --> P4_13
  P4_06 --> P4_13
  P4_05 --> P4_14
  P4_06 --> P4_14
  P4_05 --> P4_16
  P4_06 --> P4_16
  P4_04 --> P4_17
  P4_05 --> P4_17
  P4_17 --> P4_18
  P4_04 --> P4_19
  P4_05 --> P4_19
  P4_06 --> P4_19
  P4_01 --> P4_20
  P4_07 --> P4_21
  P4_20 --> P4_21
  P4_07 --> P4_22
  P4_20 --> P4_22
  P4_20 --> P4_23
  P4_11 --> P4_23
  P4_17 --> P4_24
  P4_20 --> P4_24
  P4_19 --> P4_25
  P4_20 --> P4_25
  P4_07 --> P4_26
  P4_01 --> P4_27
  P4_28 --> P4_27
  P4_27 --> P4_29
  P4_07 --> P4_30
  P4_14 --> P4_30
  P4_16 --> P4_30
  P4_26 --> P4_30
  P4_30 --> P4_31
  P4_31 --> P4_32
  P4_27 --> P4_32
  P4_28 --> P4_32
  P4_09 --> P4_33
  P4_14 --> P4_33
  P4_16 --> P4_33
  P4_19 --> P4_33
  P4_34 --> P4_35
  P4_35 --> P4_36
  classDef crit stroke:#9D8CFF,stroke-width:3px
  class P4_02,P4_07,P4_01,P4_04,P4_30,P4_31,P4_26,P4_32 crit
```

**Critical path (8 tasks):** P4-01 → P4-02 → P4-04 → P4-07 → P4-26 → P4-30 → P4-31 → P4-32, then the Release (P4-36). Any delay on these delays the release; every other task has slack.

## 3. Sprint detail and parallel lanes

Work runs in **waves**. Inside a wave, tasks are built at the same time by separate Coding Agents. A wave starts when the tasks it depends on are merged.

### Sprint 1: Foundation

| Wave | Parallel lanes (one Coding Agent each) | Why this order |
|---|---|---|
| 1a | **P4-01** document shell and file ownership · **P4-28** favicon set · **P4-34** PR guard workflow | No dependencies; separate files |
| 1b | **P4-02** tokens · **P4-03** fonts · **P4-20** JS skeleton · **P4-35** Pages deploy workflow | All need only P4-01 (P4-35 needs P4-34) |
| 1c | **P4-04** base styles · **P4-05** layout · **P4-06** components | Need tokens (and fonts for P4-04) |
| 1d | **P4-07** header and nav · **P4-08** footer | Need base, layout and components |

### Sprint 2: Content

| Wave | Parallel lanes | Notes |
|---|---|---|
| 2a0 | **P4-39** Sprint 1 cleanup (tokens, single scroll offset, chip border, comment trim) | Added 2026-12-21 after the Sprint 1 review; own branch `feature/wave-2a0`, merges before 2a (ADR 0008, §8.2) |
| 2a | **P4-09** Hero · **P4-10** About · **P4-11** Expertise · **P4-12** Experience (L) · **P4-13** Projects · **P4-14** AI & Automation | Each writes only inside its own labelled `index.html` region (P4-01) |
| 2b | **P4-40** ACIP repo link (added 2026-12-21) · **P4-16** Services · **P4-17** How built · **P4-19** Contact · **P4-27** SEO head | |
| 2c | **P4-18** build stats | Needs P4-17; stats filled at sprint close (ADR 0005) |

### Sprint 3: Interactivity & Quality

| Wave | Parallel lanes | Notes |
|---|---|---|
| 3a | **P4-21** mobile menu · **P4-22** active nav · **P4-23** scroll reveal · **P4-24** Agent Relay · **P4-25** copy email · **P4-26** scroll progress · **P4-29** OG image | One JS module per task; no shared files |
| 3b | **P4-30** accessibility pass · **P4-33** content integrity and privacy audit | Whole-page passes |
| 3c | **P4-31** responsive and cross-browser pass | After accessibility fixes |
| 3d | **P4-32** performance pass | Last; measures the finished page |

## 4. Working rules

- **Parallelism cap:** at most 4 Coding Agents at once. Wider waves (2a, 3a) run in two batches, largest tasks first (P4-12 starts first).
- **Same-file rule (RAID R16):** tasks that touch `index.html` or a shared CSS file are built in parallel but **merged one at a time**, each rebased on the latest branch. A Coding Agent never edits outside the region it owns.
- **Review routing:** each task's three reviews (Code, Security, QA & Accessibility) run in parallel. Any FAIL → CHANGES REQUESTED → fix → re-review. A task is DONE only with three PASS reports.
- **Sprint close checklist:** (1) all sprint tasks DONE or explicitly carried over, (2) build stats updated in the HTML with an "As of" date (ADR 0005), (3) RAID log reviewed, (4) Project Summary Agent writes `docs/status/sprint-<n>.md`, (5) sprint review with Nvard, who sees the site running locally.
- **Escalation:** any change to scope, content wording or design goes to Nvard; it is never decided silently.

## 5. Capacity and effort assumptions

| Item | Assumption |
|---|---|
| Size → effort | S ≈ 1 Coding Agent run; M ≈ 1–2 runs; L ≈ 2–3 runs |
| Review load | 35 tasks × 3 gates = **105 review runs** at minimum (see gate decision S1) |
| Rework | Plan for about 1 in 4 tasks needing one CHANGES REQUESTED cycle |
| Human time | Nvard: about 20–30 minutes per sprint review, plus copy approvals in Sprint 2 |

## 6. Decisions for Nvard at the Phase 3 gate

| # | Decision | Options | Recommendation |
|---|---|---|---|
| S1 | Review granularity | **(a) Per task:** 1 PR and 3 reviews per task (105+ review runs; slowest, the most visible audit trail). **(b) Per wave:** 1 PR per wave, the 3 reviewers still judge every task's ACs separately, one report per gate per wave listing each task ID (~36 review runs) | **(b)** keeps the per-task verdicts and the 3 gates but cuts review cost by about two thirds |
| S2 | Sprint review format | Review each sprint live with me in this chat (local preview), or receive the status report and approve in writing | Live, with the built-in browser preview |
| S3 | Approve the sprint plan | Approve / change | Approve |
