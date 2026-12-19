# P4-25: Copy email button — `copy-email.js`
- Phase/Epic: 4 Build / E3 Interactivity | Priority (MoSCoW): Should | Estimate (S/M/L): S | Depends on: P4-19, P4-20 | Status: TODO

## User story
As a webmail user whose mailto link opens nothing, I want a one-click "Copy email" button, so that I can paste her address into my email client.

## Acceptance criteria
- AC1 Given JS and `navigator.clipboard` exist, When the page loads, Then the button's `hidden` is removed; otherwise it stays hidden.
- AC2 Given the button, When activated by click, Enter or Space, Then the address is copied, read from the adjacent mailto link's visible text (never hard-coded in JS), and the `role="status"` region reads "Email copied".
- AC3 Given the status message, When 3 seconds pass, Then it is cleared.
- AC4 Given the clipboard write fails, When activated, Then the status reads a short fallback (e.g. "Copy failed, please select the address") and nothing throws to the console.
- AC5 Given the button appears, When measured, Then no layout shift occurs (space reserved by P4-19); button ≥ 44×44 px, focus visible.
- AC6 Given VoiceOver/NVDA, When activated, Then "Email copied" is announced once, politely.
- AC7 Given JS disabled, When viewed, Then the button is absent and the address is visible.

## Content sources
None.

## Out of scope
Obfuscation (rejected, ADR 0006).

## Notes for Coding Agent
- Modify only `site/assets/js/modules/copy-email.js`. Use `textContent`. Refs: architecture.md §6.2, ADR 0006.
