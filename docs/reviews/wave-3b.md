# Code Review: wave 3b (P4-30, P4-33)

| Field | Value |
|---|---|
| Wave | 3b, branch `feature/wave-3b` from `main` `12d0c79`, working tree (uncommitted) |
| Reviewer | Code Reviewer |
| Date | 2026-12-22 |
| Inputs | `CLAUDE.md`; `docs/architecture.md` (incl. amendment 2026-12-22, §3.4, §5.1, §5.2, §8.2); ADR 0008 (incl. amendment 2026-12-22); specs `docs/backlog/P4-30-accessibility-pass.md`, `docs/backlog/P4-33-claim-audit.md`; agent records `docs/qa/P4-30.md`, `docs/reviews/P4-33.md`; PM brief for wave 3b; `private/cv-evidence.md` (read only, cited by ID) |
| Method | `git diff` of `site/` and `design/`; byte counts with `wc -c` against `HEAD`; frozen copies of `site/` (branch and `HEAD`) in the scratchpad, served on 127.0.0.1:9010 / :9012, headless Chrome on debug port 9011 (keyboard `Enter`/`Tab`, mouse click, layout measurements). `outline.c` compiled into the scratchpad only. `bash .github/scripts/pr-checks.sh .`: PASS. Servers and browser stopped afterwards. No outside services, no Lighthouse, no axe, no W3C validator |

## Verdicts

| Task | Verdict |
|---|---|
| P4-30 Accessibility hardening pass | **PASS** (minors m1–m3) |
| P4-33 Content integrity and privacy audit | **PASS** (no findings) |

Docs consistency (other owners, not a task verdict): 2 minor findings (d1, d2) and 2 notes for the PM, below.

---

## P4-30

Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 manual checklist | MET | `docs/qa/P4-30.md` §AC1 records every by-hand item (img/svg, names, duplicate ids, ARIA refs, `lang`, list children, tabindex). axe skipped (not approved), as the amended AC allows. Code side: no new markup, so nothing in the checklist can regress |
| AC2 keyboard, one offset mechanism, 80 px landing | MET (Chrome) | One mechanism confirmed, see "F1 decision" below. `base.css:38` base rule unchanged; `base.css:41-43` conditional value; `grep scroll-margin site/assets/css`: 0. Re-measured: `Enter` on header links from `scrollY` 3000 lands `#experience`/`#ai`/`#contact` at 79.5–80.4 px at 1440/1024/375/320, JS on and off; `activeElement` is `body` after the jump, so the 80 px value applies. Mouse click at 1440: 80.1 px. `#contact` 113.9–119 px when the page is at max scroll (known, wave 2b N4). Other browsers: m3 |
| AC2 / RAID I4 header-focus jump | MET | Re-measured, branch vs `HEAD`, programmatic focus on the brand then `Tab` through the header from `scrollY` 3000: `HEAD` jumps to 2592 (408 px) on every stop at 1440 and 375; branch stays at 3000 on every header stop, JS on and off. Computed `scroll-padding-top` reads 0 px only while focus is in the header, 80 px as soon as focus leaves it |
| AC3 landmarks and headings | MET (Chrome), Safari/VoiceOver pending Nvard | No HTML structure change in this wave (`index.html` diff = 2 comments). Manual VoiceOver checklist in `docs/qa/P4-30.md` steps 1–3; not a FAIL per the PM brief |
| AC4 target size, tokens | MET | `components.css:114` `min-inline-size: var(--target-min)` on `.site-nav__link` (fixes "AI" 38 px wide); `justify-content: center` at :112 keeps the label and the current-section bar centred; `components.css:200-202` restores `justify-content: normal` in the JS menu panel. Code check: 0 raw `44px`, 0 `calc(var(--space-7) - var(--space-1))`, `z-index` only through tokens |
| AC5 contrast | MET | No colour changed in this wave. QA record matches §4.2 |
| AC6 reduced motion | MET | No motion CSS changed (`motion.css` unchanged). New rules are static |
| AC7 JS off | MET | Re-measured JS off: all nav targets land at 80 px, no header jump. No new focusable or hidden control |
| AC8 zoom and reflow | MET | Record in `docs/qa/P4-30.md`; text-only 200% at 320/375 overflow is pre-existing on `main` and routed to P4-31 (PM decision, accepted) |
| AC9 fixes inside owning blocks, listed | MET | F1 `base.css` `block:base` (owns `html` scroll offset, §3.4); F2 `components.css` `block:nav-toggle` (P4-07, owns `.site-nav__link`, :105–225); F3 `block:project-card` :317–340; F4 `block:service-card` :342–356; F5 `block:relay` :358–397, inside the existing `min-width: 64em` group; F6 `design/og/outline.c`. All listed in the fix log |
| AC10 JS-off nav fade | PARTIAL (accepted) | No change; accepted limitation per P4-21 AC14 and RAID I4 (2.4.11 AA met, 2.4.12 AAA not). PM accepted |
| AC11 chips decorative | MET | No chip CSS changed |
| AC12 link/CTA rows aligned | MET | `components.css:323-337` and `:343-355`. Re-measured: cards in each pair are equal height at 768/1024/1440. Service CTA rows: identical top and bottom y (Δ 0 px). Project link rows: identical bottom y (5680/5315/5357), tops differ by one button plus gap because card 2's row holds two stacked buttons. Bottom alignment is the only reading under which both rows can sit at the card foot, so I confirm the PM's reading. `#how-built` reuse of `.project-card__links` is not a flex child, so `margin-block-start: auto` computes to 0 there (unchanged) |
| AC13 SEO checklist | MET | Record (a)–(j) in `docs/qa/P4-30.md`; no head change in this wave |
| AC14 Contact heading gap | MET | Judgement recorded (unwanted), routed to P4-31 as the spec allows. The proposed hook class `.contact` plus a `block:contact` rule avoids an ID selector (§5.2), good |

