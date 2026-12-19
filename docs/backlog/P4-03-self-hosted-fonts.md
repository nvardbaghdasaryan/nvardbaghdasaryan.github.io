# P4-03: Self-hosted fonts and license
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-01 | Status: TODO

## User story
As a visitor, I want the site's typefaces served from the same origin, so that the page looks distinctive without third-party requests or layout shift.

## Acceptance criteria
- AC1 Given `site/assets/fonts/`, When inspected, Then it contains exactly `space-grotesk-latin-wght-normal.woff2`, `inter-latin-wght-normal.woff2` (Fontsource, Latin subset, variable weight) and `OFL.txt` (SIL Open Font License covering both families, with their copyright lines).
- AC2 Given the two woff2 files, When their sizes are summed, Then the total is ≤ 110 KB (hard cap 140 KB, architecture.md §8).
- AC3 Given `index.html`, When inspected, Then the `slot:font-preload` contains exactly two `<link rel="preload" as="font" type="font/woff2" crossorigin href="assets/fonts/…">` tags and nothing else changed in the file.
- AC4 Given the page loads with the network panel open, When inspected, Then both fonts load from the same origin, each is requested once (preload is used, no "preloaded but not used" warning after P4-04 is merged), and no request goes to any other origin.

## Content sources
None.

## Out of scope
`@font-face` rules (P4-04, in `base.css`); italics; extra weights or families (need a new ADR, ADR 0004).

## Notes for Coding Agent
- Create the 3 files in `site/assets/fonts/`; edit only `slot:font-preload` in `site/index.html`.
- Record the Fontsource package version and download URL in the PR description (for the README later).
- Refs: ADR 0004, architecture.md §4.3, §10.1 item 8, RAID D6.
