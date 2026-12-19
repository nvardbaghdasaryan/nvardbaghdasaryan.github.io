# P4-26: CSS-only scroll progress bar and smooth anchor scrolling
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Could | Estimate (S/M/L): S | Depends on: P4-07 | Status: TODO

## User story
As a visitor, I want a thin progress line under the header and smooth jumps between sections, so that I sense where I am on the page.

## Acceptance criteria
- AC1 Given `slot:scroll-progress` in the header, When inspected, Then it contains `<div class="scroll-progress" aria-hidden="true"></div>`.
- AC2 Given a browser that supports `animation-timeline: scroll()`, When scrolling, Then the bar fills left to right with `--gradient-signal`, driven by CSS only (no JS, no scroll listener), inside `@supports (animation-timeline: scroll())`.
- AC3 Given a browser without support (e.g. Firefox), When viewed, Then the bar is not shown and nothing else changes (RAID R14).
- AC4 Given reduced motion, When scrolling, Then the bar is not shown and `scroll-behavior: smooth` is NOT applied. (Default follows architecture.md §4.7 rule 1, "under reduce, nothing moves". ADR 0007 says the bar is "kept" under reduce; this conflict is raised at the Phase 2 gate. If the Architect rules for ADR 0007, only the bar moves out of the no-preference query.)
- AC5 Given no-preference, When an anchor link is used, Then `html { scroll-behavior: smooth; }` applies, and the target lands below the header (P4-04 scroll padding).
- AC6 Given the bar, When measured, Then it causes no layout shift and does not cover header text or the focus ring.

## Content sources
None.

## Out of scope
JS fallback (rejected, AR-7).

## Notes for Coding Agent
- Modify: `index.html` `slot:scroll-progress` inside region `header`; `components.css` block `scroll-progress` (static size/position); `motion.css` block `scroll` (the `@supports` animation and smooth scroll, both inside `@media (prefers-reduced-motion: no-preference)`). Without that query matching, the bar element stays `display: none` or zero-width via `components.css`.
