# Sprint 1 Status Report: Foundation

| Field | Value |
|---|---|
| Sprint | 1 of 3 build sprints (Foundation) |
| Period | 2026-12-19 to 2026-12-20 |
| Product owner | Nvard Baghdasaryan (approves every phase gate and sprint review) |
| Prepared by | Project Summary Agent, from `docs/task-log.md`, `docs/raid-log.md`, the 12 wave review reports and `git log` |
| Status of this report | Input for the Sprint 1 review with Nvard |
| Overall status | **GREEN** for delivery and quality. **AMBER** for two size budgets and for items that need the GitHub remote |

---

## 1. Summary

**Sprint goal:** "A styled, empty, accessible page shell with navigation and footer, and the PR guard running" (`docs/sprint-plan.md`).

**Result: goal met.** All 12 planned tasks and the 2 tasks added during the sprint are DONE. Each one passed all three review gates (code, security, QA and accessibility) and reached `main` through a merge commit.

**What exists now**

- **Design tokens and palette.** A single file of named values (colours, spacing, type sizes) using the approved palette "A Ultraviolet Signal". QA checked 24 colour pairs, and every pair matched the contrast ratios planned in the architecture.
- **Fonts.** Space Grotesk and Inter are hosted on the site itself (no third-party font service). The licence file is included. The two font files total 70,656 bytes.
- **Base, layout and component styles.** These cover typography, the keyboard focus ring, the skip link, the page container, sections, grids, buttons, cards and chips. Hover motion is switched off for visitors who ask their system for reduced motion.
- **JavaScript skeleton.** One entry file plus 5 empty modules, 1,701 bytes in total. The page works fully with JavaScript turned off.
- **Header and navigation.** A sticky header with 7 links and a Contact button. On small screens without JavaScript, the links sit in a row you can scroll sideways. The mobile menu button already exists but stays hidden until Sprint 3.
- **Footer.** Copyright, LinkedIn, GitHub, an email link and a "Built by a 10-agent AI SDLC" note that links to the "How this site was built" section.
- **Icons.** An "NB" monogram favicon (the small icon in a browser tab) in 3 formats, 3,634 bytes in total.
- **CI guard and deploy workflow.** "CI" (continuous integration) means automatic checks that run on every proposed change. The **PR guard** blocks any change that would publish the `private/` folder, a phone number pattern or an insecure link. A second workflow is ready to publish the site to GitHub Pages.

**What does not exist yet**

- **Section content.** The 8 sections (About, Experience, Projects and the rest) are labelled empty placeholders. Writing them, with every claim traced to evidence, is Sprint 2.
- **Interactivity.** The mobile menu, active-link highlight, scroll effects and the "Agent Relay" animation are Sprint 3.
- **A live site.** Nothing is online yet. Publishing needs the GitHub remote and the account rename (Release phase).

---

## 2. Delivery

Plan: 12 tasks in 4 waves. A **wave** is a group of tasks built in parallel by separate Coding Agents on one branch, then reviewed and merged together.

| Task | Description | Wave | Status | Notes |
|---|---|---|---|---|
| P4-01 | Document shell, site scaffold, file ownership regions | 1a | DONE | AC9 (W3C validation) partial: see section 5 |
| P4-28 | Favicon set from the NB monogram | 1a | DONE | 16 px sharpness on standard screens to check at the review |
| P4-34 | PR guard workflow | 1a | DONE | AC7 (a real run on GitHub) needs the remote |
| P4-02 | Design tokens, palette A | 1b | DONE | |
| P4-03 | Self-hosted fonts and licence | 1b | DONE | Paused until Nvard approved the font download. Network check closed in wave 1c |
| P4-20 | JS module skeleton | 1b | DONE | Console check closed in wave 1c |
| P4-35 | GitHub Pages deploy workflow | 1b | DONE | AC3 to AC5 need the remote |
| P4-04 | Base styles | 1c | DONE | |
| P4-05 | Layout primitives | 1c | DONE | |
| P4-06 | Buttons, cards, chips, hover motion | 1c | DONE | |
| P4-07 | Site header and primary navigation | 1d | DONE | 2 fix rounds (section 3) |
| P4-08 | Footer | 1d | DONE | GitHub link works only after the rename |
| **P4-37** (added) | PR guard hardening | 1b | DONE | Created from wave 1a security findings |
| **P4-38** (added) | PR guard follow-ups | 1c | DONE | Created from wave 1b security findings; 1 fix round |

**Totals:** 14 of 14 DONE (12 planned + 2 added). 0 carried over as unfinished tasks.

**Not in Sprint 1:** P4-15 (course details) was cancelled during Phase 2, before this sprint, because Nvard decided the site shows the skills she gained, not course details.

**Merges into `main`** (local `--no-ff` merges, because the GitHub remote does not exist yet):

| Wave | Tasks | Merge commit |
|---|---|---|
| 1a | P4-01, P4-28, P4-34 | `d28a522` |
| 1b | P4-02, P4-03, P4-20, P4-35, P4-37 | `b739234` |
| 1c | P4-04, P4-05, P4-06, P4-38 | `4ffedb5` |
| 1d | P4-07, P4-08 | `b0ef909` |

