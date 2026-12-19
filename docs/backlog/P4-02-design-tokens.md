# P4-02: Design tokens (`tokens.css`, palette A "Ultraviolet Signal")
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-01 | Status: TODO

## User story
As the Coding Agent, I want every visual value defined once as a custom property, so that components never invent colors or sizes and reviewers can check consistency.

## Acceptance criteria
- AC1 Given `tokens.css`, When inspected, Then it contains only a `:root` rule, and defines every token in architecture.md §4.1 (neutrals + palette **A** only; palette B is not present), §4.1 `--gradient-signal`, §4.3, §4.4, §4.5, §4.6 (with A's `--accent-rgb: 157 140 255` and `--signal-rgb`), §4.7, with the exact values listed there.
- AC2 Given the architecture's fixed literals for the monogram (§4.8) and hero motif (§4.9), When inspected, Then they are also tokens (e.g. `--monogram-size`, `--monogram-size-md`, `--motif-cell` 48px, `--motif-line` `rgb(255 255 255 / 0.04)`, `--node-size` 10px), so components need no raw values.
- AC3 Given a grep for `#[0-9a-fA-F]{3,8}` across `site/assets/css/`, When run, Then matches appear only in `tokens.css`.
- AC4 Given the color tokens, When QA measures them with a contrast tool, Then every ratio in §4.2 (palette A rows) is within 0.1 of the documented value; any larger difference is raised to the Architect, not fixed silently.

## Content sources
None (design system).

## Out of scope
Using the tokens in components; palette B; light theme.

## Notes for Coding Agent
- Modify only `site/assets/css/tokens.css` (whole file owned by this task).
- Group tokens with comments in §4 order. No selectors other than `:root`.
