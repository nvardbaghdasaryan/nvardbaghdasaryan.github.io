# P4-26: CSS-only scroll progress bar and smooth anchor scrolling
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Could | Estimate (S/M/L): S | Depends on: P4-07, P4-39 | Status: TODO

## User story
As a visitor, I want a thin progress line under the header and smooth jumps between sections, so that I sense where I am on the page.

## Acceptance criteria
- AC1 Given `slot:scroll-progress` in the header, When inspected, Then it contains `<div class="scroll-progress" aria-hidden="true"></div>`.
- AC2 Given a browser that supports `animation-timeline: scroll()`, When scrolling, Then the bar fills left to right with `--gradient-signal`, driven by CSS only (no JS, no scroll listener), inside `@supports (animation-timeline: scroll())`.
- AC3 Given a browser without support (e.g. Firefox), When viewed, Then the bar is not shown and nothing else changes (RAID R14).
- AC4 Given reduced motion, When scrolling, Then the bar is not shown and `scroll-behavior: smooth` is NOT applied. (Default follows architecture.md §4.7 rule 1, "under reduce, nothing moves". ADR 0007 says the bar is "kept" under reduce; this conflict is raised at the Phase 2 gate. If the Architect rules for ADR 0007, only the bar moves out of the no-preference query.)
- AC5 Given no-preference, When an anchor link is used, Then `html { scroll-behavior: smooth; }` applies, and the target lands below the header (P4-04 scroll padding).
  - **Amended 2026-12-21 (architecture A3, §3.4): AC5 now reads** "… and the target's top edge lands 80 px (±1 px) from the top of the viewport, from the single `html { scroll-padding-top: calc(var(--header-h) + var(--space-4)) }` (P4-39). This task adds no `scroll-padding` or `scroll-margin` anywhere; smooth scrolling does not change where a target lands."
- AC6 Given the bar, When measured, Then it causes no layout shift and does not cover header text or the focus ring.
  - **Amended 2026-12-21 (architecture A4, §4.10): AC6 is extended.** The bar sits **inside** `header.site-header` (the P4-07 slot) and is positioned against the header (for example `position: absolute` at its bottom edge), so it stays with the pinned 64 px band. It has **no `z-index`**: the header's `z-index: var(--z-header)` forms its stacking context, and DOM order inside the header is enough. Any line thickness uses a token (e.g. `--border-width` or a spacing token), not a raw pixel value.

## Content sources
None.

## Out of scope
JS fallback (rejected, AR-7).

## Notes for Coding Agent
- Modify: `index.html` `slot:scroll-progress` inside region `header`; `components.css` block `scroll-progress` (static size/position); `motion.css` block `scroll` (the `@supports` animation and smooth scroll, both inside `@media (prefers-reduced-motion: no-preference)`). Without that query matching, the bar element stays `display: none` or zero-width via `components.css`.
- CSS allowance: 300 B (architecture §8.2). Blocks `scroll-progress` and `scroll` (motion).
- Depends on P4-39 (single scroll offset, `--z-header`) as well as P4-07; check with the PM that P4-21's header change (§6.2.1) has merged or is sequenced around this task, because both touch the header region.
