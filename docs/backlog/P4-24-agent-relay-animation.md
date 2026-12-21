# P4-24: Agent Relay signature animation — `relay.js`
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Should | Estimate (S/M/L): M | Depends on: P4-17, P4-20 | Status: TODO

## User story
As an AI-focused visitor (P3), I want to see a signal travel through the 8 SDLC phases when I reach the build section, so that the agent pipeline feels real and memorable.

## Acceptance criteria
- AC1 Given JS, `IntersectionObserver`, no reduced motion, and the relay is below the viewport at init, When the page loads, Then `relay.js` sets `data-relay="idle"` (nodes dimmed).
- AC2 Given idle state, When 40% of the relay is visible, Then `data-relay="run"` is set, and CSS steps the signal node to node once, about `--dur-relay-step` (220 ms) per node (≈ 1.8 s total): each node lights (accent border, `--shadow-glow`), its connector fills with `--gradient-signal`, then its gate marker ticks.
- AC3 Given the last node's `animationend`, When it fires, Then `data-relay="done"` is set (all lit) and the observer is disconnected; the sequence never replays or loops.
- AC4 Given the relay is already in view at init (e.g. deep link `#how-built`), When the page loads, Then no idle/dim state is applied; the final state is shown (or the run starts immediately), with no flash of dimmed content.
- AC5 Given reduced motion, JS disabled, or no `IntersectionObserver`, When viewed, Then the module does nothing and all nodes show the final lit state.
- AC6 Given `motion.css` block `relay`, When inspected, Then keyframes/transitions are inside `@media (prefers-reduced-motion: no-preference)`, animate only `opacity`, `transform`, `box-shadow`, `background-color`/`color`; per-node delays use `:nth-child()`; nothing flashes more than 3 times per second.
- AC7 Given both layouts (vertical < 64em, horizontal ≥ 64em), When the run plays, Then the signal direction follows the layout.
- AC8 Given a screen reader, When the animation runs, Then nothing extra is announced (no live region) and list content is unchanged.
- AC9 Given budgets, When measured, Then `relay.js` ≤ ~1 KB and the relay motion CSS ≤ ~2 KB (§6.4); TBT unaffected.
  - **Amended 2026-12-21 (architecture A2, §6.4, §8.2 rule 4): the CSS part of AC9 is superseded.** The relay motion CSS (`motion.css` block `relay`, 8 `:nth-child` delays plus keyframes) adds **≤ 900 B**, measured as the `wc -c` delta over `site/assets/css/*.css`. Together with P4-17's ≤ 700 B static CSS, the relay totals ≤ 1.6 KB. `relay.js` ≤ ~1 KB and "TBT unaffected" are unchanged.

## Content sources
None (content is P4-17).

## Out of scope
Particles, canvas, SVG animation, loops (need a new ADR, RAID R15).

## Notes for Coding Agent
- Modify: `site/assets/js/modules/relay.js`; `motion.css` block `relay`. Do not change P4-17 markup; if a hook is missing, ask the PM.
- CSS allowance: 900 B (architecture §8.2). Block `relay` (motion).
- Refs: architecture.md §4.7, §6.2 (relay.js row), §6.4; ADR 0007.
