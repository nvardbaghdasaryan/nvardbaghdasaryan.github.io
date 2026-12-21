# P4-04: Base styles: `@font-face`, reset, typography, focus, skip link, utilities
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-02, P4-03 | Status: TODO

## User story
As a visitor using any device or input method, I want readable, high-contrast text and a clearly visible focus indicator, so that I can read and navigate the page comfortably.

## Acceptance criteria
- AC1 Given `base.css`, When inspected, Then it contains two `@font-face` rules (Space Grotesk, Inter) with `font-weight: 300 700`, `font-display: optional`, the Fontsource Latin `unicode-range`, and `src` pointing to the P4-03 files (ADR 0004).
- AC2 Given the page, When rendered, Then `body` uses `--color-bg`, `--color-text`, `--font-body`, `--fs-base`, `--lh-body`; `h1`–`h3` use `--font-display`, `--tracking-tight` and the sizes/line-heights of §4.3; prose is capped at `--measure`.
- AC3 Given any interactive element, When it receives keyboard focus, Then a 2px `--color-signal` outline with 3px offset is visible (§11); no rule sets `outline: none` without a replacement.
- AC4 Given links inside prose, When rendered, Then they are underlined with `text-underline-offset: 0.2em` (1.4.1).
- AC5 Given `html`, When inspected, Then `scroll-padding-top: var(--header-h)` is set and every `[id]` target has `scroll-margin-top: calc(var(--header-h) + var(--space-4))` (§3.4, §11). `scroll-behavior` is NOT set here (it belongs to `motion.css`).
  - **Amended 2026-12-21 (architecture A3, §3.4; RAID R24): AC5 is superseded.** The two values added up (64 + 80 = 144 px landing). New rule: `html { scroll-padding-top: calc(var(--header-h) + var(--space-4)); }` (80 px) and **no** `scroll-margin` on any element; the `[id]` rule is removed. Delivered by P4-39 AC6. `scroll-behavior` stays out of `base.css`.
- AC6 Given the skip link, When not focused, Then it is visually hidden but in the accessibility tree; When focused, Then it is visible at the top-left above the header, with ≥ 44×44 px target.
  - Amended 2026-12-21 (architecture A4, §4.10, §11): AC3 and AC6 keep their behavior, but the values come from tokens: `outline-offset: var(--focus-ring-offset)`, skip-link size `var(--target-min)`, skip-link layer `z-index: var(--z-skip-link)`. Delivered by P4-39.
- AC7 Given `.u-visually-hidden` and `.u-nowrap`, When inspected, Then they exist and are the only `u-*` utilities; `!important` appears only inside `.u-visually-hidden`.
- AC8 Given `::selection`, When text is selected, Then it uses `--color-on-accent` on `--color-accent`.
- AC9 Given `base.css`, When grepped, Then it contains no component classes, no raw hex, no `transition`/`animation`.
- AC10 Given 200% browser zoom and text-only zoom 200%, When the page is viewed at 320 CSS px, Then no text is clipped and there is no horizontal scroll caused by base styles.

## Content sources
None.

## Out of scope
Layout, components, motion.

## Notes for Coding Agent
- Modify only `site/assets/css/base.css` (whole file).
- Refs: architecture.md §4.3, §5.1 row 2, §5.2, §11; ADR 0004.
