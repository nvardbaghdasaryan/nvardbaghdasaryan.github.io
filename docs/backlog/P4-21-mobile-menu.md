# P4-21: Mobile menu (disclosure) — `nav.js`, and the mobile header of §6.2.1
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Should | Estimate (S/M/L): L (was M; amended 2026-12-21, scope grew with architecture §6.2.1) | Depends on: P4-07, P4-20, P4-39 | Status: TODO
- Amended 2026-12-21 (architecture A6, §6.2, §6.2.1, §7, §11, §12 AR-10; gate "Architecture amendments A1–A7" approved by Nvard: Contact always visible outside the menu, two-row phone header, right-edge fade cue). The original ACs are kept below for history; where an amendment note says "superseded", the amended text or the new AC wins.

## User story
As a phone visitor, I want a compact menu button that opens the section links while the Contact button stays visible, so that the header stays tidy, I can still reach every section, and I can always get to Contact in one tap.

## Acceptance criteria
- AC1 Given JS is enabled and the viewport is below 64em, When the page loads, Then `nav.js` removes `hidden` from the toggle, adds `.is-enhanced` to `.site-header`, and the link list becomes a closed panel; `aria-expanded="false"`, `aria-controls` points at the list.
  - Amended 2026-12-21 (§6.2.1 items 1, 2, 4): the closed panel is `ul.site-nav__list` with **6** links. Contact is not in the list and stays visible (AC10). `.is-enhanced` no longer switches the header to one row (AC11).
- AC2 Given the panel is closed, When the toggle is activated by click, Enter or Space, Then the panel opens and `aria-expanded="true"`; activating it again closes it.
- AC3 Given the panel is open, When Escape is pressed, Then it closes and focus returns to the toggle.
- AC4 Given the panel is open, When a link inside it is activated or the user clicks outside the header, Then the panel closes (and the link still navigates).
- AC5 Given the menu, When inspected, Then there is no focus trap and no scroll lock (non-modal disclosure, §6.2), and the open panel does not cover the focused element.
  - Amended 2026-12-21 (§6.2.1 item 5): extended by AC13 (panel height limit and internal scroll).
- AC6 Given a resize across 64em, When the viewport becomes ≥ 64em, Then the inline nav is shown, the toggle is hidden, and no stale open state remains.
- AC7 Given reduced motion, When the panel opens, Then it appears instantly; with no-preference, the open/close transition uses `--dur-base`/`--ease-in-out` on opacity/transform only, in `motion.css` block `nav`.
- AC8 Given JS is disabled, When the page loads, Then the P4-07 scrollable link row is unchanged.
  - **Amended 2026-12-21 (§6.2.1 items 3 and 6): AC8 is superseded by AC14.** Without JS the row changes on purpose: Contact sits outside the scrolling list at the row end, and the list gets the edge-fade cue.
- AC9 Given a screen reader (VoiceOver), When using the toggle, Then it announces "Menu, button, collapsed/expanded".

