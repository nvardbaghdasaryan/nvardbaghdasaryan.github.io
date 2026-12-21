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

### Amendment 2026-12-21 (wave 2b: task-log P4-19 entry; security review S-2b-2)
The ACs above stay as history. Where they conflict, these amended ACs win.
- **AC1 (clarified):** P4-19 ships the button as `<button type="button" class="button button--ghost copy-email" data-js="copy-email" hidden>Copy email</button>`. Its space is reserved by `.copy-email[hidden]{visibility:hidden}`, so it takes layout space but is not visible, focusable or announced. When support exists, the JS removes the `hidden` attribute (for example `btn.hidden = false`). It must not toggle classes or inline styles to show the button, and it must not change the reserved-space CSS.
- **AC2 (amended):** the copied value is the fixed address from the static markup, meaning the `href` or visible text of the adjacent `mailto:` link that P4-19 ships. It must never be read from user-editable input, a URL parameter, storage or any other runtime source (S-2b-2).
- **AC4 (superseded):** the failure message is exactly **"Copy failed"**. The longer fallback text ("Copy failed, please select the address") wraps at 320 px and causes a 59 px layout shift, so it must not be used. Nothing throws to the console.
- **AC5 (extended):** both status strings, "Email copied" and "Copy failed", fit on one line beside the button at 320 px (about 130 px available). With either message showing, the contact block's height does not change at 320, 375, 768 or 1440 px (0 px shift, CLS 0).
- **AC8 (new, S-2b-2):** the status text is set only with `textContent`. Code review checks that `copy-email.js` has no `innerHTML`, `insertAdjacentHTML` or `outerHTML`.

## Content sources
None.

## Out of scope
Obfuscation (rejected, ADR 0006).

## Notes for Coding Agent
- Modify only `site/assets/js/modules/copy-email.js`. Use `textContent`. Refs: architecture.md §6.2, ADR 0006.
