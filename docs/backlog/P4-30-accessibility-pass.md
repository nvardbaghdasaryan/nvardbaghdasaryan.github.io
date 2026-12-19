# P4-30: Accessibility hardening pass (WCAG 2.2 AA)
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-07 to P4-14, P4-16 to P4-26 (all built sections and enhancements merged) | Status: TODO

## User story
As a visitor using a keyboard, screen reader, zoom or reduced motion, I want the whole page to work for me, so that nothing on the site excludes me.

## Acceptance criteria
- AC1 Given Lighthouse (mobile) and axe DevTools on the full page, When run, Then Accessibility = 100 (floor 95) and axe reports zero violations.
- AC2 Given keyboard only, When tabbing the whole page, Then the order follows the visual order, every interactive element shows the focus ring, nothing is hidden behind the sticky header (2.4.11), and there is no keyboard trap.
- AC3 Given VoiceOver (Safari) and NVDA or VoiceOver (Chrome), When navigating by landmarks and headings, Then there is 1 banner, 1 primary nav, 1 main, 1 contentinfo; exactly one `h1`; no skipped heading levels; every section is announced by its `h2`.
- AC4 Given all interactive targets, When measured, Then each is ≥ 44×44 CSS px except inline prose links.
- AC5 Given contrast, When measured with a tool on the live page, Then every text pair is ≥ 4.5:1 (≥ 3:1 large), and UI boundaries/focus ≥ 3:1; results match §4.2 within 0.1.
- AC6 Given `prefers-reduced-motion: reduce` (emulated), When the page is used, Then no element moves (no reveal, no relay animation, no smooth scroll, no menu transition) and all content is in its final state.
- AC7 Given JS disabled, When the page is used, Then all content, all nav links and the mailto are usable; no empty hidden controls are focusable.
- AC8 Given 200% zoom, text-only zoom 200%, and reflow at 320 CSS px, When viewed, Then no content is lost or clipped and there is no 2-D scrolling (1.4.4, 1.4.10).
- AC9 Given findings, When fixed, Then each fix stays inside the owning task's region/block (see P4-01 Notes) and is listed in `docs/qa/P4-30.md`.

## Content sources
None.

## Out of scope
New features. Content wording changes (raise to the PM).

## Notes for Coding Agent
- Touches many files: the PM schedules it when no other build PR is open.
- Refs: architecture.md §4.2, §11; CLAUDE.md §4.
