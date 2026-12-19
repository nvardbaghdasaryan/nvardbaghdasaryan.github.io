# ADR 0002: Design token system and visual identity

| Field | Value |
|---|---|
| Status | Accepted 2026-12-19 (G1: palette A "Ultraviolet Signal") |
| Date | 2026-12-19 |
| Deciders | Solution Architect; palette chosen by Nvard |
| Related | architecture.md §4, product brief §7 |

## Context

The brief asks for a "dark and bold tech" look that is **original**: it must not imitate Spotify (#191414 / #1DB954), Microsoft or any other brand. It needs one bright accent, high contrast, a modern sans-serif and generous spacing. Accent text must reach 4.5:1 on the dark background (WCAG 2.2 AA). There are no photos, so a monogram "NB" is the placeholder. The Coding Agent must not choose any values, and reviewers must be able to check consistency.

## Decision

1. **All visual values are CSS custom properties in `site/assets/css/tokens.css`.** Groups: color, font, type scale, line height, weight, tracking, spacing, layout, radius, shadow, motion. Components use only tokens: no raw hex values, pixel sizes or durations outside `tokens.css`.
2. **Palette structure:** 3 background layers (bg, surface, surface-2), 2 decorative borders, 3 text levels (text, muted, subtle), 1 primary accent (plus a strong variant and a solid tint), and 1 secondary "signal" accent. Two accent options share the neutrals:
   - **A "Ultraviolet Signal" (recommended):** accent `#9D8CFF`, signal `#4FD8EB`.
   - **B "Ember Signal":** accent `#FFB547`, signal `#4FD8EB`.
   Neither uses green or any brand's signature hue.
3. **Every text/background pair is computed** with the WCAG relative-luminance formula. The ratios are recorded in architecture.md §4.2. The lowest permitted pair is text-subtle on surface-2 at 4.82:1. Text-subtle on the accent tint is forbidden, because the margin is too thin (4.59 in palette B).
4. **Role rules:** the accent is for CTAs, links, section numbers and highlights. The signal color is for focus rings, the relay signal, stats numbers and the monogram node. Gradients (`--gradient-signal`) only go on non-text decoration. Never use gradient text.
5. **Type:** Space Grotesk (display) and Inter (body), with a system monospace for labels (fonts in ADR 0004). The fluid scale uses `clamp()` from 320 to 1440 px.
6. **Spacing:** 4 px base, 10 steps. Radius: 6 / 10 / 16 / pill. Shadows: 2 elevations plus a glow. Motion: 3 durations, a relay step, 2 easings, all switched off under reduced motion.
7. **Monogram:** a CSS tile with a gradient border and a signal "node" dot. The favicon is the same mark drawn as SVG paths (architecture.md §4.8).
8. **Theme hook:** tokens sit on `:root` only. A future light theme (a Could item) would be one `[data-theme="light"]` block that overrides color tokens, with no component changes.

## Alternatives considered

| Option | Why not |
|---|---|
| Spotify-like black + green | Explicitly forbidden by the brief. It would read as derivative |
| Pure black `#000` background | Harsh halation with bright text, and no room for surface layers. A near-black with a cool cast reads as "tech" and still gives 17.6:1 |
| Neon accent (e.g. `#00FF9C`, `#FF2BD6`) | Vibrates on dark backgrounds, looks gimmicky, and greens drift toward Spotify |
| Many accents / rainbow per section | Dilutes the "one bright accent" direction and makes contrast checking harder |
| Sass variables or a JSON token pipeline | Needs a build step (ADR 0001). Custom properties are native and inspectable |
| Translucent tints (`rgba`) for chips | Contrast would depend on the underlying layer. A solid `--color-accent-tint` keeps ratios deterministic |

## Consequences

- Positive: one place to change the identity; contrast is guaranteed by construction; reviewers can grep for raw hex values outside `tokens.css` as a check; swapping between palette A and B is a 5-line change.
- Negative: violet + cyan is a common "AI" pairing. Originality comes from the system as a whole (monogram node, signal relay, grid motif), not from the hues alone.
- Follow-up: QA re-measures the ratios in Sprint 1 with a contrast tool. Any value that differs by more than 0.1 goes back to the Architect.
