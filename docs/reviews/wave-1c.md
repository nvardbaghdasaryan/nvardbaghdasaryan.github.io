# Code Review: wave-1c

Branch: `feature/wave-1c` (uncommitted working tree vs `main` at b739234). Reviewer: Code Reviewer agent, 2026-12-20.
Scope: P4-04 (`base.css` block:base), P4-05 (`layout.css` block:primitives), P4-06 (`components.css` block:button-card-chip + `motion.css` block:hover), P4-38 (`.github/scripts/pr-checks.sh`).

| Task | Verdict |
|------|---------|
| P4-04 | **PASS** (minors/nits only) |
| P4-05 | **PASS** (nits only) |
| P4-06 | **PASS** (minors/nits only) |
| P4-38 | **PASS** (minors only; M-38.1 is a new narrow fail-open, fix recommended before merge) |

Block ownership: every hunk sits between its owner's `== block:… ==` markers (base.css whole file for P4-04; layout.css lines 7–70; components.css 7–112; motion.css 7–25). No edits outside owner blocks. `index.html`, `tokens.css`, `.github/workflows/` unchanged.

Content integrity: no career claims in this wave (CSS and a CI script only). The phone-number rule holds: `grep -nE '[0-9]{7,}' pr-checks.sh` gives 0 hits, and fixtures use only 0/9 digits.

---

## P4-04: Base styles: PASS

| AC | Status | Evidence |
|----|--------|----------|
| AC1 | MET | `base.css:10-26`: two `@font-face` rules, `font-weight: 300 700`, `font-display: optional`, Fontsource Latin `unicode-range`, `src` → `../fonts/space-grotesk-latin-wght-normal.woff2` / `../fonts/inter-latin-wght-normal.woff2` (the P4-03 files) |
| AC2 | MET | body `base.css:51-60` (bg, text, font-body, fs-base, lh-body); h1–h3 `:95-118` (font-display, tracking-tight; h1 3xl/tight, h2 2xl/tight, h3 xl/snug per §4.3); measure `:121-123` |
| AC3 | MET | `:focus-visible` `base.css:153-156` = `var(--focus-ring-width)` (2px) solid signal, offset 3px. No `outline: none` anywhere in the diff |
| AC4 | MET | `base.css:141-146`, `text-underline-offset: var(--link-underline-offset)` (token = 0.2em, tokens.css) |
| AC5 | MET | `html { scroll-padding-top: var(--header-h) }` `:43`; `[id] { scroll-margin-top: calc(var(--header-h) + var(--space-4)) }` `:47-49`; no `scroll-behavior` in base.css. See m-04.1 (spec-level) |
| AC6 | MET | `.skip-link` `:165-180` (fixed, top-left, z-index above header, 44×44 minimum); `.skip-link:not(:focus)` `:182-191` clip-path pattern keeps it in the accessibility tree |
| AC7 | MET | only `.u-visually-hidden` `:194-204` and `.u-nowrap` `:206-208`; all 9 `!important` are inside `.u-visually-hidden` |
| AC8 | MET | `::selection` `:159-162` |
| AC9 | MET | grep: no raw hex, no `transition`/`animation`; the only class selectors are those §5.1 row 2 allows (`.skip-link`, `.u-*`) |
| AC10 | MET (static) / QA to confirm | `overflow-wrap: break-word` on body `:59`, media max-inline-size `:67`. Browser zoom checks belong to QA |

**P4-03 AC4 / P4-20 AC4 preload warnings: resolved.** `../fonts/<file>.woff2` resolved from `/assets/css/` gives the same URL as the preload hrefs `assets/fonts/<file>.woff2` (`index.html:16-17`). Preloads carry `crossorigin` and `type="font/woff2"`, which match the CORS-mode font fetch. h1 (Space Grotesk) and body (Inter) both render Latin text inside the `unicode-range`, so both faces are requested and the preloads are used. The Coding Agent's headless-Chrome run reports the warning gone (task-log, 2026-12-20). PM can close both re-checks.

**No reduced-motion rule in base.css: correct.** AC9 forbids motion in base.css. §4.7 rule 1 and §5.1 row 6 put every transition, animation and `scroll-behavior` in `motion.css` under `no-preference`. base.css has nothing to turn off, so it needs no `reduce` rule.

