# P4-08: Footer
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-05 | Status: TODO

## User story
As a visitor who has scrolled to the end, I want copyright, profile links and a note on how the site was built, so that I can reach her elsewhere and discover the build story.

## Acceptance criteria
- AC1 Given the `footer` region, When inspected, Then it contains: "© 2026 Nvard Baghdasaryan"; a LinkedIn link (URL from product-brief.md §8); a GitHub link `https://github.com/nvardbaghdasaryan`; an email link `mailto:<EMAIL>?subject=Portfolio%20inquiry` (ADR 0006); and the text "Built by a 10-agent AI SDLC, directed by Nvard" linking to `#how-built`.
- AC2 Given the footer links, When inspected, Then none uses `target="_blank"`, every link has visible text, and each is ≥ 44 px tall.
- AC3 Given a viewport of 320 px, When rendered, Then the items stack without overflow; at ≥ 48em they sit on one or two rows.
- AC4 Given the footer, When grepped, Then it contains no phone number, no `tel:`, and no `nanchik`.
- AC5 Given text colors, When measured, Then muted text on the footer background is ≥ 4.5:1 (use `--color-text-muted`).

## Content sources
Product brief §8 (approved public contacts, D1 no phone, D2 GitHub URL after rename). "Directed by Nvard" reflects ownership: she directed the agents; do not say she hand-coded the site.

## Out of scope
Contact section (P4-19).

## Notes for Coding Agent
- Modify: `index.html` region `footer`; `layout.css` block `footer`.
- QA marks the GitHub link "pending rename" until P4-36 (architecture.md §9.3).
