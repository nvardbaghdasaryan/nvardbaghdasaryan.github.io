# P4-28: Favicon set from the NB monogram
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: none | Status: TODO

## User story
As a visitor with many tabs open, I want a recognizable NB icon in the tab and on my home screen, so that I can find her site again quickly.

## Acceptance criteria
- AC1 Given `site/assets/img/favicon.svg`, When inspected, Then it has a 32×32 viewBox, a `#0B0D12` rounded square (rx 7), "NB" drawn as geometric **paths** (no `<text>`) on a 32-unit grid with stroke width 3.5 in the accent `#9D8CFF`, and a `#4FD8EB` signal dot at the top-right (architecture.md §4.8). No scripts, no external references.
- AC2 Given `site/favicon.ico`, When inspected, Then it is 32×32 and visually matches the SVG.
- AC3 Given `site/assets/img/apple-touch-icon.png`, When inspected, Then it is 180×180, no transparency (bg color fill), visually matches the SVG.
- AC4 Given all three files, When their sizes are summed, Then the total is ≤ 10 KB (images budget, §8).
- AC5 Given the icon at 16 px in a browser tab, When viewed, Then "NB" is legible.

## Content sources
None.

## Out of scope
Head link tags (P4-27); web manifest (out of v1).

## Notes for Coding Agent
- Create the 3 files only. Hex values are allowed in the SVG (it is an image, not CSS).
- The `.ico`/`.png` exports are one-off manual steps. Use tools already on macOS if possible (e.g. `qlmanage`/`sips`); if no converter is available, stop and ask the PM, who may ask Nvard to export them. Do not add npm packages. Record the export method in the PR.
