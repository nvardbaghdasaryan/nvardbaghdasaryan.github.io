# Code Review: wave-1d

Branch: `feature/wave-1d` (uncommitted working tree vs `main` at 4ffedb5). Reviewer: Code Reviewer agent, 2026-12-20.
Scope: P4-07 (`index.html` region:header, `layout.css` block:header-nav, `components.css` block:nav-toggle), P4-08 (`index.html` region:footer, `layout.css` block:footer).

| Task | Verdict |
|------|---------|
| P4-07 | **FAIL** (1 major: M-07.1, the brand link can take focus while it is off-screen) |
| P4-08 | **PASS** (minors only) |

Block ownership: every source hunk sits inside its owner's markers (`index.html` lines 36-58 header and 166-179 footer; `layout.css` header-nav 72-170 and footer 172-228; `components.css` nav-toggle 114-231). Nothing changed outside these blocks. `tokens.css`, `base.css`, `motion.css`, `sections.css` and JS are unchanged.

Method: static review of `git diff main`, plus headless Chrome measurements on a scratch copy of `site/` with the CSP meta and scripts removed and a 4000px spacer added. The repository was not modified. Headless Chrome's minimum window is 500px, so 500px stands in for "below 64em". QA must still check 320px.

---

## P4-07: Site header and primary navigation: FAIL

| AC | Status | Evidence |
|----|--------|----------|
| AC1 | MET | Brand `index.html:39` → `#top`, full-name text. `nav.site-nav[aria-label="Primary"]` `:40`. `ul` `:45` with 7 links `:46-52` in §3.1 order, hrefs `#about #experience #projects #ai #services #how-built #contact` |
| AC2 | MET | Contact is `.button.button--primary.site-nav__cta` (`index.html:52`). `components.css:137-144` sets `--radius-pill` and wins over `.button` by source order at equal specificity |
| AC3 | MET (PM deviation D1 accepted, see below) | `layout.css:82-88` sticky. Rows are exactly `--header-h` (`:93`); ≥64em is one row with `block-size: var(--header-h)` (`:144-155`). Measured: 1280px header 64px, pinned at top 0. 500px header 128px, stuck at top −64, so the pinned band is 64px. Background `--color-bg` (§4.2: text 17.65:1, muted 9.02:1) |
| AC4 | MET | `index.html:41-44`: `button.nav-toggle[data-js="nav-toggle"][aria-expanded="false"][aria-controls="site-nav-menu"][hidden]`, SVG `aria-hidden="true" focusable="false"`, name "Menu" from a visually hidden span. List `id="site-nav-menu" data-js="nav-menu"` (`:45`). `.nav-toggle[hidden]{display:none}` (`components.css:186-188`) beats `.nav-toggle{display:inline-flex}`. Measured computed display: `none` |
| AC5 | MET (320px left to QA) | Single-column grid, nav in row 2 (`layout.css:90-95`). The list is `overflow-x:auto` (`:124-137`). Links are `min-block-size: calc(--space-7 − --space-1)` = 44px (`components.css:121`). Measured at 500px: link 44px tall, `documentElement.scrollWidth` equal to the viewport, list `scrollHeight` equal to `clientHeight` (64). See m-07.2 |
| AC6 | MET | `layout.css:143-160` inline flex row. `components.css:195-199` hides the toggle ≥64em |
| AC7 | **PARTIAL** | Order is skip link → brand → (toggle hidden, skipped) → 7 links, matching DOM and visual order. Focus ring room is kept inside the scroll container (`layout.css:131-132`). Content targets clear the pinned band (scroll-padding 64 = pinned height). **But** below 64em without JS, the brand link can be focused while it sits off-screen (M-07.1) |
| AC8 | MET | `components.css:148-164`: brighter text plus a 2px accent underline bar (`::after`), so the state is not shown by color alone. The pill's bar sits below the pill, inside the row's 64px box |

### Verdicts on PM decisions (P4-07)