`git log` shows 22 commits for the sprint: 4 merge commits and 18 work and review commits.

---

## 3. Quality

### Review reports and verdicts

- **12 review reports:** 4 waves × 3 gates (code review, security review, QA and accessibility).
- **42 task verdicts:** 14 tasks × 3 gates. The first pass gave 40 PASS and 2 FAIL. Both FAILs were for P4-07, one from code review and one from QA.
- **3 targeted re-checks** were added to the reports after fixes: code review for P4-38 (wave 1c), code review for P4-07 (wave 1d) and QA for P4-07 (wave 1d).
- **Final result:** 42 of 42 PASS. No critical or high security findings in any wave.

### Rework rounds

| Task | What happened | Outcome |
|---|---|---|
| P4-37 | The guard flagged an `http://` address inside the font licence file. PM decision: keep the licence word for word (a licence requirement) and skip the `http` check for `.txt` files only. Phone checks still scan `.txt`. | Accepted. Narrowed in P4-38 to exempt only that one licence file |
| P4-38 | Code review gave PASS but reported M-38.1: a file whose name contains a newline could skip the phone scan. The PM sent it back before merge. | 1 fix round. Code re-check PASS |
| P4-07 | Code review found M-07.1 (major): on small screens, after scrolling, keyboard focus could land on the name link while it was off-screen. | Fix round 1. Code re-check PASS |
| P4-07 | QA found D1: the "you are here" bar was invisible on the Contact button because a CSS rule lost on priority. | Fix round 2. QA re-check PASS |
| P4-08 | Two minor code review notes (a hard-coded 44 px size, a misplaced evidence comment) were fixed while P4-07 was in rework. | No status change |

**Rework rate:** 2 of 14 tasks (P4-38, P4-07) went to CHANGES REQUESTED, with 3 fix rounds in total. The plan assumed about 1 task in 4 (RAID A10).

### What each gate caught

- **Code review** found the 2 blocking or fix-before-merge defects (M-07.1, M-38.1). It also found a spec problem with the anchor scroll offset (R24).
- **Security review** found the PR guard gaps that became 2 new tasks: F1 to F3 in wave 1a (P4-37), and G1, G2 and L1 in wave 1b (P4-38). Later low findings went to the risk log (R25, R27).
- **QA and accessibility** found D1. It also measured the budget overruns (R22, R28) and the mobile navigation issues for Sprint 3 (R23, R26, R29).

### Privacy checks

- The security reviewer searched for Nvard's private phone number in waves 1a, 1b, 1c and 1d. The search covered every common format and separator, the working files and the full git history (`git log --all -p`). Result every time: **0 hits.** The number is not written in any report.
- The `private/` folder is ignored by git and has never been committed (`git ls-files private` is empty in waves 1c and 1d).
- The footer shows only contacts approved in the product brief: LinkedIn, GitHub and email. There is no phone number and no `tel:` link.

---

## 4. Metrics

Measured by QA with headless Chrome (a browser run by script, without a window), cache off. Final figures are from the wave 1d re-check unless another wave is named.

| Metric | Measured | Target / hard cap | Status |
|---|---|---|---|
| Requests on first load | **16** (HTML, 2 fonts, 6 CSS, 1 main JS, 5 JS modules, favicon), 0 third-party | 12 / 15 | **Over cap by 1** (R22) |
| CSS total | **24,022 B** (wave 1c: 16,040 B) | 20 KB (20,480 B) / 30 KB | **Over target by 3,542 B**, under cap (R28) |
| HTML | 7,707 B | 45 KB | Within |
| JavaScript | 1,701 B | 8 KB | Within |
| Fonts | 70,656 B | 110 KB | Within |
| Favicon set | 3,634 B | 10 KB | Within |
| Total first load | About 94.7 KB at wave 1c (the last time QA reported a total) | 200 KB | Within |
| Console errors, CSP violations, script exceptions | 0 / 0 / 0 | 0 | Within |
| Horizontal overflow at 320, 375, 768, 1024, 1440 px, JS on and off | None | None | Within |

CSP (Content Security Policy) is a browser rule that blocks scripts or files from unapproved sources. Zero violations means the page loads only what it is allowed to.

