# P4-07: Site header and primary navigation (no-JS baseline)
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-04, P4-05, P4-06 | Status: TODO

## User story
As a recruiter, I want a fixed header with links to the key sections and an always-visible Contact button, so that I can jump to experience or email from anywhere on the page.

## Acceptance criteria
- AC1 Given the `header` region, When inspected, Then it contains a brand link to `#top` (text "Nvard Baghdasaryan" or "NB" plus visually-hidden full name), and `nav.site-nav[aria-label="Primary"]` with a `ul` of 7 links in this order: About · Experience · Projects · AI · Work with me · How it's built · Contact (§3.1), pointing to `#about #experience #projects #ai #services #how-built #contact`.
  - **Amended 2026-12-21 (architecture A6, §6.2.1 item 1): AC1 is superseded** for the list structure. `ul.site-nav__list` holds **6** links (About to How it's built). The Contact link `a.button.button--primary.site-nav__cta` moves out of the `ul` and becomes the last child of `nav.site-nav`, right after the list. Link order, visual order, tab order and the targets do not change. Delivered by P4-21 (AC10), which gets write access to this region.
- AC2 Given the Contact link, When rendered, Then it is styled as the primary button with `--radius-pill`.
- AC3 Given the header, When rendered, Then its height is exactly `--header-h`, it stays at the top while scrolling (sticky or fixed), and it uses `--color-surface`/`--color-bg` so text contrast matches §4.2.
- AC4 Given a toggle button `button.nav-toggle[data-js="nav-toggle"][aria-expanded="false"][aria-controls=<menu id>][hidden]` with an accessible name "Menu" and an `aria-hidden` inline SVG icon, and the list carries `data-js="nav-menu"` and that id, When JS is off, Then the toggle stays hidden.
- AC5 Given JS is off and a viewport below 64em (e.g. 320 px), When the page loads, Then all 7 links are visible as one horizontally scrollable row under the brand, each ≥ 44 px tall, and the page itself has no horizontal scroll.
  - **Amended 2026-12-21 (architecture A6, §6.2.1 items 3 and 6): AC5 is superseded.** Below 64em without JS, the nav row is a grid `minmax(0, 1fr) auto`: the 6 links scroll sideways inside the list, and Contact sits at the row end and never scrolls off-screen. The list has a static edge-fade scroll cue at its inline end (`mask-image`, `padding-inline-end` and `scroll-padding-inline-end` of `var(--space-6)`), so a focused or last link can scroll clear of the fade. The page still has no horizontal scroll, and every link is still ≥ 44 px tall. Delivered by P4-21 (AC8, AC14).
  - Amended 2026-12-21 (architecture A3, A4): AC3 and AC7 are unchanged in behavior. The 2.4.11 clearance in AC7 now comes from the single `html` scroll padding of 80 px (§3.4, P4-39 AC6), and the header layer and sizes use `--z-header`, `--target-min` and `--border-width` (P4-39). P4-21 re-tests AC7 and AC8 after its header change (RAID AR-10).
- AC6 Given a viewport ≥ 64em, When rendered, Then the links appear inline next to the brand and the toggle is hidden.
- AC7 Given keyboard use, When tabbing, Then focus order is skip link → brand → 7 links in visual order, focus is always visible and never hidden behind the header (2.4.11).
- AC8 Given `.site-nav a[aria-current="true"]`, When styled, Then it is visually distinct by more than color alone (e.g. underline bar), ready for P4-22.

## Content sources
None (navigation labels from architecture.md §3.1).

## Out of scope
Toggle behavior (P4-21), active-section JS (P4-22), scroll progress bar (P4-26).

## Notes for Coding Agent
- Modify: `index.html` region `header`; `layout.css` block `header-nav`; `components.css` block `nav-toggle` (static styles, including `[aria-expanded="true"]` panel styles for P4-21, using `--color-surface-2` and `--shadow-2`).
- Refs: architecture.md §3.1, §3.4, §6.2 (nav.js row), §7, §11. Leave an empty `<!-- slot:scroll-progress (P4-26) -->` inside the header.
