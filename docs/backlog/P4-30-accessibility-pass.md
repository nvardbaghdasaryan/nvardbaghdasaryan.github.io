# P4-30: Accessibility hardening pass (WCAG 2.2 AA)
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-07 to P4-14, P4-16 to P4-26 (all built sections and enhancements merged) | Status: TODO

## User story
As a visitor using a keyboard, screen reader, zoom or reduced motion, I want the whole page to work for me, so that nothing on the site excludes me.

## Acceptance criteria
- AC1 Given Lighthouse (mobile) and axe DevTools on the full page, When run, Then Accessibility = 100 (floor 95) and axe reports zero violations.
  - **Amended 2026-12-21 (Sprint 2 review: Nvard declined Lighthouse, manual checks only). AC1 now reads:** Given the full page, When QA runs the manual accessibility checklist (no Lighthouse), Then AC2–AC8, AC10 and AC11 all pass, plus these by-hand items: every `img` and inline `svg` has a correct `alt`/`aria-hidden`/`role="img"`+`aria-label`; every link and button has an accessible name (DevTools Accessibility pane); no duplicate `id`s (console: `document.querySelectorAll('[id]')` checked for repeats); ARIA attributes are valid for their roles and every `aria-labelledby`/`aria-controls` points to an existing `id`; `html[lang]` is set; lists contain only `li` children; no positive `tabindex`. The automated axe DevTools scan is a browser extension install: it runs only if Nvard approves it separately; otherwise it is skipped and the manual checklist stands in for it. Results are recorded as a checklist in `docs/qa/P4-30.md`.
- AC2 Given keyboard only, When tabbing the whole page, Then the order follows the visual order, every interactive element shows the focus ring, nothing is hidden behind the sticky header (2.4.11), and there is no keyboard trap.
  - **Amended 2026-12-21 (architecture A3, A6, §3.4, §6.2.1, §11): AC2 is extended.** Verify that exactly one offset mechanism exists (`html` `scroll-padding-top: calc(var(--header-h) + var(--space-4))`, no `scroll-margin` in any CSS file), and that every nav-link target, the skip-link target and each element scrolled into view by Tab lands with its top edge 80 px (±1 px) from the viewport top at 320, 768, 1024 and 1440 px, JS on and off. With the mobile panel open (JS, below 64em, including 568×320 landscape), the focused link is never hidden: the panel scrolls inside itself and is non-modal.
- AC3 Given VoiceOver (Safari) and NVDA or VoiceOver (Chrome), When navigating by landmarks and headings, Then there is 1 banner, 1 primary nav, 1 main, 1 contentinfo; exactly one `h1`; no skipped heading levels; every section is announced by its `h2`.
- AC4 Given all interactive targets, When measured, Then each is ≥ 44×44 CSS px except inline prose links.
  - Amended 2026-12-21 (architecture A4, §4.10, §11): the minimum is the token `--target-min` (2.75rem = 44 px). Code check: no raw `44px` and no `calc(var(--space-7) - var(--space-1))` in any CSS file; every target rule uses `var(--target-min)`. No raw numeric `z-index` outside `tokens.css`.
- AC5 Given contrast, When measured with a tool on the live page, Then every text pair is ≥ 4.5:1 (≥ 3:1 large), and UI boundaries/focus ≥ 3:1; results match §4.2 within 0.1.
- AC6 Given `prefers-reduced-motion: reduce` (emulated), When the page is used, Then no element moves (no reveal, no relay animation, no smooth scroll, no menu transition) and all content is in its final state.
- AC7 Given JS disabled, When the page is used, Then all content, all nav links and the mailto are usable; no empty hidden controls are focusable.
- AC8 Given 200% zoom, text-only zoom 200%, and reflow at 320 CSS px, When viewed, Then no content is lost or clipped and there is no 2-D scrolling (1.4.4, 1.4.10).
- AC9 Given findings, When fixed, Then each fix stays inside the owning task's region/block (see P4-01 Notes) and is listed in `docs/qa/P4-30.md`.
- AC10 (added 2026-12-21, architecture A6, §6.2.1 item 6, §11 "Nav row scroll cue"; RAID R29) Given JS disabled and a viewport below 64em (320 and 375 px), When the page loads, Then the nav row shows the static edge fade at the inline end of the link list, Contact is fully visible outside the fade at the row end, and tabbing through the 6 links scrolls each focused link fully clear of the fade, so its focus ring is not masked (2.4.11; 2.4.12 per R29 O4). With JS on, or at ≥ 64em, no fade is applied. Under reduced motion the fade is unchanged (it is static).
- AC11 (added 2026-12-21, architecture A5, §4.2) Given chips inside cards (Expertise, AI & Automation), When inspected, Then each chip shows its decorative 1px `--color-border-accent` outline; QA records it as decorative (not a 1.4.11 failure), and confirms chips have no hover, focus or pointer cursor.

### Amendment 2026-12-21 (wave 2b: task-log P4-40 entries; code review wave-2b m4, m5, m6)
History above is kept. These are polish items parked here from wave 2b.
- **AC12 (new, P4-40 AC7 + m6): link and CTA rows align.** Given the two Projects cards (`.project-card`) and the two Work-with-me cards (`.service-card`) at ≥ 48em, When measured, Then the cards in each pair are the same height, and the link row of each card (`.project-card__links`, and the service-card CTA row) sits at the same y-position, within ±1 px, at 768, 1024 and 1440 px. Today card 2's project link row sits 54–142 px higher, and service-card buttons sit 27–54 px higher. Use a flex column with `margin-block-start: auto` on the row, or something equivalent. Budget about 70 B total, in the owning `components.css` blocks (`project-card`, `service-card`). Below 48em (stacked) nothing changes. P4-40 AC7 then moves from PARTIAL to MET.
- **AC13 (new, m5): Lighthouse SEO.** Given local Lighthouse (mobile) on the full page, When run, Then SEO ≥ 95. Record the score in `docs/qa/P4-30.md`. Before release, a canonical and `og:url` that do not resolve yet may be flagged; note this as expected (S-2b-1), not as a failure.
  - **Amended 2026-12-21 (Sprint 2 review: Nvard declined Lighthouse, manual checks only). AC13 now reads:** Given the full page on the local server, When QA re-runs by hand the SEO checklist defined in P4-27 AC6 (amended) items (a)–(j) after all Sprint 3 changes, Then every item passes, and the checklist result is recorded in `docs/qa/P4-30.md`. Canonical and `og:url` not resolving before release are expected (S-2b-1), not failures. No Lighthouse score is required.
- **AC14 (new, m4): Contact heading spacing.** Given the Contact section, When compared with the other sections at 320, 768 and 1440 px, Then QA records a visual judgement on the heading-to-sentence gap. Today it is 16–24 px larger, because `.grid` gap adds to `.section__header` margin. If QA judges it unwanted, the fix goes in P4-31 (or in this task, inside the `contact` block, if P4-31 is already done), and the gap then matches other sections within ±2 px. In both cases the decision is logged in `docs/qa/P4-30.md`.

## Content sources
None.

## Out of scope
New features. Content wording changes (raise to the PM).

## Notes for Coding Agent
- Touches many files: the PM schedules it when no other build PR is open.
- Refs: architecture.md §4.2, §11; CLAUDE.md §4.
