# P4-06: Shared components: button, card, chip (+ hover transitions)
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-02 | Status: TODO

## User story
As a visitor, I want buttons, cards and skill chips that look and behave the same everywhere, so that I instantly recognize what is clickable and what is grouped.

## Acceptance criteria
- AC1 Given `.button--primary`, When rendered, Then it has `--color-accent` fill, `--color-on-accent` text, `--radius-md`, min 44×44 px; on hover/focus it uses `--color-accent-strong` and `--shadow-glow`.
- AC2 Given `.button--ghost`, When rendered, Then it has transparent fill, a 1px `--color-text-muted` border (9.02:1, §4.2), `--color-text` text, min 44×44 px.
- AC3 Given `.card`, When rendered, Then it uses `--color-surface-2`, `--color-border`, `--radius-lg`, `--shadow-1`, with `.card__title` at `--fs-xl`/`--lh-snug`.
- AC4 Given `.chip` inside `ul.chip-list`, When rendered, Then it uses `--color-accent-tint` background, `--color-text` (never `--color-text-subtle`), `--fs-sm`, `--radius-sm`; chips wrap on narrow screens.
  - **Amended 2026-12-21 (architecture A5, §4.1, §4.2; RAID R23): AC4 is extended.** `.chip` also has `border: var(--border-width) solid var(--color-border-accent)` (`#494377`), because the tint fill is 1.00:1 against a card (`--color-surface-2`) and the chip is not visible as a shape there. The border is decorative (1.87:1 on surface-2), deliberately below 3:1 so chips do not look clickable; chips have no hover, focus or cursor styles. Delivered by P4-39 AC7.
  - Amended 2026-12-21 (architecture A4, §4.10): AC1 and AC2 keep their behavior, but the 44×44 px minimum is `var(--target-min)` and the 1px borders (button, card) are `var(--border-width)`. Delivered by P4-39.
- AC5 Given `motion.css` block `hover`, When inspected, Then color/background/box-shadow transitions for `.button` and `.card` use `--dur-fast` and sit inside `@media (prefers-reduced-motion: no-preference)`; with reduced motion, states change instantly.
- AC6 Given a demo of the three components (temporary, not committed) or the first section that uses them, When checked with a contrast tool, Then all text pairs match §4.2.

## Content sources
None.

## Out of scope
Section-specific components (monogram, timeline, etc.).

## Notes for Coding Agent
- Modify only `components.css` block `button-card-chip` and `motion.css` block `hover`.
- Refs: architecture.md §4.1–4.6, §5.1–5.2. A `.button` may wrap an `<a>`; style the class, not the element.