**Literal `outline-offset: 3px` and `z-index: 1000`: acceptable.** §11 states `outline-offset: 3px` word for word, so the literal is traceable. The z-index is a one-off stacking value with no token category in §4. See n-04.1.

Findings
- [minor] m-04.1 **Spec-level, not a code defect.** `scroll-padding-top` on `html` (`base.css:43`) and `scroll-margin-top` on `[id]` (`:48`) add up. The browser aligns the target's margin box to the padding-deflated scrollport, so anchors land about 9rem (header-h + header-h + space-4) below the viewport top, not 5rem. On a short mobile viewport that wastes about 144 px. The code does what AC5, §3.4 and §11 require. Required fix: none for P4-04. PM to raise with the Solution Architect. Suggestions: keep `scroll-padding-top: var(--header-h)` and set `scroll-margin-top: var(--space-4)`, or drop one of the two. Then amend §3.4/§11 and the AC.
- [minor] m-04.2 The skip-link target size is `44px` literal (`base.css:172-173`), while P4-06 states the same 44 px target as `calc(var(--space-7) - var(--space-1))` (`components.css:21-22`). One value, two notations, neither a token. Required fix: Sprint 1 token cleanup. Add `--target-min: 2.75rem` to tokens.css (P4-02 owner) and use it in both places. This is the PM-noted cleanup, and it is not blocking.
- [nit] n-04.1 `z-index: 1000` (`:169`) and `outline-offset: 3px` (`:155`). Consider `--z-skip` / `--focus-ring-offset` tokens in the same cleanup, next to the existing `--focus-ring-width`.
- [nit] n-04.2 `:where(ul, ol)[class] { list-style: none }` (`:88-91`). Safari/VoiceOver drops list semantics for `list-style: none` lists. The architecture relies on `ul.chip-list`, `ol.timeline` and `ol.relay` being announced as lists. Either add `role="list"` in markup where the count matters (P4-11/P4-12/P4-17), or accept it. QA to note it.
- [nit] n-04.3 `main#main[tabindex="-1"]` matches `:focus-visible` after the skip link is used, and some engines then draw a ring around the whole `main`. The PM kept this on purpose (task-log), so this is recorded only.

---

## P4-05: Layout primitives: PASS

| AC | Status | Evidence |
|----|--------|----------|
| AC1 | MET | `.container` `layout.css:9-15`: `max-width: var(--container-max)`, `margin-inline: auto`, `padding-inline: var(--gutter)` |
| AC2 | MET | `.section` `:18-20` `padding-block: var(--section-pad)`; `.section:nth-of-type(even)` `:23-25` → `--color-surface` |
| AC3 | MET | `.section__label` `:31-38` (mono, fs-xs, uppercase, tracking-label, text-muted); `.section__num` `:40-43` accent |
| AC4 | MET | `.grid` `:51-55` 1-col `minmax(0,1fr)` + `--grid-gap`; `@media (min-width: 48em)` `:57`, `(min-width: 64em)` `:64`, both in em |
| AC5 | MET (agent evidence) / QA to confirm | `minmax(0, 1fr)` prevents grid blow-out; the agent reports no overflow at 320–1920 in headless Chrome |

**`.grid--3` is 2-up at 48em and 3-up at 64em: matches §7.** §7 `md` (48em) lists "Expertise 2-up. Projects 2-up. Services 2-up" and `lg` (64em) lists "Expertise 3-up". Expertise is the only 3-card grid (§3.3), so `.grid--3` = 2→3 and `.grid--2` = 2 at md is the right mapping. Stats (2/3/6-up) is a component layout, not this primitive (P4-18).

**`.section:nth-of-type(even)`: conforms.** AC2 names this selector explicitly. §4.1 only says `--color-surface` is the "alternating section background", with no scheme. Architecture says nothing against it. With the hero as `<section>` #1, About, Experience, AI and How-built get the surface, and Contact sits on bg next to the footer. The comment at `:17-18` records this dependency. The selector is fragile in one way: adding, removing or reordering a `<section>` in `main` shifts the pattern. §3.1 fixes the order, so this is accepted.

