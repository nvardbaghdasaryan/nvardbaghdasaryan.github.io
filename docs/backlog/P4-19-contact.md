# P4-19: Contact section
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-04, P4-05, P4-06 | Status: TODO

## User story
As any visitor who is convinced, I want a clear way to email her and links to her profiles, so that I can start a conversation in one click.

## Acceptance criteria
- AC1 Given the `contact` region, When inspected, Then it has label "08 Contact", a large `h2`, one sentence, and the email address as visible text inside `<a href="mailto:<EMAIL>?subject=Portfolio%20inquiry">` (ADR 0006).
- AC2 Given the copy button markup, When inspected, Then there is `<button type="button" class="copy-email" data-js="copy-email" hidden>Copy email</button>` and an adjacent `<p role="status" class="copy-email__status">` that is empty; space for both is reserved so that showing them causes no layout shift (§8).
- AC3 Given profile links, When inspected, Then there are LinkedIn (URL from brief §8) and GitHub (`https://github.com/nvardbaghdasaryan`) links, each with visible text and an inline SVG icon with `aria-hidden="true"` and `focusable="false"`; no `target="_blank"`.
- AC4 Given the section, When grepped, Then there is no phone number, no `tel:`, no contact form, and the email is not obfuscated in any way.
- AC5 Given JS is disabled, When viewed, Then the address is visible, selectable and the mailto works; the copy button is not shown.
- AC6 Given targets, When measured, Then the mailto link, profile links and copy button are each ≥ 44×44 px; at 320 px the long address wraps or fits without horizontal scroll.
- AC7 Given the heading and sentence, When the sprint review happens, Then they are shown to Nvard for approval.

## Content sources
Brief §8 (approved channels), D1 (no phone), D2 (GitHub URL after rename), ADR 0006.

## Out of scope
Copy-email behavior (P4-25); availability statement (O4).

## Notes for Coding Agent
- Modify: `index.html` region `contact`; `components.css` blocks `contact-links` and `copy-email`; `sections.css` block `contact`.
- CSS allowance: 350 B (architecture §8.2), including the reserved copy-email space. Blocks `contact-links`, `copy-email` and `contact`. Targets use `var(--target-min)` (§4.10).
- Icons: simple inline SVG paths drawn by hand; do not copy LinkedIn/GitHub logo files from third-party sites if their license is unclear (use generic, simplified marks and note the source in the PR).