- **D1, two-row header with `top: calc(-1 * var(--header-h))`.** Accepted. It meets AC3's intent: every row has a fixed height (no CLS, §8), and the band that stays pinned is never taller than `--header-h`. Scroll-padding stays correct. While the header is still in flow (scrollY < 64) it does not overlap content. Once it sticks, only 64px is pinned, which `html { scroll-padding-top: var(--header-h) }` clears. Focus moving into `main` is therefore not obscured (2.4.11 holds for content). The one gap is focus on the header's own brand row, which the pattern pushes off-screen: M-07.1.
- **Toggle `[hidden]` override and enhanced-panel styles with no nav.js.** Correct per spec. "Notes for Coding Agent" asks for static `[aria-expanded="true"]` panel styles using `--color-surface-2` and `--shadow-2` (`components.css:206-229`), and "Out of scope" excludes toggle behaviour (P4-21). The `.site-header.is-enhanced` hook matches §6.2, which says nav.js adds `.is-enhanced` to `.site-header`. There are no transitions in components.css, as §5.1 requires. Note for P4-21: RAID R26 (Contact hidden in the closed panel) is still open.

### Findings (P4-07)

- **[major] M-07.1: the brand link can be focused while off-screen below 64em without JS.** `layout.css:82-85` (`inset-block-start: calc(-1 * var(--header-h))`). When the page is scrolled past 64px, the brand row is stuck above the viewport (measured `brandTop = −54`). Shift+Tab from the first nav link, or any other way of focusing the brand, focuses the link while it stays off-screen. Chrome scrolled the page (2000 → 1224) but the stuck row did not move: after focus, `brandTop` was still −54. The focus indicator is invisible, so AC7 ("focus is always visible") fails, and so do 2.4.7 and 2.4.11 in spirit. **Required fix** (inside block:header-nav): pin the whole header while focus is inside it, e.g.
  ```css
  @media (max-width: 63.99em) {
    .site-header:focus-within { inset-block-start: 0; }
  }
  ```
  Verified on the scratch copy: after focus `brandTop = 10`, and the brand is visible. The 128px pinned height lasts only while focus is in the header, so it never covers a focused element in `main`. Re-run the AC7 check after the fix.
- **[minor] m-07.2: possible vertical scroll inside the nav row with classic (non-overlay) scrollbars.** `layout.css:124-137`. The list is 64px tall with 8px block padding, which leaves 48px for 44px links. A thin horizontal scrollbar that takes up space (Windows, or macOS set to "always show scrollbars") leaves less than 44px. Because `overflow-x:auto` makes `overflow-y` compute to `auto`, a second, vertical scrollbar can appear. Measured fine with overlay scrollbars. QA: check at 320px with scrollbars always shown. If it reproduces, add `overflow-y: hidden` or reduce `padding-block` to `--space-1`.
- **[minor] m-07.3: literal `z-index: 100`.** `layout.css:85`. There is no z-index token. It is consistent with the skip link's literal 1000 (`base.css:169`). Fold it into the planned token cleanup.
- **[nit] n-07.4:** link visual styles (`.site-nav__link`, `.site-nav__cta`, aria-current) live in components.css block:nav-toggle, while §5.1 lists only `.nav-toggle` there and `.site-nav` (layout only) in layout.css. The spec named only these two blocks and layout.css is "layout only", so this placement is defensible. No change needed.

---

## P4-08: Footer: PASS

| AC | Status | Evidence |
|----|--------|----------|
| AC1 | MET | `index.html:170` "© 2026 Nvard Baghdasaryan". LinkedIn `:172` matches brief §8. GitHub `:173` `https://github.com/nvardbaghdasaryan` (brief §8/D2, arch §9.3). Email `:174` is the brief §8 address with `?subject=Portfolio%20inquiry` (ADR 0006). Build note `:176` → `#how-built`, exact text |
| AC2 | MET | No `target=` in the region (grep). All links have visible text. `.site-footer__link` min 44×44 (`layout.css:203-212`). Measured footer link height 44px |
| AC3 | MET | Column stack below 48em (`layout.css:181-187`). ≥48em: wrapping row, `space-between` (`:218-227`). Three items, so one or two rows. No overflow measured at 500px. QA to confirm at 320px |
| AC4 | MET | Grep of the footer region for `tel:`, `nanchik`, `+374`: 0 hits. No phone number |
| AC5 | MET | `--color-text-muted` on `--color-bg` = 9.02:1 (§4.2), `layout.css:174-179`, link `:211` |

### Verdicts on PM decisions (P4-08)