**Added 2026-12-21 (architecture §6.2.1)**
- AC10 Markup (§6.2.1 item 1). Given the `header` region, When inspected, Then `a.button.button--primary.site-nav__cta` (Contact → `#contact`) is **outside** `ul.site-nav__list` and is the last child of `nav.site-nav`, directly after the list; the list holds exactly the 6 links About · Experience · Projects · AI · Work with me · How it's built. The §3.1 order, visual order and tab order are unchanged at every width, and `document.querySelectorAll('.site-nav a[href^="#"]').length` is 7 (P4-22's selector still matches the CTA). The move is made in the HTML, not by JS. This supersedes P4-07 AC1 ("a `ul` of 7 links").
- AC11 Two rows with JS (§6.2.1 item 2, §3.4). Given JS enabled and widths 320, 375 and 768 px, When the page is scrolled to 1500 px, Then the header keeps two rows: the brand row has scrolled away and only the 64 px nav row is pinned (header top at −64 px, pinned band exactly `--header-h`), the same as without JS. The `.site-header.is-enhanced` rules that switched to one row (`inset-block-start: 0`, single-row grid) are removed. At ≥ 64em nothing changes (one row, pinned at 0).
- AC12 Nav row with JS (§6.2.1 item 4). Given JS enabled, below 64em, When rendered at 320 px, Then the nav row shows the toggle at the inline start and Contact at the inline end, both fully inside the viewport, each at least `--target-min` (44×44 px), with no horizontal page scroll; the closed list takes no space in the row.
- AC13 Open panel (§6.2.1 item 5). Given JS enabled, below 64em and the panel open, When inspected, Then the list has `position: absolute; inset-block-start: 100%` of `.site-header`, `inset-inline: 0`, `max-block-size: calc(100dvh - 2 * var(--header-h))`, `overflow-y: auto` and `overscroll-behavior: contain`, and has no `z-index` of its own (it lives in the header's stacking context, §4.10). Given a **568×320 landscape** viewport at the top of the page and scrolled to 1500 px, When the panel is opened, Then it is at most 192 px tall, every one of the 6 links can be reached by scrolling inside the panel and by Tab (the focused link scrolls into view inside the panel, with its focus ring not clipped), the page behind can still be scrolled (no scroll lock), and focus is not trapped.
- AC14 No-JS row and edge-fade cue (§6.2.1 items 3 and 6, §11 "Nav row scroll cue"). Given JS disabled, below 64em, When rendered at 320 and 375 px, Then: the nav row is a grid `minmax(0, 1fr) auto` with the scrollable list first and Contact second; Contact never scrolls off-screen; `.site-nav__list` has `mask-image: linear-gradient(to left, transparent, black var(--space-6))`, `padding-inline-end: var(--space-6)` and `scroll-padding-inline-end: var(--space-6)`; scrolling the row to its end shows the last link fully clear of the fade; tabbing through the 6 links scrolls each focused link (with its focus ring) fully clear of the fade (2.4.11; R29 O4). Given JS enabled (`.is-enhanced`) or a viewport ≥ 64em, When rendered, Then no mask is applied. The cue is static: it lives in `layout.css` block `header-nav`, not in `motion.css`, and does not change under reduced motion.
- AC15 Regression (RAID AR-10). Given the changed header, When re-tested at 320, 768 and 1024 px with JS on and with JS off, Then: **P4-07 AC7** passes (focus order skip link → brand → [toggle, when JS is on] → the 6 links when visible → Contact; focus always visible; never hidden behind the header); **P4-07 AC8 / QA wave 1d D1** passes (`aria-current="true"` set on the Contact pill shows the accent bar below the pill, and on a list link shows the underline bar); the **M-07.1** check passes (scrolled to 1500 px, focus on a nav link or the toggle, Shift+Tab to the brand: the brand link is fully visible, and moving focus back to the nav row returns the header to the 64 px pinned band); anchor targets still land 80 px (±1 px) from the top (§3.4, P4-39 AC6).
- AC16 Security (security review wave 1d, O2; architecture §6.1). Given `nav.js`, When grepped, Then it contains no `innerHTML`, `outerHTML`, `insertAdjacentHTML`, `document.write` or `eval`; it changes the DOM only through `hidden`, `classList`, `setAttribute`/`removeAttribute` and event listeners. Its listeners do not use `passive: false` or call `preventDefault` on scroll or touch events (no scroll lock).
- AC17 Budget (§8.2). Given `wc -c` over `site/assets/css/*.css` before and after this task, When compared, Then the delta is **≤ 450 B** across `header-nav`, `nav-toggle` and `nav` (motion); removed P4-07 one-row rules count toward the saving. The 20% flex of §8.2 rule 2 applies only if the running total is on or under its line.

## Content sources
None.

## Out of scope
Active link highlight behavior (P4-22). The scroll progress bar (P4-26). A scroll-state-aware fade (accepted trade-off AT-4). Any change at ≥ 64em.

## Notes for Coding Agent
- ~~Modify: `site/assets/js/modules/nav.js`; `motion.css` block `nav`. Style the state via `[aria-expanded="true"]` and `.is-enhanced` in the existing `nav-toggle`/`header-nav` blocks only if P4-07 left a gap (coordinate through the PM, do not rewrite P4-07 styles).~~ Superseded 2026-12-21.
- **Write access (amended 2026-12-21, §6.2.1 item 7, RAID AR-10; the PM routes it):**
  - `site/assets/js/modules/nav.js` (whole file).
  - `site/index.html` region `header` (owned by P4-07, DONE): move the Contact link out of the `ul` (AC10). Keep `<!-- slot:scroll-progress (P4-26) -->` in place.
  - `layout.css` block `header-nav` (P4-07): remove the one-row `.is-enhanced` layout and its `inset-block-start: 0` override; add the no-JS row grid and the edge-fade cue. Keep the M-07.1 brand-focus pin rules.
  - `components.css` block `nav-toggle` (P4-07): panel rules of AC13; drop the now-obsolete `.site-nav__list .site-nav__cta` panel margin rule (Contact is no longer in the panel).
  - `motion.css` block `nav` (P4-21).
  - Block markers keep their original owner labels.
- Tokens (from P4-39): `--target-min`, `--border-width`, `--z-header` (header only; nothing new gets a `z-index`), `--focus-ring-width` + `--focus-ring-offset` (scroll containers pad by at least 5 px so the ring is not clipped; the row's `--space-2` already does). `black` and `transparent` inside `mask-image` are allowed (alpha-only mask, not design colors, §6.2.1 item 6); no other raw colors.
- Use unprefixed `mask-image` as specified. If QA finds a supported Safari that needs `-webkit-mask-image`, raise it with the PM before adding bytes.
- Refs: architecture.md §3.4, §4.10, §6.1, §6.2 (nav.js row), §6.2.1, §7, §8.2, §11, §12 (AR-10, AT-4).