### F1 decision (PM asked to confirm or challenge)
**Confirmed: F1 is still exactly one offset mechanism.** The mechanism in §3.4/A3 is `html { scroll-padding-top }` on the scroll container, with no `scroll-margin` anywhere. F1 does not add a second mechanism. It sets the same property on the same element to 0 while focus is inside the sticky header, where no offset is needed because the header items are always in view. It never adds to the 80 px (the failure A3 was written to prevent: 64 + 80 = 144 px). Recommended follow-up for the Architect (not blocking): add one line under §3.4 that names the conditional `0` value, so later reviewers do not flag it.

### F6 (`design/og/outline.c`)
`outline.c:19` checks `argc<8` before the first `argv` access (argv[1]..argv[7] are used at :20–35). `outline.c:40` clamps `n` to 512 before `CTRunGetGlyphs`/`CTRunGetPositions` write into the 512-entry arrays. Compiled in the scratchpad: 0 and 2 arguments print the usage line and exit 1. A 700-glyph string runs without a crash. `design/og-image.svg` and `site/assets/img/og-image.png` are unchanged against `HEAD` (`git status`: not modified), so the "byte-identical rebuild" claim holds.

### CSS bytes

| File | HEAD | Branch | Delta |
|---|---|---|---|
| `base.css` | 4,240 | 4,373 | +133 (F1) |
| `components.css` | 10,173 | 10,582 | +409 (F2 +132, F3 +79, F4 +119, F5 +79, per the fix log; sum matches) |
| others | 14,247 | 14,247 | 0 |
| **Total** | 28,660 | **29,202** | **+542** |

530 B over the 28,672 B target and 1,518 B under the 30,720 B cap. Allowed for P4-30 fixes by Nvard's decision (ADR 0008 amendment 2026-12-22, architecture §8.2 rule 3 as amended), so not a finding. JS and HTML bytes are unchanged apart from the two P4-33 comments.

### Architecture conformance
- Tokens only: every new value is a token (`--target-min`, `--space-2`, `--space-4`) or a keyword (`0`, `auto`, `center`, `normal`, `column`). No raw colours, sizes or z-index.
- Comment rule (§5.1): one new comment (`base.css:40`), one line, 68 characters, gives the "why" plus the RAID reference. No multi-line comments added.
- Naming/specificity: single class except `.is-enhanced .site-nav__link` (state prefix, same pattern as the existing panel rules) and `html:has(.site-header :focus)`. No IDs, no `!important`.
- Layering: components and layout untouched outside their blocks; nothing static went into `motion.css`.

