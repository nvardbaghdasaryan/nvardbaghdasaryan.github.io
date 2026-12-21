# P4-17: How this site was built: intro, static Agent Relay, repo links
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-04, P4-05 | Status: TODO

## User story
As an AI-focused company (P3), I want to see the real phases, agents and human gates that built this site, readable without JavaScript, so that I trust she can bring an AI SDLC into my team.

## Acceptance criteria
- AC1 Given the `how-built` region, When inspected, Then it has label "07 How this site was built", an `h2`, and a 2-sentence intro stating that 10 AI agents built the site in Claude Code and that Nvard approves every phase gate.
- AC2 Given `ol.relay[data-js="relay"]`, When inspected, Then it has 8 `li.relay__node`s in order: 0 Discovery (Product Owner), 1 Architecture (Solution Architect), 2 Requirements (Business Analyst), 3 Planning (Program Manager), 4 Build (Coding Agent), 5 Verify (Code Reviewer, Security Reviewer, QA & Accessibility, stacked as parallel), 6 Release (CI/CD Integration Agent), 7 Report (Project Summary Agent). Each node shows phase number, phase name and agent name(s) as text.
- AC3 Given gate markers, When inspected, Then nodes 0–3, 5, 6 and 7 show "Gate: Nvard" as text; node 4 shows "Next: 3 parallel reviews" (Build and Verify share one sprint gate in CLAUDE.md §2). All 10 agent names appear exactly as in architecture.md §3.3.
- AC4 Given JS is disabled or reduced motion is on, When the section is viewed, Then all nodes are in the final "lit" state (accent border, connectors filled), and everything is readable.
- AC5 Given widths, When rendered, Then the relay is a vertical rail below 64em and a horizontal row at ≥ 64em, with no horizontal page scroll at 320 px or at 1024 px; connectors are decorative (`aria-hidden` or CSS pseudo-elements).
- AC6 Given a screen reader, When reading, Then it announces an 8-item ordered list with phase, agent(s) and gate per item, and no decorative glyphs.
- AC7 Given links, When inspected, Then there is a link to the repository and a link "See the full task log" → `https://github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io/blob/main/docs/task-log.md`.
- AC8 Given the static styles, When inspected, Then `components.css` block `relay` defines layout and the lit/idle visual states keyed on `[data-relay]` (`idle`, `run`, `done`; no attribute = lit), with no transition or keyframes (those belong to P4-24).
- AC10 (added 2026-12-21, architecture A2, §6.4, §8.2) Given `wc -c` over `site/assets/css/*.css` before and after this task, When compared, Then the static relay CSS (`components.css` block `relay` plus `sections.css` block `how-built`) adds **≤ 700 B** (the §6.4 relay total of ≤ 1.6 KB is this 700 B plus P4-24's ≤ 900 B motion CSS; it replaces "about 2 KB"). The 20% flex of §8.2 rule 2 applies only if the running total is still on or under its line.
- AC9 Given the intro copy, When the sprint review happens, Then it is shown to Nvard for approval.

## Content sources
`CLAUDE.md` §1–§2 (agents, phases, gates); architecture.md §3.3, §6.4. Not a career claim, so no E-IDs; facts must match the repo.

## Out of scope
The stats block (P4-18, nested `region:stats`); the relay animation (P4-24).

## Notes for Coding Agent
- Modify: `index.html` region `how-built` (but not the nested `region:stats`); `components.css` block `relay`; `sections.css` block `how-built`.
- Tokens: `--color-accent`, `--color-signal`, `--gradient-signal`, `--shadow-glow`, `--color-border-strong`; §4.6, §6.4, §7.
- CSS allowance: 700 B (architecture §8.2). Blocks `relay` (static) and `how-built`.
