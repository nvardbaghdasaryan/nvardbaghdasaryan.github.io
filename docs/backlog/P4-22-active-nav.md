# P4-22: Active section highlight — `active-section.js`
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Could | Estimate (S/M/L): S | Depends on: P4-07, P4-20 | Status: TODO

## User story
As a visitor scrolling a long page, I want the nav to show which section I'm in, so that I keep my bearings.

## Acceptance criteria
- AC1 Given JS and `IntersectionObserver` are available, When a section crosses the middle of the viewport (`rootMargin: "-45% 0px -50% 0px"`), Then its nav link gets `aria-current="true"` and all other nav links lose it.
- AC2 Given the hero is in view, When inspected, Then no nav link is current (the hero has no nav link), unless Nvard asks otherwise.
- AC3 Given `IntersectionObserver` is missing, When the page loads, Then the module does nothing and logs nothing.
- AC4 Given the Expertise section (not in nav), When it is in the middle, Then no link is marked or the About link stays marked; either way, no error.
- AC5 Given reduced motion, When scrolling, Then behavior is the same (no motion involved).
- AC6 Given the highlight, When viewed, Then it is distinguishable by more than color (P4-07 AC8).

## Content sources
None.

## Out of scope
Smooth scrolling (P4-26).

## Notes for Coding Agent
- Modify only `site/assets/js/modules/active-section.js`. Refs: architecture.md §6.2.