### Findings (P4-30)
- [minor] **m1** `components.css:353` `.service-card > :nth-last-child(2) { margin-block-start: auto; }` ties the alignment to DOM order: it works only while each card ends with exactly two CTA paragraphs. A third CTA or a trailing element would silently break AC12. The cost is also higher than the AC's estimate (F3 + F4 = 198 B against "about 70 B"), which the budget decision allows. Required fix: none now. Optional at P4-31 or P4-32: wrap the two CTAs in one element with a block class (for example `.service-card__ctas`) and push that, if it is byte-neutral.
- [minor] **m2** `base.css:41` names the layout class `.site-header` inside `base.css`, whose §5.1 contents are element defaults. This is not a "component class", so the letter of §5.1 holds, and keeping the conditional value next to the base rule keeps the single mechanism in one place. Required fix: none. The Architect can record this alongside the §3.4 line suggested above.
- [minor] **m3** The 80 px landing with F1 depends on the browser clearing focus from the activated header link before the fragment scroll. Chrome does (verified: `activeElement` is `body` after `Enter` and after a click). In a browser that keeps focus on the link, that one jump would land at 0 px. Nothing is hidden (every section has ≥ 64 px top padding, as the agent's simulation shows), but AC2's 80 ±1 px would not hold there. Already documented as residual risk and covered by Nvard's Safari step 5. Required fix: none unless step 5 fails. In that case, route it to P4-31.

---

## P4-33

Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 100% traceability, table | MET | `docs/reviews/P4-33.md` AC1 table (68 rows). Spot-checked against `private/cv-evidence.md`: A2/A3 (`index.html:123`) match E0 and E1. R2–R5 (`:213-220`) match E1, E2 ("coordinated … for consumption by", not "built"), E4 (95% kept to the Microsoft role) and E5 ("Created and used"). I1–I5 (`:359-389`) match E5, E27 (Copilot Studio), E30, E34 (tool names only) and E29 (skills only, no course). A7 cites E0 for "TPM roles" and E31 for the targets, which the evidence supports. The meta description and hero sub-line (`:9`, `:102`) match E0, E1, E6 and E32 (built by Nvard). 45 evidence comments in the page |
| AC2 no "Do not say" item | MET | Spot greps agree with the report: no "built/trained ranking models", no E3 value, no merged 95%, no certificate, no E31 role as a past title, no headcount/P&L/PMP/SAFe. The E32 repo link is allowed by brief D10 (now in the brief), with no metrics and no plugin names |
| AC3 privacy greps, contacts | MET | Re-run on the working tree: `tel:` and the country-code pattern in `site/`: 0. The local username in `site/` and `design/`: 0. Contact values in the report match brief §8 |
| AC4 comments are IDs only | MET | All 45 `<!-- evidence: … -->` comments match `^E\d+(, E\d+)*$` (0 non-conforming), including the two edited lines |
| AC5 failures fixed in owning region | MET | No failure was found. Both comment-only fixes stay in their owning regions: `index.html:126` `region:about` (E0, E31) and `:194` `region:expertise` (spacing, now the §3.3 B7 format). No visible text changed |

Report hygiene: `docs/reviews/P4-33.md` and `docs/qa/P4-30.md` contain neither the private number nor the local username (grep: 0). Evidence is cited by ID only.

Findings (P4-33): none. Note: the report's "Doc drift" paragraph (brief §2/§6 E32 wording) is now resolved by brief D10 and can stay as a historical note.

---

## Docs consistency (architecture amendment, ADR 0008 amendment, brief D10, RAID, task log)

Checked: the B1 tree matches the repo (`design/og/` 5 files, `tools/raster.py`, `.github/scripts/pr-checks.sh`). The B10 exemptions match `pr-checks.sh:34-37, :77-80`. "Skills I've gained" is at `index.html:378` (B7). Hero ratios are 2fr/1fr and 7fr/5fr (`sections.css:53, :65`, B8). §4.8/§4.9 token names match `tokens.css:96-111` (B5, B6). `--i`/`--p`/`--n` and the relay lit look are in `motion.css:47-56` (B2, B3). §8.2 rule 3, ADR 0008 amendment decisions 1–4, AR-11, RAID R33 and the task-log budget decision agree with each other and with Nvard's 2026-12-22 decision. Brief D10 agrees with E32 (repo public, link approved, no metrics), the §6 row, R5, the task log and the live Projects card. RAID I4 "Closed" matches the verified fix.

- [minor] **d1** `docs/architecture.md:201` (§3.3 Projects row) still says card 1 has "a 'Private repository, walkthrough on request' note, no link (brief R5)". That contradicts brief D10, brief §6 and R5 (now MITIGATED) and the live page (`index.html:323-325` links the public repo, P4-40). The 2026-12-22 amendment says it aligns the text with what was built, but it missed this row. Required fix (Solution Architect): amend the row to "links the public repository (brief D10, P4-40); no metrics, no plugin names".
- [minor] **d2** The `.cluster` cleanup (B9) is inconsistent. In the task log, the 2026-12-22 ARCH entry records the PM decision to "drop the .cluster cleanup (visible gap change)". The architecture still schedules it as a P4-32 trim in four places: §5.2 (`architecture.md:495`), the §8.2 note (`:692-693`, "B9 qualifies", second in the trim order), AR-11 (`:838`, "trims … with the byte-negative cleanups B4 and B9") and AT-6 (`:840`). Required fix (Architect, or the PM reverses the decision): mark the B9 "later" step as dropped in those four places, so P4-32 does not pick it up.
- Note for the PM/QA: the CSS total is now 29,202 B, above the 28,672 B target. ADR 0008 amendment decision 3 and §8.2 rule 3 say QA records this as a RAID issue. R33 is a risk entry that still shows the pre-wave figures (12 B Reserve, 2,060 B headroom). Add an Issue, or update R33, with 29,202 B and 1,518 B of cap headroom.
- Note (pre-existing, outside this wave's edits): brief §5 "AI & Automation: Course (E29)" conflicts with D5 (skills only), and the brief §6 "Tools (E30)" row does not mention E34. The site follows D5 and E34 correctly. Worth tidying when the PO next touches the brief (related to RAID R32).

None of the docs findings blocks P4-30 or P4-33.
