# P4-18: How this site was built: build stats block
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-17 | Status: TODO

## User story
As a skeptical hiring manager (P2, P3), I want numbers from the real task log with an "As of" date and a link to verify them, so that the build story is evidence, not marketing.

## Acceptance criteria
- AC1 Given the nested `region:stats`, When inspected, Then it contains `dl.stats` with 6 pairs, labels exactly as ADR 0005: AI agents · Phase gates approved · Tasks done · Review reports · Changes requested · Logged handoffs; each value is `<data value="N">N</data>`.
  - *Amendment 2026-12-21:* the label "Phase gates approved" is now "Gates approved", per Nvard's decision recorded in `docs/task-log.md` and ADR 0005 Amendment 2026-12-21 (A1). The count rule is unchanged.
- AC2 Given the values, When the Code Reviewer recomputes them from `docs/task-log.md` and the review folders at the PR's head commit using the ADR 0005 definitions, Then every number matches.
  - *Amendment 2026-12-21:* the counting rules and commands are in ADR 0005 Amendment 2026-12-21 (A2–A3).
- AC3 Given the "As of" line, When inspected, Then it reads "As of <time datetime="YYYY-MM-DD">…</time>" with the date of the PR.
- AC4 Given widths, When rendered, Then stats are 2-up at base, 3-up at 48em, 6-up at 64em; numbers use `--fs-stat`, `--color-signal`, `tabular-nums`; labels are `--color-text-muted`.
  - *Amendment 2026-12-21:* `align-items: end` was granted; block `stats` is 314 B (14 B over the 300 B allowance, taken from the PM reserve).
- AC5 Given JS is disabled, When viewed, Then all values are visible (no JS involvement at all).
- AC6 Given the PR description, When reviewed, Then it shows the command or method used to count each stat, so the PM can repeat it at each sprint close.

## Content sources
`docs/task-log.md`, `docs/reviews/`, `docs/security-reviews/`, `docs/qa/` (ADR 0005).

## Out of scope
Automating the counts (would need a new ADR); updating at later sprint closes (PM sprint-close checklist).

## Notes for Coding Agent
- Modify: `index.html` nested `region:stats` only; `components.css` block `stats`.
- CSS allowance: 300 B (architecture §8.2). Block `stats`.
