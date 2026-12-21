# Code Review: wave-2a0

Branch: `feature/wave-2a0` (uncommitted working tree vs `main`, `git diff main -- site/`). Date: 2026-12-21. Reviewer: Code Reviewer agent.
Spec: `docs/backlog/P4-39-sprint1-cleanup.md`; architecture amendments A1–A7, §3.4, §4.1, §4.2, §4.10, §5.1, §8.2, §11; ADR 0008.

| Task | Verdict |
|---|---|
| P4-39 Sprint 1 CSS cleanup | **PASS** (2 minor findings) |

## P4-39

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 Tokens | MET | `tokens.css:113-119`: group `/* -- 4.10 Sizing, border, focus, layers -- */` with `--target-min: 2.75rem`, `--border-width: 1px`, `--focus-ring-width: 2px` (moved, value unchanged), `--focus-ring-offset: 3px`, `--z-header: 100`, `--z-skip-link: 1000`. These match the §4.10 table exactly. `tokens.css:11`: `--color-border-accent: #494377` comes right after `--color-border-strong`, which matches the §4.1 value. The diff changes no existing token value (the monogram lines only have whitespace realigned). `:root` is still the only selector (`tokens.css:4`). |
| AC2 Target literals | MET | A grep for `calc(var(--space-7) - var(--space-1))` and `44px` finds nothing. `var(--target-min)` is used at `components.css:11-12` (.button), `:112` (.site-nav__link), `:162-163` (.nav-toggle), `layout.css:89` (brand), `:208-209` (footer link) and `base.css:158-159` (.skip-link). Before and after both resolve to 2.75rem = 44 px, so computed sizes do not change. |
| AC3 1px | MET | The only `1px` matches are `tokens.css:82-84` (shadows), `:110` (motif, exempt in §4.10), `:115` (token), `base.css:171-172` (`.skip-link:not(:focus)`) and `base.css:184-187` (`.u-visually-hidden`). `var(--border-width)` is used for .button `components.css:15`, .card `:58`, .chip `:93`, .nav-toggle `:165`, the panel `border-block-end` (expanded-panel rule) and the footer `layout.css:182`. The header divider is at `layout.css:75`. |
| AC4 Focus offset | MET | `base.css:141-145`: `outline: var(--focus-ring-width) solid var(--color-signal); outline-offset: var(--focus-ring-offset);`. This is the only `outline-offset` in the CSS. |
| AC5 z-index | MET | The spec grep `z-index:[[:space:]]*-?[0-9]` returns 0 matches. There are exactly 2 `z-index` declarations: `base.css:157` `var(--z-skip-link)` and `layout.css:73` `var(--z-header)`. |
| AC6 Single scroll offset | MET (static); runtime check belongs to QA | `base.css:38`: `scroll-padding-top: calc(var(--header-h) + var(--space-4))`. The `[id]` rule is gone and `scroll-margin` appears in no CSS file (`scroll-padding-inline` at `layout.css:121` is unrelated and existed before). Expected landing: 64 + 16 = 80 px. QA must confirm the 80 px ±1 landing in the browser. |
| AC7 Chip border | MET (static) | `components.css:89-97`: border `var(--border-width) solid var(--color-border-accent)`, tint fill, `--color-text`, `--radius-sm`, and padding unchanged. There are no `.chip` hover, focus or cursor rules. The comment `:79` records 1.87:1 as decorative (§4.2). The fixture render is the agent's evidence (`chip-*.png`) and QA verifies it. |
| AC8 Comments | MET (with minors) | Every file header is now one line (`*.css:1`). Every comment inside the edited blocks is one line of 100 characters or fewer. The block markers in all 6 files match `main` byte for byte, including the owner labels. All contrast ratios are kept. One SC reference was dropped (finding m1). The only deletions are the `[id]` rule and the `.button` / `.card` transition merge (`motion.css:6-12`). Main's two transition lists were identical, so computed styles do not change. Out-of-block and later-task blocks (`block:primitives`, the empty blocks, `sections.css` blocks) are unchanged; only the `sections.css` file header was edited, which is allowed. |
| AC9 Budget | MET | `wc -c`: base 4,240 + components 6,606 + layout 5,231 + motion 717 + sections 644 + tokens 4,061 = **21,499 B** (main 24,022 B; −2,523 B; cap 22,522 B). |
| AC10 No visual regression | Deferred to QA (agent evidence consistent) | The agent's before/after PNGs in the scratchpad `p439/shots/` have identical SHA-1 hashes at 320, 768 and 1440, with JS on and off. |
| AC11 Keyboard / focus re-checks | Deferred to QA | Static check: the M-07.1 pin rules (`layout.css` brand `:has()` / `:focus-within` media block) and the D1 CTA `::after` rule (`components.css`, `.site-nav a.site-nav__cta[aria-current="true"]::after`) have only comment changes. |
| AC12 pr-checks | MET | I ran `.github/scripts/pr-checks.sh` on the working tree: exit 0. |

### Architecture conformance
- Write access respected: changes are only in `block:tokens`, `block:base`, `block:header-nav`, `block:footer`, `block:button-card-chip`, `block:nav-toggle`, `block:hover` and the 6 file headers. `block:primitives` is untouched, which matches the agent's report. No HTML or JS changed.
- Token naming follows the §4.10 rule. No magic values remain for target size, border width, focus offset or layers.
- Progressive enhancement: unaffected. The change is CSS-only, and the scroll offset now comes from a single `html` rule that works with JS off.
- Content integrity: not applicable, because no copy changed.

### Findings
- [minor] m1: `layout.css:69`. The old header-block comment cited **2.4.11** (the pinned band "never exceeds --header-h, which html scroll-padding-top already clears (2.4.11)"). The new one-line comment drops that SC, so `layout.css` goes from 2 to 1 mention of 2.4.11. AC8 says every existing WCAG SC reference is kept, though it may be shortened. Required fix (can wait for the next task that touches `block:header-nav`, e.g. P4-21): add the SC back, e.g. `/* Sticky header (§3.4, §6.2, 2.4.11): below 64em only the nav row (--header-h) stays pinned */` (95 characters).
- [minor] m2: `layout.css:13`, `layout.css:45`. Two multi-line comments remain in `block:primitives`, so a literal reading of AC8 ("every other comment is one line") is not met for `layout.css`. The spec keeps `block:primitives` out of scope, and the PM's comments-only extension was optional, so this is not a defect of P4-39. Suggested fix: trim these when a task next owns `block:primitives`, or in a later reclaim pass.

No blocker or major findings.
