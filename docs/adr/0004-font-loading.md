# ADR 0004: Font loading: self-hosted variable woff2, preloaded, `font-display: optional`

| Field | Value |
|---|---|
| Status | Accepted 2026-12-19 (G4) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; Nvard approves the typefaces |
| Related | ADR 0002, architecture.md §4.3, §8, §10.3 |

## Context

The identity needs a distinctive display face and a highly legible body face. Constraints:
- CLS must be 0, and the performance target is ≥ 95.
- No third-party requests: privacy, plus the brief's no-tracking rule.
- A strict CSP (`font-src 'self'`).
- At most 2 families plus an optional mono.
- No build step, so no automated subsetting pipeline.

## Decision

1. **Families:**
   - **Space Grotesk** (display: headings, name, monogram). Geometric, technical character.
   - **Inter** (body/UI). Excellent screen legibility.
   - Both are SIL Open Font License.
   - **Mono:** system stack only (`ui-monospace, SFMono-Regular, Menlo, Consolas, …`), with no download.
2. **Files:** one variable-weight woff2 per family, Latin subset, downloaded **once by hand** from Fontsource (`space-grotesk-latin-wght-normal.woff2`, `inter-latin-wght-normal.woff2`). They are committed to `site/assets/fonts/` together with `OFL.txt`. Budget: ≤ 110 KB together. No italics: use none in the design.
3. **Loading:**
   - Two `<link rel="preload" as="font" type="font/woff2" crossorigin>` tags in `<head>`, before the stylesheets.
   - `@font-face` in `base.css` with `font-weight: 300 700` (variable range) and **`font-display: optional`**.
   - A `unicode-range` for Basic Latin + Latin-1 + common punctuation (the Fontsource Latin range).
4. **Fallbacks:** `"Segoe UI", system-ui, -apple-system, Roboto, Arial, sans-serif`. If the webfont misses the short loading window on a first visit, the system font is used for that page view. There is no swap, and therefore no shift.
5. **CSP:** `font-src 'self'` only.

## Alternatives considered

| Option | Why not |
|---|---|
| Google Fonts CDN | Third-party request (privacy and the no-tracking rule), two extra origins in the CSP, and an extra DNS/TLS round-trip. Since browsers partition their caches, there is no cross-site cache benefit anymore |
| `font-display: swap` | Causes a visible reflow when the font arrives. Avoiding CLS would need hand-tuned `size-adjust`/`ascent-override` fallback metrics for 2 families, which is fragile without tooling |
| `font-display: block` | Invisible text for up to 3 s on slow networks, which hurts LCP and accessibility |
| System fonts only | Lightest option, but loses the distinct "bold tech" display voice the brief asks for |
| Static weights (400/600/700 files) | 3–4 files per family. A variable file is smaller in total and needs fewer requests |
| Third family for mono (JetBrains Mono) | About 40 KB for labels that are a few words long. The system mono is good enough |

## Consequences

- Positive: CLS from fonts is zero by design; the CSP is the simplest possible; there is no third party; preloads help the webfont win the loading window on most connections.
- Negative: on a slow first visit, a visitor may see system fonts for that page view (the font is then cached for the next visit). This is accepted (RAID AR-3).
- Negative: updating fonts is a manual download. That is rare and documented in the README.
- The Coding Agent must not add more weights, styles or families without a new ADR.

## Provenance (recorded at P4-03, 2026-12-19)

| File | Source | Bytes | sha256 |
|---|---|---|---|
| `space-grotesk-latin-wght-normal.woff2` | https://cdn.jsdelivr.net/fontsource/fonts/space-grotesk:vf@latest/latin-wght-normal.woff2 | 22,288 | `0640890476fc1198ab4de571fb658de443c4d85b66466ec09534a8737ab1ce9d` |
| `inter-latin-wght-normal.woff2` | https://cdn.jsdelivr.net/fontsource/fonts/inter:vf@latest/latin-wght-normal.woff2 | 48,368 | `7607354f1c7c3affaa83d5efbc70b35528d5f4a9d2976f5537c21a5ffc9caa90` |
| `OFL.txt` | SIL OFL 1.1 from github.com/floriankarsten/space-grotesk and github.com/rsms/inter, combined | 4,478 | — |

Downloaded by the PM with Nvard's approval. Fontsource version: `@latest` at download time (not pinned).