Findings
- [nit] n-05.1 Redundant declarations. `box-sizing: border-box` (`:10`) repeats the base reset, and `.section__title { margin: 0 }` (`:45-47`) repeats `* { margin: 0 }`. Harmless, but they can be removed.
- [nit] n-05.2 Physical `width`/`max-width` (`:11-12`), while the rest of the wave uses logical properties (`inline-size`, `margin-inline`). Use `max-inline-size` for consistency.

---

## P4-06: Shared components: PASS

| AC | Status | Evidence |
|----|--------|----------|
| AC1 | MET | `.button--primary` `components.css:36-39` (accent / on-accent), radius-md `:26`, min 44×44 `:21-22`; hover/focus-visible `:44-49` accent-strong + `--shadow-glow` |
| AC2 | MET | `.button--ghost` `:52-56`: transparent, 1px text-muted border (inherits `border: 1px solid` from `:25`), text color |
| AC3 | MET | `.card` `:66-73` (surface-2, border, radius-lg, shadow-1); `.card__title` `:80-87` fs-xl / lh-snug |
| AC4 | MET | `.chip-list` `:90-97` flex-wrap; `.chip` `:99-110` accent-tint, `--color-text`, fs-sm, radius-sm |
| AC5 | MET | `motion.css:8-23`: color/background-color/box-shadow at `--dur-fast`, inside `@media (prefers-reduced-motion: no-preference)`. No transitions in components.css |
| AC6 | MET (static) / QA to confirm in browser | Every pair used is a §4.2 row: on-accent/accent 7.06, on-accent/accent-strong 9.45, text/bg 17.65, muted border/bg 9.02, text/surface-2 15.15, muted/surface-2 7.74, text/tint 15.20. No `--color-text-subtle` on tint |

**Literal `1px` border and `calc(var(--space-7) - var(--space-1))` = 2.75rem = 44 px: acceptable for this wave.** AC2 asks for "a 1px border" word for word, and tokens.css already has precedent (`--focus-ring-width`, `--motif-line-width`). The calc is correct (3rem − 0.25rem = 2.75rem). It scales with user font size, which is better than px for 2.5.8, and the comment at `:12` documents it. Both should become tokens (`--border-width`, `--target-min`) in the P4-02 cleanup the PM logged. See m-04.2.

Findings
- [minor] m-06.1 `.card` transitions `color` and `background-color` (`motion.css:17-21`), but no card state changes either one. Only `box-shadow` changes (`components.css:75-78`). These are dead transition properties. Required fix: reduce the card transition to `box-shadow`. This is cleanup, not blocking.
- [nit] n-06.1 `.chip-list` repeats `margin: 0; padding: 0; list-style: none` (`:94-96`), which base.css already applies through `* { margin: 0 }` and `:where(ul, ol)[class]`. This is defensive and harmless.
- [nit] n-06.2 `.card:hover` raises the shadow on non-interactive cards (`:75-78`). §4.6 specifies it ("Card hover"), so it conforms. Keep it subtle so static cards do not look clickable.

---

## P4-38: PR guard follow-ups: PASS

