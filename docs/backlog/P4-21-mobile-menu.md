# P4-21: Mobile menu (disclosure) — `nav.js`
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Should | Estimate (S/M/L): M | Depends on: P4-07, P4-20 | Status: TODO

## User story
As a phone visitor, I want a compact menu button that opens the section links, so that the header stays tidy and I can still reach every section.

## Acceptance criteria
- AC1 Given JS is enabled and the viewport is below 64em, When the page loads, Then `nav.js` removes `hidden` from the toggle, adds `.is-enhanced` to `.site-header`, and the link list becomes a closed panel; `aria-expanded="false"`, `aria-controls` points at the list.
- AC2 Given the panel is closed, When the toggle is activated by click, Enter or Space, Then the panel opens and `aria-expanded="true"`; activating it again closes it.
- AC3 Given the panel is open, When Escape is pressed, Then it closes and focus returns to the toggle.
- AC4 Given the panel is open, When a link inside it is activated or the user clicks outside the header, Then the panel closes (and the link still navigates).
- AC5 Given the menu, When inspected, Then there is no focus trap and no scroll lock (non-modal disclosure, §6.2), and the open panel does not cover the focused element.
- AC6 Given a resize across 64em, When the viewport becomes ≥ 64em, Then the inline nav is shown, the toggle is hidden, and no stale open state remains.
- AC7 Given reduced motion, When the panel opens, Then it appears instantly; with no-preference, the open/close transition uses `--dur-base`/`--ease-in-out` on opacity/transform only, in `motion.css` block `nav`.
- AC8 Given JS is disabled, When the page loads, Then the P4-07 scrollable link row is unchanged.
- AC9 Given a screen reader (VoiceOver), When using the toggle, Then it announces "Menu, button, collapsed/expanded".

## Content sources
None.

## Out of scope
Active link highlight (P4-22).

## Notes for Coding Agent
- Modify: `site/assets/js/modules/nav.js`; `motion.css` block `nav`. Style the state via `[aria-expanded="true"]` and `.is-enhanced` in the existing `nav-toggle`/`header-nav` blocks only if P4-07 left a gap (coordinate through the PM, do not rewrite P4-07 styles).
- Refs: architecture.md §6.2 (nav.js row), §11.