Lighthouse (Google's page-quality audit) was not run, because it has not been approved. It is planned for Sprint 3 (P4-32).

---

## 5. Carry-overs and partials

No task is unfinished. These acceptance criteria (ACs) are open for reasons outside the sprint's control:

| Item | Why it is open | What closes it |
|---|---|---|
| P4-01 AC9: W3C HTML validation | The official validator is an online service. Uploading the page needs Nvard's OK. Offline checks were clean. | Nvard's OK, then the check runs in P4-30 or sooner |
| P4-34 AC7: the PR guard runs on GitHub | No GitHub remote yet (RAID D7) | Remote created, plus a first CI run that blocks a test change |
| P4-35 AC3 to AC5: Pages settings and deploy | Same: no remote. Nvard must also set the Pages source, a branch rule on `main` and the deploy environment (RAID D7) | Remote and repo settings |
| Build stats in the HTML (ADR 0005) | **Not applicable this sprint.** The sprint-close checklist asks for updated build stats, but the "How this site was built" stats block (P4-18) is built in Sprint 2. There is nothing to update yet. | P4-18 in Sprint 2 |

Firefox and Safari were not tested, because they cannot be run headless here. All browser checks so far are Chrome only. The full cross-browser pass is P4-31 in Sprint 3.

---

## 6. Decisions needed from Nvard at this review

| # | Decision | Context | Source |
|---|---|---|---|
| 1 | Is the favicon readable at 16 px? | On standard (non-Retina) screens the "NB" letters soften but stay recognisable. Please check a real browser tab. A simpler 16 px version is optional. | QA wave 1a O2 |
| 2 | Request cap: raise it from 15, or merge files? | 16 requests come from the planned split of 6 CSS and 6 JS files. The options are to raise the cap (small same-origin files are cheap over HTTP/2) or to merge files. | R22 |
| 3 | CSS budget | 24,022 B against a 20 KB target. About 10 section tasks are still to come. Options: revise the budget, set a CSS allowance per task, or plan a trim. | R28 |
| 4 | OK to use the online W3C validator | Needed to close P4-01 AC9 | P4-01 |
| 5 | Fix the anchor scroll offset in the spec | Links land about 144 px from the top instead of about 80 px, because two offsets add up. The Architect should keep only one. | R24 |
| 6 | Token cleanup | Add named tokens for values that are still typed in directly: `--target-min` (44 px touch target), `--border-width` and z-index layers | Task log, P4-06 / P4-08 |
| 7 | Rename the GitHub account early | Until the rename, someone else could register the new username. After it, someone could register the old one and take over links on the CV and LinkedIn. Check the name is free, rename soon and update the CV and LinkedIn the same day. | R27, D5 |

**Open items for later sprints (no decision needed now)**

- **R23, before P4-11 (Sprint 2):** chips are invisible as shapes inside cards, because the two background colours are identical (1.00:1). The text is still very readable (15.2:1). The Architect will pick a border or a lighter tint.
- **R26 and R29, in P4-21 (Sprint 3):** on small screens the mobile menu would hide the Contact button. The open menu also cannot scroll on a phone held sideways, and the sideways link row gives no hint that it scrolls.

---

## 7. RAID highlights

RAID stands for Risks, Assumptions, Issues and Dependencies (`docs/raid-log.md`).

| ID | Item | Status |
|---|---|---|
| R20, R21 | PR guard gaps from the security reviews | R21 closed by P4-38. R20 fixed by P4-37, still marked Open in the log (PM to close) |
| R22, R28 | Request count and CSS size over budget | Open, decisions 2 and 3 |
| R23, R24 | Chips in cards; anchor offset | Open, Architect |
| R25 | Low-risk guard follow-ups (more separators, symlinks, a self-test) | Open, backlog after Sprint 1 |
| R26, R29 | Mobile navigation | Open, P4-21 |
| R27 | GitHub username squatting | Open, decision 7 |
| D5, D7 | Account rename; GitHub remote and repo settings | Open. These block the Release and 3 open ACs |
| D6 | Self-hosted fonts | Closed (downloaded with Nvard's OK) |

---

## 8. How the AI team worked this sprint

- **Nvard set direction and held the gates.** She approved the plan (Phase 3 gate), approved the font download that unblocked P4-03, and now reviews the sprint. Scope, wording and design questions went to her and were not decided silently.
- **The Program Manager orchestrated.** The main Claude Code session acts as Program Manager. It started each wave, assigned tasks to Coding Agents, sent work to reviewers, recorded every handoff in the task log and made the recorded trade-off decisions. Examples: sending P4-38 back despite a PASS, and accepting the security review on wave 1d without a re-run because the later fixes were CSS-only.
- **Waves with per-task verdicts.** Each wave ran on one branch. The three review agents worked in parallel and wrote one report per gate per wave, with a separate verdict for each task. A FAIL sent back only the failing task.
- **Findings became work, not footnotes.** Security findings in waves 1a and 1b became 2 new specified tasks (P4-37, P4-38), written by the Business Analyst and built and reviewed like any other task. Lower findings went to the RAID log with an owner.
- **Merges stayed controlled.** Until the GitHub remote exists, the CI/CD Integration Agent merged each approved wave into `main` locally with `git merge --no-ff`. The merge commit stands in for a pull request. Nothing was committed directly to `main`.

---

## 9. Next sprint: Sprint 2 (Content)

**Goal:** fill every section with evidence-backed copy that is readable with JavaScript off (11 tasks, waves 2a to 2c).

**Before or at the start of Sprint 2**

1. Record the 7 decisions above in the task log and close the Sprint 1 gate.
2. Architect resolves R23 (chips) before P4-11 and R24 (scroll offset).
3. Agree on the CSS budget (R28) before section styles add more weight.
4. Nvard renames the GitHub account and creates the remote (D5, D7) when ready. This unlocks real pull requests and 3 open ACs.

**Sprint 2 exit criteria:** all sections present, every claim traced to an evidence ID, Nvard approves the About and Services wording, and the build stats (P4-18) are filled in at sprint close.
