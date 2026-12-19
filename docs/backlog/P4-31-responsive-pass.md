# P4-31: Responsive and cross-browser pass
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-30 | Status: TODO

## User story
As a visitor on a small phone, a tablet or a wide desktop, in any modern browser, I want the layout to look intentional, so that the site feels professional wherever I open it.

## Acceptance criteria
- AC1 Given widths 320, 375, 768, 1024, 1280, 1440 and 1920 px, When each is viewed, Then there is no horizontal page scroll, no overlapping or clipped text, and each section matches its breakpoint layout in architecture.md §7.
- AC2 Given latest Chrome, Firefox and Safari (desktop) and Safari iOS + Chrome Android (real device or emulator), When the page is used, Then layout, fonts, nav, relay and copy-email behave as specified; Firefox shows no progress bar (accepted, R14).
- AC3 Given each browser, When the console is checked, Then there are zero errors and zero CSP violations (§10.3).
- AC4 Given a long word case ("Baghdasaryan", the email address), When viewed at 320 px, Then neither overflows.
- AC5 Given landscape on a 320×568-class phone, When the mobile menu is open, Then all links are reachable.
- AC6 Given findings, When fixed, Then fixes stay in the owning blocks and screenshots at each width are linked in `docs/qa/P4-31.md`.

## Content sources
None.

## Out of scope
Browsers older than evergreen (AA-1); IE.

## Notes for Coding Agent
- Touches many CSS files: run after P4-30, with no other build PR open.
