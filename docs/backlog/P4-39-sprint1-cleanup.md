# P4-39: Sprint 1 CSS cleanup: new tokens, single scroll offset, chip border, comment trim
- Phase/Epic: 4 Build / E1 Foundation | Priority (MoSCoW): Must | Estimate (S/M/L): M (small end: mechanical edits, but 4 files plus a visual-regression check) | Depends on: P4-02, P4-04, P4-06, P4-07, P4-08 (all DONE in Sprint 1) | Status: TODO
- Sprint: Sprint 2, wave 2a. **Must merge before any wave 2a section task (P4-09 to P4-14) touches CSS**, so that they build on the new tokens. The PM may run it as its own branch ahead of the section tasks.
- Origin: Sprint 1 review decisions (`docs/task-log.md`, 2026-12-21: R24 fix, token cleanup); architecture amendments A3, A4, A5 and the A2 reclaim step (architecture.md "Amendments after Sprint 1 review", §3.4, §4.1, §4.2, §4.10, §5.1, §8.2, §11; ADR 0008); RAID R23, R24, R28.

## User story
As the Coding Agents building the Sprint 2 sections, I want shared values (target size, border width, focus offset, layers) as tokens, one scroll-offset rule and leaner CSS comments, so that new sections reuse the same values, anchor jumps land about 80 px from the top, and the CSS budget has room for the remaining sections.

## Acceptance criteria

**Tokens (A4, A5)**
- AC1 Given `tokens.css`, When inspected, Then it contains, inside `:root` and the existing `block:tokens`, a group headed `/* -- 4.10 Sizing, border, focus, layers -- */` with exactly these values: `--target-min: 2.75rem`, `--border-width: 1px`, `--focus-ring-offset: 3px`, `--z-header: 100`, `--z-skip-link: 1000`. `--focus-ring-width: 2px` keeps its value (it may move into this group). `--color-border-accent: #494377` is added to the "4.1 Color: neutrals" group, after `--color-border-strong`. No existing token changes value, and the file still has no selector other than `:root`.

**Literals replaced by tokens (A4, §4.10)**
- AC2 Given all 6 CSS files, When grepped, Then there are zero matches for `calc(var(--space-7) - var(--space-1))` and for a raw `44px`; every former occurrence (`.button`, `.site-nav__link`, `.site-header__brand`, `.nav-toggle` inline and block size, `.site-footer__link`, `.skip-link`) uses `var(--target-min)` instead, and each element's computed size is unchanged (44 px).
- AC3 Given all 6 CSS files, When grepped for `1px`, Then the only matches are in `tokens.css` (token definitions and the existing shadow values) and inside the visually-hidden technique (`.u-visually-hidden`, `.skip-link:not(:focus)`), which §4.10 exempts. Every border and divider uses `var(--border-width)`: `.button`, `.card`, `.chip` (AC7), `.nav-toggle`, the expanded nav panel `border-block-end`, `.site-footer` `border-block-start`, and the header divider `box-shadow: 0 var(--border-width) 0 var(--color-border)`.
- AC4 Given `base.css`, When inspected, Then `:focus-visible` reads `outline: var(--focus-ring-width) solid var(--color-signal); outline-offset: var(--focus-ring-offset);` (§11), and no raw `outline-offset` value remains in any file.
- AC5 Given all 6 CSS files, When grepped with `grep -nE 'z-index:[[:space:]]*-?[0-9]' site/assets/css/*.css`, Then there are zero matches. `.site-header` uses `z-index: var(--z-header)` and `.skip-link` uses `z-index: var(--z-skip-link)`. No other `z-index` declaration exists (the nav panel and later the progress bar sit inside the header and use DOM order, §4.10).

**Single scroll offset (A3, R24)**
- AC6 Given `base.css`, When inspected, Then `html` has `scroll-padding-top: calc(var(--header-h) + var(--space-4))`, the `[id] { scroll-margin-top: … }` rule is gone, and no `scroll-margin` property appears in any CSS file (§3.4). Given the page at 320, 768 and 1440 px (JS on and off, scrolled down first), When each nav link and the skip link are activated, Then the top edge of the target lands 80 px (±1 px) from the top of the viewport (it was 144 px at ≥ 64em), and the section heading is fully visible below the pinned band.

**Chip border (A5, R23)**
- AC7 Given `.chip`, When inspected, Then it has `border: var(--border-width) solid var(--color-border-accent)`, keeps `--color-accent-tint` fill, `--color-text` text, `--radius-sm` and its current padding, and has no `:hover`, `:focus` or `cursor` styles (chips are static labels, §4.2). Given a scratch fixture (in the scratchpad, never committed) with a `ul.chip-list` inside an `article.card` at 320 and 1440 px, When rendered, Then each chip shows a visible pill outline; QA records the measured outline contrast against §4.2 (1.87:1 on surface-2, decorative, not a 1.4.11 failure).

**Comment rule and budget (A2, §5.1, §8.2)**
- AC8 Given the edited files, When read, Then every file header comment is one line, and every other comment is one line of at most 100 characters holding only a contrast ratio, a WCAG SC, a § reference or a non-obvious "why". All block markers `/* == block:… == */` and `/* == /block:… == */` are unchanged, and every contrast ratio and WCAG SC reference that exists today is kept (it may be shortened). No rule or declaration is deleted except the `[id]` rule (AC6) and the raw values replaced in AC2–AC5.
- AC9 Given `wc -c site/assets/css/*.css`, When summed after the change, Then the total is **≤ 22,522 B** (baseline 24,022 B, net reclaim ≥ 1,500 B, §8.2). The PR description shows the before and after per-file numbers.