| AC | Status | Evidence |
|----|--------|----------|
| AC1 | MET | `NORMALISE` `pr-checks.sh:61-62` turns raw `\xc2\xa0`, `&nbsp;`, `&NonBreakingSpace;`, `&#0*160;`, `&#[xX]0*[aA]0;` into a space. Fixtures B1a–e blocked, A1a–d allowed (re-run) |
| AC2 | MET | separator class `[ ./_()-]` in all four patterns `:47-50`. B2a–d blocked; A2a–d (asset paths, `2016/2024`, `0.9rem / 1.5`, `section_09`) allowed |
| AC3 | MET | B3a–c blocked; A3a (`calc(100% + 2rem)`, `nth-child(2n+1)`) allowed |
| AC4 | MET | option A. `read_text` `:83-85` (`tr -d '\000'`) feeds every content read (`scan` `:107`, `tags_of` `:113`, style `:170`, script `:185`), with `grep -a`. B4a–h blocked by every check; A4a real fonts/images excluded |
| AC5 | MET (see M-38.1) | `BINARY_EXT` `:75` matched on the path in `text_files` `:92`. `grep -I` removed. B5a (`a.jsonld`), B5b (`CNAME`) blocked; A5a allowed |
| AC6 | MET | `WEB_FILES` removed. Check 5 `:207` scans all text files and skips exactly `HTTP_EXEMPT_PATH="site/assets/fonts/OFL.txt"` (`:80`, compared with `[ "$f" = "$5" ]` `:106`). `find site` emits exactly `site/assets/fonts/OFL.txt`, so the string compare matches the real file and nothing else. B6a–f (incl. `site/other/OFL.txt`, `fonts/README.txt`) blocked; A6a + xmlns allowed |
| AC7 | MET | the exemption is only passed to check 5. Phone scans `:137-157` include OFL.txt. B7a blocked |
| AC8 | MET | `:133` "checks 2-6", matching sections 2–6 |
| AC9 | MET | I re-ran it myself: the P4-37/P4-34 regression set (66 cases) gave identical exit codes and check names on `main`'s script and the new script (66/66 both, empty diff) |
| AC10 | MET | `bash .github/scripts/pr-checks.sh .` → `RESULT: PASS`, rc 0 |
| AC11 | MET (script) / PR description pending | no 7+ digit runs. The PR-description fixture list is the CI/CD agent's job at merge time |
| AC12 | MET | only bash/git/grep/sed/tr/find. `.github/workflows/` has no diff |

I re-ran the agent's harness (`p438-harness.sh` + `p438-cases.txt`): 44/44 OK.

**Logic review**
- `NORMALISE`: NBSP substitutions run after the zero-width deletions and before pattern matching. Line numbers are preserved (one-to-one substitutions, no newline changes). `LC_ALL=C` byte matching of `\xc2\xa0` is portable (built with `$'..'`, same as `ZW_CHARS`).
- `read_text`: deleting NULs also flattens UTF-16-encoded ASCII. I checked a UTF-16 national-format fixture, and it is caught. This is an improvement.
- `text_files` exclusion list: case-insensitive and anchored with `$`, so `x.png.html` and directories named `*.png/` are still scanned. See M-38.1 for the one gap.
- `HTTP_EXEMPT_PATH`: an exact string compare. A wrong or relocated path fails closed (the file gets scanned and fails). It cannot widen to a basename or glob.
- Check 3 (inline `style=`) moved from `grep -r --include='*.html'` to `scan … '\.html$'` with `-i`. It now also covers `.HTML` and NUL-containing HTML. This is stricter.

Findings
- [minor] **M-38.1 New narrow fail-open: newline in a file name.** `text_files` tests the path with `printf '%s' "$f" | grep -qiE "$BINARY_EXT"` (`pr-checks.sh:92`). grep matches per line, so a file named `x.png<LF>b.txt` matches `\.png$` on its first line and is skipped, even though its real extension is `.txt`. I reproduced it in a throwaway repo: `site/$'x.png\nb.txt'` containing a fake national-format number → `RESULT: PASS`. Under `main`'s content-based `grep -I` that file was scanned. This contradicts AC5 ("excluded by extension only"). Practical likelihood is very low (it needs a deliberate newline in a filename), so it is not a blocker. Required fix (one line, recommended before merge): match on the whole string in bash, not with grep. For example `shopt -s nocasematch; [[ $f =~ $BINARY_EXT ]] && continue`, or test `${f,,}` with `case`. Apply the same to the `$2` path filter at `:94` for consistency.
- [minor] m-38.2 **Error masking, not new.** `scan` ends in `|| true` (`:107`) and `$(…)` results are not status-checked. If `sed` or `grep` rejects an expression on the CI runner (GNU tools; the harness runs on macOS BSD sed/grep), every phone check reports OK silently. NORMALISE grew in this change, which adds parse surface. Required fix (follow-up, RAID R21): add a self-test canary at script start that pipes a built-in fake 0/9 fixture through each `NORMALISE`+pattern pipeline and exits 2 if any expected match is missing. Until then, the CI/CD agent should confirm the first GitHub-hosted run shows a B-fixture failing as expected.
- [minor] m-38.3 **Out of P4-38 scope, not new.** Checks 3b, 4 and 6 still select files with case-sensitive `find -name '*.html'` (`:174`, `:198`, `:234`). `.htm`, `.xhtml` and `.HTML` files skip the `<style>`, inline-script and handler checks. Verified: `site/a.htm` with an inline `<script>` → PASS. GitHub Pages serves `.htm` as HTML, and that file would not carry index.html's CSP meta. Required fix: follow-up task. Drive these three loops from `text_files "$SITE" '\.(html?|xhtml|svg)$'`, since SVG can also carry `<script>`/`on*`. Overlaps with Security's L-3 (symlinks: `find -type f` skips them, but the Pages artifact dereferences them).
- [nit] n-38.1 Other Unicode spaces (U+202F narrow NBSP, U+2007, U+2009, `&thinsp;`) still pass. A fake fixture with U+202F gave PASS. G1 named only NBSP and RAID R21 accepts the residual. Security's L-1 already tracks it.
- [nit] n-38.2 The OFL exemption is path-only, so any `http://` placed in `site/assets/fonts/OFL.txt` passes. You could pin it further, for example by allowing only `http://scripts.sil.org/OFL` in that file or by checking its hash. Low value. Optional.

