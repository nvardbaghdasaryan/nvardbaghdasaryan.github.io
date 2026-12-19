# P4-20: JS module skeleton and `main.js` orchestrator
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-01 | Status: TODO

## User story
As the Coding Agent team, I want one orchestrator and five module stubs with a fixed `init(ctx)` contract, so that each enhancement can be built in parallel and one failing module never breaks the others.

## Acceptance criteria
- AC1 Given `slot:script` in the head, When inspected, Then it contains exactly `<script type="module" src="assets/js/main.js"></script>` (no `nomodule`, no inline script).
- AC2 Given `site/assets/js/main.js`, When inspected, Then it imports `nav`, `active-section`, `reveal`, `relay`, `copy-email` from `./modules/`, builds `ctx = { reducedMotion: matchMedia('(prefers-reduced-motion: reduce)').matches }`, and calls each `init(ctx)` in its own `try/catch` that only `console.warn`s on unexpected errors (§6.1).
- AC3 Given each of the 5 module files, When inspected, Then it exports exactly one function `export function init(ctx) {}` that returns immediately (stub), with a header comment naming its owner task (P4-21…P4-25).
- AC4 Given the page loads, When the console is checked in Chrome, Firefox and Safari, Then there are zero errors, zero warnings and zero CSP violations.
- AC5 Given a grep of `site/assets/js/`, When run, Then there are no globals (`window.x =`), no `innerHTML`, no `fetch`, no third-party imports.
- AC6 Given JS is disabled, When the page loads, Then nothing changes compared with before this task.

## Content sources
None.

## Out of scope
Module behavior (P4-21 to P4-25).

## Notes for Coding Agent
- Create: `site/assets/js/main.js`, `site/assets/js/modules/{nav,active-section,reveal,relay,copy-email}.js`. Edit only `slot:script` in `index.html`.
- `main.js` is owned by this task; module files are handed to their owner tasks afterward. Refs: architecture.md §6.1–6.3. Budget: ≤ 8 KB total JS at the end of E3.
