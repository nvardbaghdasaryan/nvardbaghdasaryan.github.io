# P4-05: Layout primitives: container, section shell, grid
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-02 | Status: TODO

## User story
As a visitor on any screen from 320 px to 1440 px+, I want consistent page width, spacing and section headers, so that the page feels ordered and is easy to scan.

## Acceptance criteria
- AC1 Given `.container`, When rendered, Then max width is `--container-max`, inline padding is `--gutter`, and it is centered.
- AC2 Given `.section`, When rendered, Then block padding is `--section-pad`; `.section:nth-of-type(even)` (or an equivalent single-class modifier) uses `--color-surface` for alternating backgrounds.
- AC3 Given `.section__label` and `.section__num`, When rendered, Then the label uses `--font-mono`, `--fs-xs`, uppercase, `--tracking-label`, `--color-text-muted`; the number uses `--color-accent`.
- AC4 Given `.grid` primitives, When inspected, Then they provide a 1-column base and modifiers for 2-up at `min-width: 48em` and 3-up at `min-width: 64em`, using `--grid-gap` (§7). Media queries use `em`.
- AC5 Given widths 320, 375, 768, 1024, 1280, 1440, 1920, When the section shells are viewed, Then nothing overflows horizontally.

## Content sources
None.

## Out of scope
Header, nav and footer layout (P4-07, P4-08); per-section composition (`sections.css`).

## Notes for Coding Agent
- Modify only the `primitives` block of `site/assets/css/layout.css`.
- Tokens: §4.4, §4.3 (`--fs-xs`, `--tracking-label`). Breakpoints: §7. No raw colors.