**No regressions**
- AC10 Given full-page screenshots before and after at 320, 768 and 1440 px, with JS on and with JS off, at scroll position 0, When compared, Then they are pixel-identical. The only accepted differences anywhere on the page are the anchor landing offset (AC6) and the chip outline (AC7; no chips are on the page yet, so none are expected).
- AC11 Given keyboard use at 320, 768 and 1024 px, When the P4-04 and P4-07/P4-08 focus checks are re-run, Then: the skip link appears top-left above the header on focus, at least 44×44 px, and moves focus to `main`; the focus ring is the same 2 px signal outline with a 3 px offset on every link and button; the header stays sticky with a 64 px pinned band; the **M-07.1** check still passes (scrolled to 1500 px, a nav link focused, Shift+Tab: the brand link is fully visible in the viewport); and **QA wave 1d D1** still passes (`aria-current="true"` set on the Contact pill shows the accent bar below the pill). Footer links are unchanged (at least 44 px, muted to text on hover).
- AC12 Given `.github/scripts/pr-checks.sh` on the branch, When run, Then it exits 0. Zero console errors and zero CSP violations on load.

## Content sources
None (no copy or career content changes).

## Out of scope
- The mobile header changes of §6.2.1 (Contact outside the list, removal of the one-row `.is-enhanced` layout, panel max height, edge fade): P4-21, Sprint 3. Leave the existing `.is-enhanced` rules in place; only swap their literals for tokens.
- Any change to `index.html`, JS, `sections.css` blocks, `layout.css` block `primitives`, or any empty block owned by a later task.
- New tokens beyond §4.1 and §4.10; tokenizing the visually-hidden 1 px sizes, `--monogram-border` or `--motif-line-width` (§4.10 keeps them as they are).
- Merging CSS files or adding a build step (ADR 0008).

## Notes for Coding Agent
- **Write access (exact block ownership for this task only, granted by the PM for wave 2a):**

| File | Blocks P4-39 may edit | Original owner | What changes |
|---|---|---|---|
| `site/assets/css/tokens.css` | `block:tokens` (whole file) | P4-02 | AC1: add the 4.10 group and `--color-border-accent`; trim comments |
| `site/assets/css/base.css` | `block:base` (whole file) | P4-04 | AC2 `.skip-link` target size; AC4 focus offset; AC5 skip-link layer; AC6 scroll offset; trim comments |
| `site/assets/css/layout.css` | `block:header-nav`, `block:footer` | P4-07, P4-08 | AC2 brand and footer targets; AC3 header divider and footer border; AC5 header layer; trim comments. **Not** `block:primitives` |
| `site/assets/css/components.css` | `block:button-card-chip`, `block:nav-toggle` | P4-06, P4-07 | AC2 button, nav link and toggle sizes; AC3 borders and the panel border; AC7 chip border; trim comments. **Not** the empty later blocks |
| `site/assets/css/motion.css` | `block:hover` | P4-06 | Comment trim only (§8.2 lists it). The two identical `transition` lists for `.button` and `.card` may be merged into one `.button, .card` rule, because the computed styles are identical |
| all 6 CSS files | the file header comment (lines above the first block marker) | P4-01 | Shorten to one line (§5.1 comment rule). Keep the file name and § reference |

- Block markers keep their original owner labels (for example `/* == block:base (P4-04) == */`). Do not relabel them to P4-39.
- Token naming and values: architecture.md §4.1 (`--color-border-accent`), §4.10 (table and naming rule). Scroll offset: §3.4 (one mechanism only). Focus ring: §11. Chip: §4.2 "Chips inside cards". Comment rule: §5.1. Reclaim rules: §8.2 rule 1 (do not delete block markers, contrast or WCAG notes, or any rule).
- Keep the M-07.1 brand-focus pin rules in `block:header-nav` (`:has(.site-header__brand:focus)` and its `:focus-within` fallback) exactly as they are, apart from comments.
- Measuring AC9: `wc -c site/assets/css/*.css` on `main` before branching (expected 24,022 B) and on the branch before the PR. QA reports the delta (§8.2).
- AC10 method (suggested): headless Chrome screenshots of `http://127.0.0.1:<port>/` served with `python3 -m http.server --directory site`, before and after, at each width, with JS enabled and disabled; compare with any pixel-diff tool already on the machine (no npm install), or by hash of the PNGs. Take each screenshot on a second load (fonts cached), because `font-display: optional` can otherwise swap fonts between runs.
- Branch: `feature/P4-39-sprint1-cleanup` (or the wave branch the PM names). Commit type `refactor(css)` or `style(css)`, for example `refactor(css): tokens for target size, borders, focus offset and layers — P4-39`.
- Reviewers: Code Review checks AC1–AC9 by grep and diff; QA checks AC6, AC7, AC10, AC11 in the browser and the byte total; Security checks that no file outside the table changed and that `pr-checks.sh` passes.
