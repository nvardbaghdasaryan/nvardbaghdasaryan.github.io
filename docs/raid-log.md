# RAID Log

Maintained by the Program Manager. Reviewed at every sprint boundary.

## Risks
| ID | Risk | Prob. | Impact | Mitigation | Owner | Status |
|----|------|-------|--------|------------|-------|--------|
| R1 | Agents put invented or inflated claims on the site | M | H | Evidence IDs required on all content; Code Review checks against `private/cv-evidence.md` | code-reviewer | Open |
| R2 | Personal data (phone, private notes) gets published | L | H | `private/` gitignored; Security Review checks every task | security-reviewer | Open |
| R3 | Scope creep from "nice-to-have" effects | M | M | MoSCoW in product brief; PM routes scope changes to Nvard | program-manager | Open |
| R4 | AI positioning outruns evidence (only E5, E29, E30; no public projects) | M | H | Strict claim audit; this site as flagship proof; collect course and project details | program-manager | Open |
| R5 | Target roles (E31) read as past job titles | M | M | Ownership-boundary table in brief; Code Review check | code-reviewer | Open |
| R6 | Email in plain text attracts spam | M | L | Architect weighs light obfuscation vs no-JS readability | solution-architect | Open |
| R7 | Changing the GitHub address after launch breaks shared links | M | M | Decide site address (gate decision D2) before release | Nvard | Open |
| R8 | Projects section stays empty | L | M | Resolved by D4: v1 shows Career Intelligence Platform (E32) + this site | program-manager | Closed |
| R9 | Build stats in HTML drift from task log (manual update) | M | M | Sprint-close checklist; "As of" date; Code Reviewer recomputes (ADR 0005) | program-manager | Open |
| R10 | Repo not renamed to nvardbaghdasaryan.github.io, so site lands at /nvard-portfolio/ | M | M | Phase 1 gate decision G3; relative paths | Nvard / cicd-integration | Open |
| R11 | font-display: optional shows system fonts on slow first visit | M | L | Accepted for zero layout shift (ADR 0004) | solution-architect | Accepted |
| R12 | Meta CSP can't set frame-ancestors/HSTS on GitHub Pages | H | L | Accepted; static site, HTTPS enforced by Pages | security-reviewer | Accepted |
| R13 | Public repo makes docs/ public | H | L | Intended (proof for "How this site was built"); PII rule applies to docs/ | security-reviewer | Accepted |
| R14 | Scroll progress bar missing in browsers without scroll-driven animations | M | L | Accepted; decorative | qa-accessibility | Accepted |
| R15 | Signature effect grows in scope | M | M | Spec fixed in architecture §6.4; changes need ADR + Nvard | program-manager | Open |
| R16 | ~15 tasks edit index.html and shared CSS, so parallel work could conflict | H | M | P4-01 creates a labelled skeleton with owned blocks; PM merges same-file PRs one at a time with rebase | program-manager | Open |
| R17 | Favicon/OG PNG export may need tooling not in the no-npm stack | L | L | Resolved: stdlib-only Python rasterizer kept in tools/raster.py (P4-28) | program-manager | Closed |
| R18 | Review load (105+ runs if per-task) slows delivery and raises cost | L | M | Resolved by S1: per-wave reviews with per-task verdicts | program-manager | Closed |
| R19 | Critical path (8 tasks) slips, delaying release | M | M | Critical-path tasks run first in each wave; P4-12 (only L task) started first in Sprint 2 | program-manager | Open |
| R21 | Guard bypasses found in wave 1b review: G1 &nbsp;/NBSP / _ separators, G2 NUL byte makes grep skip a file (medium); G3 multi-line numbers, G4 entity/handler evasions (low); L1 .txt http exemption too broad | M | M | Follow-up P4-38 (G1, G2, L1: exempt only site/assets/fonts/OFL.txt per Code + Security review; fix "checks 2-8" comment) in wave 1c, before Sprint 2 content; G3/G4 accepted (CSP blocks handlers; regex guard is defence in depth, primary control is never putting the phone in content) | security-reviewer | Closed 2026-12-20: G1, G2, L1 fixed by P4-38 (wave 1c); G3/G4 accepted; new low gaps → R25 |
| R20 | PR guard misses local-format phone numbers (leading 0, 374 without +), loose xmlns exemption, `<style>` blocks and on* handlers | M | M | Follow-up task P4-37 guard hardening (also anchor xmlns and ld+json matching per Code Review), scheduled in wave 1b, before Sprint 2 adds contact details (CSP already blocks F2/F3 in the browser) | security-reviewer | Closed 2026-12-19: fixed by P4-37 (wave 1b) |
| R22 | First load makes 16 requests vs architecture §8 hard cap of 15 (caused by the planned 6 CSS + 6 JS file split) | H | L | Decision for Nvard at Sprint 1 review: raise cap (HTTP/2 makes small files cheap; ADR amendment) or merge CSS files | solution-architect | Closed 2026-12-21: ADR 0008, request target ≤16, cap 18 |
| R23 | Chips invisible as pills inside cards: chip bg vs card bg 1.00:1 (wave 1c QA O2); text still 15.2:1, not a WCAG fail | M | M | Architect to choose 1px border or lighter tint before P4-11 (Expertise) | Architect | Closed 2026-12-21: chip border delivered by P4-39 (1.87:1, decorative) |
| R24 | In-page anchors land ~144px from top instead of ~80px: html scroll-padding-top and [id] scroll-margin-top add up (P4-04 AC5 / §3.4 / §11 spec issue; code-review m-04.1, QA O3) | M | L | Architect to keep one offset; fix with P4-07 header or Sprint 1 review | Architect | Closed 2026-12-21: single scroll-padding offset by P4-39; anchors land at 80px |
| R25 | Guard low follow-ups from wave 1c: L-1 tab/U+202F/en dash separators; L-2 binary-extension text files unscanned (accepted trade-off); L-3 symlinks under site/ unscanned; m-38.2 `scan … || true` can silently pass if a pattern errors on GNU tools (needs self-test); m-38.3 checks 4/6 only scan lowercase *.html (.htm/.xhtml/.svg missed) | L | M | Backlog follow-up after Sprint 1; verify first GitHub CI run blocks a fixture (D7) | PM | Open |
| R26 | Mobile nav (P4-21) will hide the Contact CTA inside the closed panel below 64em, contradicting the P4-07 story "Contact always visible" | M | M | P4-21 to keep Contact outside the collapsible list (AC1 structure update) or Nvard accepts | PM | Specified 2026-12-21 (§6.2.1, approved by Nvard: Contact outside the menu); closes when P4-21 merges |
| R27 | GitHub username squat: someone registers `nvardbaghdasaryan` before Nvard renames (footer/canonical links then point to a stranger), or registers the freed `nanchik` afterwards (old CV/LinkedIn links hijacked) — wave 1d SEC-1d-01 | M | L | Nvard checks the name is free and renames early (D5); optionally holds `nanchik` with a pointer account; update CV/LinkedIn same day; P4-36 release gate confirms ownership | Nvard / PM | Partly closed 2026-12-21: rename done (nvardbaghdasaryan, same account id). Remaining: old name nanchik is now free (404) and could be registered by someone else; Nvard may hold it with a pointer account and should update CV/LinkedIn links (still Open) |
| R28 | CSS is 23,790 B after Sprint 1, over the §8 20 KB target (30 KB cap) with ~10 section tasks still to come | M | H | Architect to revise budget or set per-task CSS allowances; consider trimming comments/duplicates; decide at Sprint 1 review together with R22 | Architect / PM | Closed 2026-12-21: ADR 0008, CSS target 28,672 B with per-task allowances (§8.2), cap 30,720 B |
| R29 | Mobile nav: no visible cue that the no-JS link row scrolls (Contact/Work with me/How it's built off-screen at 320–375, wave 1d QA O3); open P4-21 panel cannot scroll in landscape 568×320 (O6, High for P4-21); focused link partly clipped in row (O4, 2.4.12) | M | M | P4-21 must add max-block-size + overflow on the panel; design a scroll cue (fade edge) for the no-JS row; review with R26 | Architect / P4-21 | Specified 2026-12-21 (§6.2.1 panel max-block-size + scroll, edge-fade cue approved); closes when P4-21 merges |
| R30 | CSS allowances are tight (architecture AR-9): Sprint 2/3 tasks have 100–1,000 B each; overruns could push past the 28 KB target | M | M | QA reports each task's byte delta; 20% per-task tolerance; P4-39 must first win back 1,500 B; P4-32 trims if over | PM / QA | Open — 2026-12-21 after wave 2a: total 25,048 B, +176 B vs plan line; PM reserve 350 → 174 B (hero +1,184 B over its allowance, offset by P4-39 slack) — 2026-12-21 Sprint 2 close: CSS 26,669 B, PM reserve 29 B; Sprint 3 allowances (1,900 B) would reach ~28,569 B, 103 B under target, plus ~70 B P4-30 alignment fix → tight, P4-32 may need to trim |
| R31 | P4-21 must rewrite finished P4-07 header markup/CSS (architecture AR-10); risk of regressing M-07.1 and QA D1 fixes | M | M | P4-21 spec grants write access to P4-07 region/blocks and re-tests P4-07 AC7/AC8 and M-07.1 | BA / PM | Open |
| R32 | When the repo goes public at Release, docs/ (brief, backlog, logs, reviews) become readable. They mention that a course was completed (no name, provider or date is recorded anywhere) and internal content decisions; D5 limits the course mention on the site only | L | H | PM lists what docs/ reveals before P4-36; Nvard decides whether D5 should also cover the public repo (e.g. reword P4-15 and brief D5 entries) | PM / Nvard | Open — 2026-12-22: also, older QA/security reports (waves 1a–3a) name full scratchpad paths (local user id and a session id, no username); P4-36 replaces them with "a scratchpad folder" before the repo goes public (security wave-3b F1) |
| R33 | CSS reserve used up before the accessibility fixes (architecture AR-11): 12 B left after wave 3a; P4-30/P4-31 fixes may exceed the 28,672 B target (Nvard 2026-12-22, ADR 0008 amendment) | M | L | Every fix kept minimal and measured per block; hard cap 30,720 B (2,060 B of room); P4-32 trims toward the target where it can without undoing a fix. Accepted trade-offs AT-5 (relay lit look in motion.css) and AT-6 (old names and borrowed classes kept in v1) are recorded in architecture §12 | PM / QA | Open — 2026-12-22 after wave 3b (P4-30 +542 B): CSS 29,202 B, 530 B over target (allowed by Nvard for P4-30/P4-31 fixes), 1,518 B under cap; P4-31 must stay small (contact gap ~80 B); P4-32 trims where it can (incl. code review 3b m1 service-card wrapper); 2026-12-22 after wave 3c (P4-31 +159 B): 29,361 B, 689 B over target, 1,359 B under cap; 2026-12-22 after wave 3d (P4-32 trims, no visual change): 28,670 B, back 2 B under target — risk can close at Sprint 3 review |

## Assumptions
| ID | Assumption | Validate by |
|----|-----------|-------------|
| A1 | Hosting on GitHub Pages with Nvard's existing GitHub account | Phase 1 |
| A2 | English-only site for v1 | Confirmed in Phase 0 interview |
| A3 | Single page with anchor navigation | Phase 1 ADR |
| A4 | Email via `mailto:` only; no contact form or backend | Phase 1 |
| A5 | Monogram placeholder until a headshot exists | Phase 0 (confirmed: no headshot yet) |
| A7 | Visitors use evergreen browsers; older browsers get full no-JS content | Phase 1 (ADR 0007) |
| A8 | No analytics in v1; success metrics self-reported | Phase 1 gate G5 |
| A6 | "How this site was built" stats generated from `docs/task-log.md`, with a static fallback for no-JS | Phase 1 |
| A9 | At most 4 Coding Agents run in parallel | Sprint 1 |
| A10 | About 1 in 4 tasks needs one rework cycle | Sprint 1 retro |

## Issues
| ID | Issue | Raised | Owner | Status |
|----|-------|--------|-------|--------|
| I1 | Architect reported CLAUDE.md agent table still had old names | 2026-12-19 | program-manager | Closed: PM verified table already updated on 2026-12-19 (agent read a stale copy) |
| I2 | BA found 4 architecture ambiguities (reduced-motion progress bar; Build/Verify relay node; hero evidence IDs; monogram placement) | 2026-12-19 | program-manager | Closed: PM accepted BA defaults (bar hidden under reduced motion; node 4 = 3 parallel reviews; add E6+E32; monogram in Hero) |
| I3 | Nvard declined Lighthouse at the Sprint 2 review (2026-12-21); brief G5 still names Lighthouse targets. BA replaced every Lighthouse AC with manual/DevTools checklists (P4-23 AC7, P4-27 AC6, P4-30 AC1/AC13, P4-32 AC1/3/5, P4-36 AC6). axe extension also not approved — manual a11y checklist stands in | 2026-12-21 | Closed (backlog amended; brief G5 read as "equivalent manual checks") |
| I4 | P4-21 found (already on main, not caused by P4-21): when the page is scrolled and keyboard focus moves to a header link or the menu toggle, Chrome scrolls the page up by about half the viewport (408 px at 800 px tall), likely html scroll-padding-top 80px plus the sticky header. Nothing is hidden, but it disorients keyboard users. Also recorded: with JS off below 64em, Chrome does not scroll a half-visible focused nav link clear of the edge fade (links stay partly visible: 2.4.11 AA met, 2.4.12 AAA not) | 2026-12-22 | program-manager | Closed 2026-12-22: header-focus jump fixed in P4-30 (F1); JS-off fade clearance accepted as a limitation (AA met) |
| I5 | P4-31: at text-only 200% zoom on 320/375 px (beyond WCAG 1.4.4/1.4.10, which test text zoom at desktop width and reflow at normal size), the header brand 'Nvard Baghdasaryan' (nowrap, fixed-height header row) still causes 61 px / 6 px of sideways scroll; build stats labels also tight there. Hero name and timeline fixed in P4-31 | 2026-12-22 | program-manager | Accepted as a limitation (PM): no safe one-line fix — wrapping the brand would overlap the pinned nav row; WCAG AA cases pass |

## Dependencies
| ID | Dependency | Needed for | Status |
|----|-----------|-----------|--------|
| D1 | Professional headshot from Nvard | About section | Open |
| D2 | LinkedIn URL from Nvard | Contact section | Closed (received 2026-12-19) |
| D3 | Course name, provider, date from Nvard | AI & Automation section | Closed: not needed (D5, skills only) |
| D4 | AI project descriptions from Nvard | Projects section | Closed for v1 (E32 received); more later |
| D5 | Nvard renames GitHub account nanchik → nvardbaghdasaryan (D2) and repo → nvardbaghdasaryan.github.io (G3) | Release | Account renamed 2026-12-21 (verified via GitHub API, same account id); repo creation/rename still open with D7 |
| D7 | GitHub remote needed to run PR guard in Actions (P4-34 AC7) and real PRs. Then Nvard sets: Pages source = GitHub Actions; ruleset on main (PR required, required check "Privacy and CSP guard", no force push, no bypass); github-pages environment limited to main (P4-35 AC3) | P4-34 AC7, P4-35, P4-36 | Open |
| D6 | Self-hosted font files from Fontsource (OFL), license committed | Sprint 1 | Closed: downloaded with Nvard's OK 2026-12-19 (70.6 KB woff2) |