- **GitHub URL `https://github.com/nvardbaghdasaryan`.** Correct. It is the approved value (brief §8, D2; arch §9.3 row "GitHub links … Footer"). It returns 404 until the account rename (RAID D5 / P4-36). QA should mark it "pending rename" as the spec says. No change needed.
- **Build note traced to the repo process rather than an E-ID.** Accepted. "Built by a 10-agent AI SDLC, directed by Nvard" is a fact about this repository (CLAUDE.md §1-2: 10 agents, Nvard approves every gate), not a career claim. The text is fixed by the arch §3.3 footer row and P4-08 AC1. "Directed" stays within the ownership boundary: she directs the agents, and the note does not say she hand-coded the site. Citing E30 (AI tools including Claude Code) is related but not needed. It is harmless because the comment holds only IDs and references, no private text.
- **Literal 44px.** Minor, non-blocking (m-08.1).

### Findings (P4-08)

- **[minor] m-08.1: literal `44px`.** `layout.css:210-211`. The same diff uses the token form `calc(var(--space-7) - var(--space-1))` for nav links (`components.css:121`), and `.button` does too. Use the token form here, as the planned token cleanup (with `base.css:172-173` skip link) intends.
- **[nit] n-08.2: evidence comment placement.** `index.html:168` puts the source comment before the block. Arch §3.3 says "right after it". It contains only references, no private text, so this is not a problem. Align the placement during content tasks if desired.

---

## Content integrity summary
No career claims appear in the header. Footer facts trace to brief §8 (contacts), ADR 0006 (mailto subject), arch §3.3/§9.3 and CLAUDE.md §1-2 (build process). No phone number, no `tel:`, no old account name, no invented facts. Result: no automatic-FAIL condition.

## Required before re-review
1. P4-07: fix M-07.1 (keep the brand link visible when it has focus below 64em), then re-check AC7.
2. Optional in the same pass: m-07.2 (if QA reproduces it), m-07.3, m-08.1.

---

## Re-check after M-07.1 (2026-12-20)

Scope: only the M-07.1 fix (P4-07) and the m-08.1 and n-08.2 fixes (P4-08). Checked on a frozen copy of `site/` in the scratchpad. File-level diffs were taken against the copy used in the first review.

| Task | Updated verdict |
|------|-----------------|
| P4-07 | **PASS** (minors m-07.2 and m-07.3 and nit n-07.4 carried over, non-blocking) |
| P4-08 | **PASS** (m-08.1 and n-08.2 resolved) |

- **M-07.1 is closed.** `layout.css:161-177`, inside block:header-nav. The scrolled Shift+Tab repro was re-run in headless Chrome at 500px: scrollY 2000, nav link focused, then brand focused. Result: header top 0, brand top 10px, brand visible. Returning focus to a nav link puts the header back at −64 (64px pinned band). At 1280px nothing changes (header at 0 throughout).
- **The narrowing is sound.** `.site-header:has(.site-header__brand:focus)` pins the 128px header only while the brand itself has focus. That is the only element the negative `top` hides. Nav links are in the pinned row and stay visible without it. So after a link is activated, the landed section is covered only by the 64px band, which `scroll-padding-top` clears (keeps working once R24 is fixed). `:focus` rather than `:focus-visible` is right here, because a mouse click on the brand also scrolls to `#top`.
- **The fallback is valid CSS.** `@supports not selector(:has(*))` nested in `@media` is valid. The `:has()` rule is a single-selector rule, so a browser without `:has()` drops only that rule. Such a browser then applies the `:focus-within` fallback, which is broader but safe. A browser too old for `@supports selector()` ignores both rules and keeps the original behaviour, which is acceptable for an edge case this rare.
- **Nothing else in P4-07 changed.** The header region in `index.html` is byte-identical to the first review. `components.css`, `base.css`, `tokens.css`, `motion.css` and `sections.css` are identical. `layout.css` differs only by the new rule and the footer change. `index.html` is unchanged outside the header and footer regions.
- **m-08.1 is resolved.** `layout.css:227-228` now uses `calc(var(--space-7) - var(--space-1))`. Measured footer link: 44px tall, ≥44px wide.
- **n-08.2 is resolved.** `index.html` now has `<!-- evidence: E30 -->` after the footer content, IDs only, per §3.3. The prose source references were removed, which leaves no private text and less public noise. The footer text, the links and the no-phone rule are unchanged.
