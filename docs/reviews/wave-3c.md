# Code Review: wave 3c (P4-31)

| Field | Value |
|---|---|
| Wave | 3c, branch `feature/wave-3c` from `main` `7dc38a9`, working tree (uncommitted) |
| Reviewer | Code Reviewer |
| Date | 2026-12-22 |
| Inputs | `CLAUDE.md`; `docs/architecture.md` (§5.1, §5.2, §7, §8.2 rule 3 as amended 2026-12-22); spec `docs/backlog/P4-31-responsive-pass.md`; agent record `docs/qa/P4-31.md` and `docs/qa/P4-31/` (19 PNGs); `docs/qa/P4-30.md` Safari layout add-on; RAID R33 and I5; PM brief for wave 3c |
| Method | `git diff` of `site/` and docs; byte counts with `wc -c`. Frozen copies of `site/` (`main` and branch) in a scratchpad folder, served on 127.0.0.1:9010 / :9011, headless Chrome on debug port 9020 with reduced motion. Every element box (390 elements) compared `main` vs branch at 320, 375, 768, 1024, 1280, 1440 and 1920, JS off and JS on. Heading-to-content gap measured in all 8 sections. `bash .github/scripts/pr-checks.sh .`: PASS. Servers and browser stopped afterwards. No outside services, no Lighthouse, no axe, no W3C validator, no Safari automation |

## Verdicts

| Task | Verdict |
|---|---|
| P4-31 Responsive and cross-browser pass | **PASS** (minors m1, m2) |

---

## P4-31

Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 widths 320–1920, no sideways scroll, no clipping, §7 layouts | MET (Chrome, Edge) | Re-measured: `scrollWidth` equals the viewport at all 7 widths, `main` and branch, JS on and off. The agent's per-width §7 table (`docs/qa/P4-31.md` §AC1) matches §7 (base / md / lg / xl). The branch changes no layout outside Contact (see "Normal-size check" below), so the §7 layouts accepted in earlier waves still hold |
| AC2 Chrome, Firefox, Safari desktop, iOS, Android | PARTIAL (by agreement) | Met in Chrome and Edge desktop and in Chrome/Edge device emulation (`docs/qa/P4-31.md` §AC2). Desktop Safari is Nvard's manual check (`docs/qa/P4-30.md`, "Safari layout add-on for P4-31", 4 steps). Firefox and real phones untested. This scope is Nvard's decision of 2026-12-22 (task log), so it is not a finding |
| AC3 zero console errors and CSP violations | PARTIAL (by agreement) | Zero errors, warnings, exceptions and `securitypolicyviolation` events reported for Chrome and Edge, all widths, JS on/off, emulated phones. The branch adds no JS and no inline style, and `pr-checks.sh` passes. Same browser scope as AC2 |
| AC4 long words at 320 px | MET | Hero name box is identical to `main` at 320 (one line, inside the container). Email wraps through the existing `overflow-wrap: anywhere` (`sections.css:121`, P4-19) and stays inside. F2 (`sections.css:22`) adds a safety break for text-only zoom only and does not move anything at normal size (box comparison) |
| AC5 landscape 320×568-class, menu open, all links reachable | MET (Chrome, Edge emulation) | `docs/qa/P4-31.md` §AC5: panel capped at the viewport, scrolls inside itself, touch swipe and `Tab` reach all 6 links. No menu code changed in this wave |
| AC6 fixes in owning blocks, screenshots linked | MET | F1: `index.html:533` (`region:contact`, P4-19) and `sections.css:113-115` (`block:contact`, P4-19, lines 112–124). F2: `sections.css:22` (`block:hero`, P4-09, lines 3–70). F3: `components.css:288` (`block:timeline`, P4-12, lines 284–316). No other block, region or token touched. Screenshots linked in the "Screenshots" table of `docs/qa/P4-31.md`; all 19 files exist |

