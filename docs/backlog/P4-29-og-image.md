# P4-29: Open Graph share image
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Should | Estimate (S/M/L): M | Depends on: none (merge after P4-27 or together with it) | Status: TODO

## User story
As a recruiter sharing her link on LinkedIn or Slack, I want a branded preview image, so that the link looks credible and memorable.

## Acceptance criteria
- AC1 Given `design/og-image.svg`, When inspected, Then it is 1200×630 with: `#0B0D12` background with the 48px grid motif; the monogram tile on the left (240 px) with gradient border and signal dot; on the right the name in Space Grotesk Bold 64 px, the headline "Technical Program Manager & Applied AI Solution Builder" in 32 px with "Applied AI Solution Builder" in the accent; "nvardbaghdasaryan.github.io" in mono 24 px muted; a 6 px accent-to-signal gradient bar along the bottom (architecture.md §10.2).
- AC2 Given the SVG, When inspected, Then all text is converted to outlines (paths), so it renders identically without fonts.
- AC3 Given `site/assets/img/og-image.png`, When inspected, Then it is 1200×630 and < 150 KB.
- AC4 Given the image, When checked, Then text contrast on the background meets §4.2 values, nothing important sits within 60 px of the edges (crop safety), and no phone number or email appears.
- AC5 Given the PR, When previewed with a share debugger after release, Then the card shows the image (QA re-checks in P4-36).

## Content sources
Headline A1 (E33, E0). No other claims on the image.

## Out of scope
Per-section images; animated previews.

## Notes for Coding Agent
- Create: `design/og-image.svg`, `site/assets/img/og-image.png`. If P4-27 merged without OG image tags, add `og:image`, `og:image:alt`, size tags and `twitter:image` to `slot:icons-social` here.
- **Amended 2026-12-21 (code review wave-2b, P4-27 AC1 PARTIAL accepted): the conditional above has happened.** P4-27 merged without image tags, and a comment in `site/index.html` (`slot:icons-social`) marks where they go. Adding them is now in scope for this task. **AC6 (new):** Given `site/index.html`, When inspected, Then `slot:icons-social` contains exactly these five tags, in architecture §10.1 order and with absolute `https://nvardbaghdasaryan.github.io/` URLs: `og:image` (`…/assets/img/og-image.png`), `og:image:width` (1200), `og:image:height` (630), `og:image:alt` (a short description of the card with no claims beyond the headline), and `twitter:image`. The placeholder comment is removed, and no other head tag changes. These URLs resolve only after release (P4-36 AC4, S-2b-1).
- Outlining text and PNG export need a vector tool; if none is available without npm, ask the PM (Nvard may export it). Record the method in the PR.
