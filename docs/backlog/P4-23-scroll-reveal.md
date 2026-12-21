# P4-23: Scroll reveal — `reveal.js`
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Could | Estimate (S/M/L): S | Depends on: P4-20, P4-11 | Status: TODO

## User story
As a visitor, I want sections to ease in gently as I scroll, so that the page feels polished without hiding any content.

## Acceptance criteria
- AC1 Given JS, `IntersectionObserver` and no reduced-motion preference, When the page loads, Then `.is-reveal-pending` is added only to `[data-reveal]` elements entirely below the current viewport; elements already visible are never hidden (no flash).
- AC2 Given a pending element, When 15% of it intersects, Then the class is removed and the element is unobserved; it fades/translates in over `--dur-slow` with `--ease-out` and `--reveal-distance`.
- AC3 Given reduced motion (`ctx.reducedMotion`), When the page loads, Then the module returns immediately and adds nothing.
- AC4 Given JS disabled or `IntersectionObserver` missing, When viewed, Then all content is visible.
- AC5 Given `motion.css` block `reveal`, When inspected, Then `.is-reveal-pending` styles and transitions are inside `@media (prefers-reduced-motion: no-preference)`, animate only `opacity`/`transform`, and staggering (if any) uses `:nth-child()`, not inline styles.
- AC6 Given a deep link (e.g. `/#contact`) or an in-page jump, When the target appears, Then its content is visible immediately or within one reveal, and keyboard focus is never on an invisible element.
- AC7 Given Lighthouse, When run, Then CLS stays 0.

## Content sources
None.

## Out of scope
Adding `data-reveal` attributes (each section task adds its own).

## Notes for Coding Agent
- Modify: `site/assets/js/modules/reveal.js`; `motion.css` block `reveal`. Dependency on P4-11 is only so there are real `[data-reveal]` targets to test; QA re-checks all sections in P4-30.
- CSS allowance: 250 B (architecture §8.2). Block `reveal` (motion).