---

## Summary for PM
- All four tasks PASS. There are no blocker or major findings.
- Recommended before merge (cheap): M-38.1 (one-line bash `[[ =~ ]]` fix).
- To the Sprint 1 token cleanup (P4-02 owner): `--target-min` (m-04.2), `--border-width`, optional `--focus-ring-offset`/`--z-skip` (n-04.1).
- To the Architect: m-04.1, double scroll offset from scroll-padding + scroll-margin (§3.4/§11/AC5).
- To RAID R21 / guard follow-up task: m-38.2 (self-test canary), m-38.3 (`.htm`/`.xhtml`/`.svg`/case for checks 3b/4/6), n-38.1.
- Close the P4-03 AC4 and P4-20 AC4 re-checks: the preload URLs now match the `@font-face` sources.

---

## Re-check after M-38.1 (2026-12-20)

Scope: only the M-38.1 fix in `.github/scripts/pr-checks.sh`. I ran everything on a frozen copy of the script (and of `site/`) in the scratchpad. The live script was byte-identical to the frozen copy at the end of the re-check.

**Change:** `text_files()` (`pr-checks.sh:87-102`) is now a subshell function `( … )` with `shopt -s nocasematch`. It tests `[[ $f =~ $BINARY_EXT ]]` and `[[ $f =~ $2 ]]` on the whole path string, so the grep-per-line match is gone. Bash `=~` treats the path as one string and `$` anchors only at its end. The subshell keeps `nocasematch` from leaking into the rest of the script. `local` is valid in a subshell-bodied function, and `bash -n` passes.

**Nothing else changed unexpectedly.** Every other hunk in `diff main` matches the version reviewed above: patterns `:47-50`, NORMALISE, `BINARY_EXT`, `HTTP_EXEMPT_PATH`, `read_text`, `scan`, `tags_of`, the checks 3/3b/4 reads, check 5 and the "checks 2-6" message.

| Check | Result |
|-------|--------|
| rv1c newline repro (`site/x.png<LF>b.txt` with a fake national number) | now **FAIL `phone-am-national`** (it was PASS before the fix): M-38.1 closed |
| Case-insensitive extension exclusion still works (`c.PNG`, `fake.PNG`) | excluded, PASS (as intended) |
| Agent's P4-38 cases (now 49, including new M1a–M1d, M1A) | 49/49 OK |
| P4-37/P4-34 regression set, `main` script vs fixed script | 66/66 on both, exit codes and check names identical |
| AC10 real tree (frozen `site/`) | `RESULT: PASS`, rc 0 |
| AC11 digit runs ≥ 7 | 0 |
| Other rv1c probes (`.HTML` style block, `.htm` inline script, U+202F, OFL path) | unchanged from the first review (m-38.3, n-38.1, n-38.2 still stand as follow-ups, no regression) |

**Updated P4-38 verdict: PASS.** M-38.1 is closed. The remaining P4-38 findings are m-38.2 and m-38.3 (minor, earlier behaviour, follow-ups) and n-38.1 and n-38.2 (nits).