### Normal-size check (PM's request: nothing changes outside Contact)
Independently confirmed. At every width, JS on and off, the only differences between `main` and the branch are:
- inside `#contact`: the section and its `.container.grid` are shorter, with the content moved up;
- outside `#contact`: `main` is shorter and the footer moves up, by exactly the removed gap (16 / 16 / 19.7 / 22.3 / 24 / 24 / 24 px at 320 → 1920). No box outside Contact changes x, width or height.

Hero and timeline boxes are identical to `main`, so F2 and F3 only take effect under text-only zoom, as claimed.

### Contact gap matches other sections
Heading bottom to the next element top: **48 px in all 8 sections** (about, expertise, experience, projects, ai, services, how-built, contact) at 320, 768, 1024 and 1440. Before F1, Contact was 64–72 px. The `calc(var(--space-7) - var(--grid-gap))` value stays positive (48 − 16…24 px) at every width.

### Architecture conformance
- **§5.1 file placement:** the Contact composition rule is in `sections.css` (per-section spacing variation, allowed). F3 is in the component file that owns `.timeline`. Nothing goes into `motion.css`; there is no transition or animation.
- **§5.2 naming:** `.contact` is the block root for the existing `.contact__email` element, so the hook class follows BEM-lite. No ID selector, no `!important`, no inline style (§5.3). Specificity: see m2.
- **§7:** no breakpoint or layout change. F3 uses the same `minmax(0, 1fr)` pattern as `.grid` (`layout.css:49`).
- **Tokens:** F1 uses only `--space-7` and `--grid-gap` (`tokens.css:61`, `:71`). F2 and F3 add keyword values only. No magic numbers.
- **Bytes (§8.2 rule 3, amended):** CSS 29,202 → **29,361 B** (+159: hero +27, contact +91, timeline +41), confirmed with `wc -c`. That is 689 B over the 28,672 B target and 1,359 B under the 30,720 B cap. These are P4-31 fixes, so the overrun is allowed. It is recorded in RAID R33. HTML +8 B. JS unchanged.

### Code quality, progressive enhancement, content integrity
- No dead code and no duplication. The existing hero comment (`sections.css:19`) is still accurate.
- JS off: same results as JS on (box comparison and `scrollWidth`). Pure CSS changes, so nothing depends on JS.
- Content integrity: there are no new or changed career claims on the site. The `P4-30.md` add-on describes UI only (8 relay steps, 6 menu links, "03 Experience"). The screenshots show only published page content: the public name, the approved email and section text. They contain no phone number. No ownership-boundary wording changed.
- Docs: `docs/qa/P4-31.md` refers to "a scratchpad folder" and contains no absolute local path and no local username. The screenshots contain no path or username strings, and the largest is 134 KB (about 1 MB total on disk). That is reasonable for the record.

### Findings
- **[minor] m1, process: ports outside the PM's ranges.** `docs/qa/P4-31.md` (header bullets) records servers on 8800/8801 and Chrome/Edge debug ports 9700–9720. These are outside the ranges the PM brief assigns (code 9000–9049; QA 9100–9199 and debug 9500–9599). They did not use 8640 or 8765, and nothing collided. No code fix is needed. **Fix:** the PM restates the port ranges in the next Coding Agent brief.
- **[minor] m2: two-class selector.** `.contact .section__header` (`sections.css:113`) has specificity 0,2,0, but §5.2 says "single class wherever possible". It is justified here. A single-class option would be a `.section__header--*` modifier in `layout.css`, which this task does not own. The rule needs 0,2,0 to beat `.section__header` (`layout.css:23-25`), and it costs fewer bytes. It has no "why" comment, which §5.1 allows for non-obvious rules (the grid row gap adds to the margin). **Fix:** none required. Optionally, P4-32 can add a short one-line comment if bytes allow.

No blocker or major findings.

### Notes for the PM (not findings)
- N1: Text-only 200% zoom on the header brand and stats labels at 320/375 px is accepted as RAID I5. The agent's reasons are sound: wrapping the brand would overlap the pinned nav row, and the case goes beyond WCAG 1.4.4/1.4.10.
- N2: AC2 and AC3 stay PARTIAL until Nvard runs the Safari layout add-on. If her check finds a Safari-only issue, it comes back as a P4-31 follow-up or a P4-32 item.
