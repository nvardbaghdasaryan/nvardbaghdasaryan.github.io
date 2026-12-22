# Task Log

Maintained by the Program Manager. One line per state change or gate decision.

Format: `<date> | <TASK-ID> | <FROM> → <TO> | <agent> | <note>`
Gates: `GATE | <phase> | APPROVED | <date> | Nvard | <notes>`

---

2026-12-19 | P0-00 | — → DONE | program-manager | Sprint 0: repo, CLAUDE.md, 10 agent definitions, log scaffolding
2026-12-19 | P0-00 | DONE → DONE | program-manager | Agents renamed per Nvard: Developer → Coding Agent, DevOps → CI/CD Integration Agent, Tech Writer → Project Summary Agent
2026-12-19 | P0-01 | TODO → IN REVIEW | product-owner | Product brief drafted from Discovery interview; awaiting Nvard's gate decisions D1–D9
2026-12-19 | P0-01 | IN REVIEW → IN REVIEW | product-owner | Gate decisions D1–D4, D6–D9 applied to brief; D5 (course details) open, due before Sprint 1
2026-12-19 | P0-01 | IN REVIEW → DONE | program-manager | Product brief approved by Nvard
GATE | 0 Discovery | APPROVED | 2026-12-19 | Nvard | Brief approved with decisions D1–D4, D6–D9; D5 (course details) open, due before Sprint 1
2026-12-19 | P1-01 | TODO → IN PROGRESS | solution-architect | Architecture blueprint and ADRs started
2026-12-19 | P1-01 | IN PROGRESS → IN REVIEW | solution-architect | architecture.md + ADRs 0001–0007 drafted
2026-12-19 | P1-01 | IN REVIEW → IN REVIEW | program-manager | PM check: contrast ratios independently recomputed (all match); no phone in docs; architecture risks logged R9–R15, A7–A8, I1, D6
2026-12-19 | P1-01 | IN REVIEW → DONE | program-manager | Architecture approved by Nvard: palette A, Agent Relay, repo rename, G4–G7 as recommended
GATE | 1 Architecture | APPROVED | 2026-12-19 | Nvard | G1 palette A Ultraviolet Signal; G2 Agent Relay; G3 rename repo to nvardbaghdasaryan.github.io; G4–G7 approved
2026-12-19 | P2-01 | TODO → IN PROGRESS | business-analyst | Backlog decomposition started
2026-12-19 | P2-01 | IN PROGRESS → IN REVIEW | business-analyst | 36 build tasks (P4-01..P4-36) in 5 epics; README index
2026-12-19 | P2-01 | IN REVIEW → IN REVIEW | program-manager | PM check: 36 files, all with Given/When/Then; dependency graph valid (no missing refs, no cycles, depth 8); no PII; RAID R16–R17, I2 logged
2026-12-19 | P2-01 | IN REVIEW → DONE | program-manager | Backlog approved by Nvard (B1 a, B2 no names, B3 defer)
GATE | 2 Requirements | APPROVED | 2026-12-19 | Nvard | 36 tasks; B1 drop E3 score; B2 no plugin names; B3 CV PDF + light theme deferred to v1.1
2026-12-19 | P4-15 | TODO (BLOCKED) → CANCELLED | program-manager | Nvard: no course details on the site, show the skills gained only (brief D5 resolved; DEP-1/RAID D3 closed)
2026-12-19 | P4-14 | TODO → TODO | business-analyst | ACs updated: "Skills I've gained" replaces "What I studied"; no course reference
2026-12-19 | P3-01 | TODO → IN REVIEW | program-manager | Sprint plan: 3 build sprints (12/11/11 tasks) + Release; dependency graph validated; critical path 8 tasks; RAID R18–R19, A9–A10
2026-12-19 | P3-01 | IN REVIEW → DONE | program-manager | Sprint plan approved by Nvard
GATE | 3 Planning | APPROVED | 2026-12-19 | Nvard | S1 per-wave reviews (per-task verdicts kept); S2 live sprint reviews; S3 plan approved, start Sprint 1
2026-12-19 | — | — | program-manager | main created from approved Phase 0–3 work (planning branches were stacked; no remote yet)
2026-12-19 | SPRINT 1 | STARTED | program-manager | Goal: styled accessible shell + nav + footer + PR guard
2026-12-19 | P4-01 | TODO → IN PROGRESS | coding-agent | wave 1a
2026-12-19 | P4-28 | TODO → IN PROGRESS | coding-agent | wave 1a
2026-12-19 | P4-34 | TODO → IN PROGRESS | coding-agent | wave 1a
2026-12-19 | P4-28 | IN PROGRESS → IN REVIEW | coding-agent | favicon.svg, favicon.ico, apple-touch-icon.png (3.5 KB); rasterizer saved to tools/raster.py
2026-12-19 | P4-01 | IN PROGRESS → IN REVIEW | coding-agent | 9/10 ACs verified; AC9 W3C validator not run (no local validator; online upload needs Nvard's OK); description 151 chars (spec says 150, limit 155)
2026-12-19 | P4-34 | IN PROGRESS → IN REVIEW | coding-agent | 5 checks pass on clean tree, 17 bad cases fail as expected; AC7 (GitHub run) deferred to CI/CD; xmlns http:// exemption needs review
2026-12-19 | WAVE 1a | SECURITY REVIEW | security-reviewer | PASS (P4-01, P4-28, P4-34); F1 medium, F2/F3 low → RAID R20, follow-up P4-37
2026-12-19 | WAVE 1a | CODE REVIEW | code-reviewer | PASS (P4-01 AC9 partial: validator → QA; P4-34 AC7 partial: needs remote → RAID D7); minors: architecture §2/§9.1 to list tools/raster.py, pr-checks.sh and the xmlns exemption
2026-12-19 | WAVE 1a | QA REVIEW | qa-accessibility | PASS (P4-01 W3C check deferred to P4-30; P4-28 16px blur on 1x screens → check at sprint review; P4-34 tel: false positive on words like "Intel:" → P4-37)
2026-12-19 | P4-01 | IN REVIEW → DONE | program-manager | 3/3 gates PASS
2026-12-19 | P4-28 | IN REVIEW → DONE | program-manager | 3/3 gates PASS
2026-12-19 | P4-34 | IN REVIEW → DONE | program-manager | 3/3 gates PASS (AC7 GitHub run pending remote, RAID D7)
2026-12-19 | WAVE 1a | MERGED | cicd-integration | d28a522 into main (--no-ff, no remote yet)
2026-12-19 | P4-02 | TODO → IN PROGRESS | coding-agent | wave 1b
2026-12-19 | P4-20 | TODO → IN PROGRESS | coding-agent | wave 1b
2026-12-19 | P4-35 | TODO → IN PROGRESS | coding-agent | wave 1b
2026-12-19 | P4-03 | TODO → ON HOLD | program-manager | font download needs Nvard's explicit OK
2026-12-19 | P4-02 | IN PROGRESS → IN REVIEW | coding-agent | tokens.css: palette A only; ratios match §4.2; added --focus-ring-width, --link-underline-offset
2026-12-19 | P4-35 | IN PROGRESS → IN REVIEW | coding-agent | pages.yml, SHA-pinned; AC3–AC5 partial until remote exists (RAID D7)
2026-12-19 | P4-37 | — → TODO | business-analyst | guard hardening spec, 14 ACs (from wave 1a review findings)
2026-12-19 | P4-03 | ON HOLD → IN PROGRESS | coding-agent | Nvard approved download of 4 font/license files (~79 KB) from Fontsource/jsDelivr and the font authors' GitHub repos
2026-12-19 | P4-37 | TODO → IN PROGRESS | coding-agent | wave 1b
2026-12-19 | P4-20 | IN PROGRESS → IN REVIEW | coding-agent | main.js + 5 no-op module stubs (1.7 KB); Chrome: 0 console/CSP errors; Firefox/Safari → QA
2026-12-19 | P4-03 | IN PROGRESS → IN REVIEW | coding-agent | 2 woff2 (70,656 B) + combined OFL.txt; preloads in slot; AC4 network check after P4-04. sha256 space-grotesk 06408904…ce9d, inter 76073543…aa90
2026-12-19 | P4-37 | IN PROGRESS → IN PROGRESS | program-manager | Guard flagged http:// in OFL.txt (license). PM decision: keep license verbatim; scope http check to browser-loaded file types (.txt excluded from that check only; phone checks still scan .txt)
2026-12-19 | P4-37 | IN PROGRESS → IN REVIEW | coding-agent | 68/68 fixtures as expected; real tree PASS; agent corrected its own earlier count (66, not 69)
2026-12-19 | WAVE 1b | SECURITY REVIEW | security-reviewer | PASS all 5; new gaps G1–G4, L1 → RAID R21, follow-up P4-38
2026-12-19 | WAVE 1b | CODE REVIEW | code-reviewer | PASS all 5; P4-20 AC4 partial until P4-04 (preload warnings); OFL exemption to be narrowed in P4-38; font provenance added to ADR 0004; repo-settings steps added to RAID D7
2026-12-19 | WAVE 1b | QA REVIEW | qa-accessibility | PASS all 5 (24 contrast pairs within 0.005; 64 guard cases as expected); O1 16 requests > cap 15 → RAID R22; re-test P4-03/P4-20 AC4 after P4-04
2026-12-19 | P4-02 | IN REVIEW → DONE | program-manager | 3/3 PASS
2026-12-19 | P4-03 | IN REVIEW → DONE | program-manager | 3/3 PASS (AC4 network check carried to wave 1c QA)
2026-12-19 | P4-20 | IN REVIEW → DONE | program-manager | 3/3 PASS (AC4 re-check after P4-04)
2026-12-19 | P4-35 | IN REVIEW → DONE | program-manager | 3/3 PASS (AC3–AC5 pending remote, RAID D7)
2026-12-19 | P4-37 | IN REVIEW → DONE | program-manager | 3/3 PASS (follow-ups → P4-38)
2026-12-19 | WAVE 1b | MERGED | cicd-integration | b739234 into main (--no-ff, no remote yet); feature/wave-1c created
2026-12-19 | P4-38 | — → TODO | business-analyst | guard follow-ups spec, 12 ACs (G1, G2, L1 + comment fix; G3/G4 out of scope per R21)
2026-12-20 | P4-04 | TODO → IN PROGRESS | coding-agent | wave 1c
2026-12-20 | P4-05 | TODO → IN PROGRESS | coding-agent | wave 1c
2026-12-20 | P4-06 | TODO → IN PROGRESS | coding-agent | wave 1c
2026-12-20 | P4-38 | TODO → IN PROGRESS | coding-agent | wave 1c
2026-12-20 | P4-06 | IN PROGRESS → IN REVIEW | coding-agent | .button/.card/.chip + hover motion (reduced-motion safe); 10 new pairs match §4.2; AC6 browser check deferred to first section using these classes. PM decision: accept literal 1px border and calc(--space-7 - --space-1) for 44px target for now; token cleanup (--target-min, --border-width) considered at Sprint 1 review
2026-12-20 | P4-05 | IN PROGRESS → IN REVIEW | coding-agent | container/section/label/grid primitives; no overflow at 320–1920 (headless Chrome, iframes for <500px); no index.html changes. PM decision: keep .section:nth-of-type(even) (spec allows; section order fixed by architecture §); .grid--3 2-up at 48em → reviewers confirm vs §7
2026-12-20 | P4-04 | IN PROGRESS → IN REVIEW | coding-agent | base.css 4,607 B: @font-face (optional), reset, type scale, focus ring, links, skip link, utilities; preload warnings gone (closes P4-03 AC4, P4-20 AC4); AC10 text-only 200% zoom → QA manual. PM decisions: no reduced-motion rule in base (AC9 forbids; motion.css is no-preference-gated by §5.1 — PM brief was wrong here); main#main focus ring kept
2026-12-20 | P4-38 | IN PROGRESS → IN REVIEW | coding-agent | 12/12 ACs; 44/44 new fixtures + 66/66 regression identical old vs new; G2 = option A (scan with NULs stripped); binary-extension text files no longer scanned (A4a) → Security to accept knowingly; worked on feature/wave-1c per wave rule (spec said fix/ branch)
2026-12-20 | WAVE 1c | SECURITY REVIEW | security-reviewer | PASS all 4; 44/44 + 66/66 re-run; private number 0 hits (tree, history, scratchpad); A4a trade-off accepted; low follow-ups L-1 (more separators), L-2 (magic-byte check), L-3 (symlinks under site/) → RAID R21
2026-12-20 | WAVE 1c | CODE REVIEW | code-reviewer | PASS all 4; 44/44 + 66/66 identical; preload re-checks closed; M-38.1 (filename with newline skips scan) fix before merge; m-04.1 scroll offset double-counted (spec issue → Architect); m-38.2 `|| true` self-test, m-38.3 *.htm/.xhtml/.svg not covered by checks 4/6 → RAID R21
2026-12-20 | P4-38 | IN REVIEW → CHANGES REQUESTED | program-manager | fix M-38.1 before merge (PM decision; reviewer verdict PASS)
2026-12-20 | P4-38 | CHANGES REQUESTED → IN REVIEW | coding-agent | M-38.1 fixed (whole-string bash match, nocasematch in subshell); 49/49 + 66/66; PM spot-check in throwaway repo: newline-name file and &#43; form both blocked, real tree PASS
2026-12-20 | WAVE 1c | QA REVIEW | qa-accessibility | PASS all 4; preload re-checks closed (Chrome, 3 cold loads); text-only 200% tested via font-size pref and root 200%; P4-06 demo page: contrast, 44px targets, ring outside button, reduced motion OK; requests still 16 (R22); O2 chips invisible inside cards (1.00:1 bg) → Architect before P4-11; O3 = code-review m-04.1 scroll offset
2026-12-20 | WAVE 1c | CODE RE-CHECK | code-reviewer | P4-38 PASS after M-38.1 fix (49/49, 66/66, frozen copies). Security review predates the fix; QA ran on final script sha256 e71cb57c…810d; PM accepts (narrow change, closes a gap)
2026-12-20 | P4-04 | IN REVIEW → DONE | program-manager | 3/3 PASS
2026-12-20 | P4-05 | IN REVIEW → DONE | program-manager | 3/3 PASS
2026-12-20 | P4-06 | IN REVIEW → DONE | program-manager | 3/3 PASS (AC6 rendered on QA demo page)
2026-12-20 | P4-38 | IN REVIEW → DONE | program-manager | 3/3 PASS (+ code re-check after M-38.1)
2026-12-20 | P4-03 | AC4 re-check | program-manager | closed in wave 1c QA
2026-12-20 | P4-20 | AC4 re-check | program-manager | closed in wave 1c QA
2026-12-20 | WAVE 1c | MERGED | cicd-integration | 4ffedb5 into main (--no-ff, no remote yet); feature/wave-1d created
2026-12-20 | P4-07 | TODO → IN PROGRESS | coding-agent | wave 1d
2026-12-20 | P4-08 | TODO → IN PROGRESS | coding-agent | wave 1d
2026-12-20 | P4-08 | IN PROGRESS → IN REVIEW | coding-agent | footer: ©, LinkedIn, GitHub (post-rename URL per spec/§9.3, works after D5 rename), mailto with subject, build note → #how-built; 44px targets; no new colour pairs. PM decisions: GitHub link "pending rename" not broken (RAID D5); build-note claim traces to the repo process itself (CLAUDE.md/task-log), accepted for P4-33 audit; 44px literal joins token cleanup
2026-12-20 | P4-07 | IN PROGRESS → IN REVIEW | coding-agent | sticky header + 7-link nav, JS-off sideways row at <64em, toggle hidden until P4-21, aria-current bar, enhanced panel styles ready. PM decisions: D1 accept negative sticky offset (pinned bar = --header-h; AC3 met in intent, reviewers to confirm); D2 Contact visibility inside mobile panel → P4-21 to resolve; D3 partly-visible focused link at 320px accepted, P4-21 may improve
2026-12-20 | WAVE 1d | SECURITY REVIEW | security-reviewer | PASS both; private number 0 hits (tree + full history); SEC-1d-01 low: username squat risk on nvardbaghdasaryan before rename / nanchik after → RAID R27; O2 P4-21 must avoid innerHTML
2026-12-20 | WAVE 1d | CODE REVIEW | code-reviewer | P4-07 FAIL (M-07.1 brand link focus hidden above viewport below 64em when scrolled); P4-08 PASS (m-08.1 literal 44px, n-08.2 evidence comment placement); D1, toggle, GitHub URL, build note accepted
2026-12-20 | P4-07 | IN REVIEW → CHANGES REQUESTED | program-manager | fix M-07.1
2026-12-20 | P4-08 | IN REVIEW → IN REVIEW | program-manager | PM asks coding agent to fix m-08.1 and n-08.2 while P4-07 is reworked (minor, cheap)
2026-12-20 | P4-08 | IN REVIEW | coding-agent | m-08.1 (token calc for 44px) and n-08.2 (evidence comment after claim) fixed; links still 44px; guard PASS
2026-12-20 | P4-07 | CHANGES REQUESTED → IN REVIEW | coding-agent | M-07.1 fixed: header pins (top 0) below 64em only while brand has focus (:has, :focus-within fallback); brand top 10 after scrolled Shift+Tab at 320/500/1024 JS on/off; no focus obscured in full Tab/Shift+Tab pass
2026-12-20 | WAVE 1d | CODE RE-CHECK | code-reviewer | P4-07 PASS (M-07.1 closed, narrowing sound), P4-08 PASS (m-08.1, n-08.2 fixed)
2026-12-20 | WAVE 1d | QA REVIEW | qa-accessibility | P4-07 FAIL (D1 aria-current bar invisible on Contact pill, specificity); D2 (=M-07.1) verified fixed in v2; P4-08 PASS; CSS 23,790 B > 20 KB target (cap 30 KB) → R28; O3 no scroll cue on no-JS nav row; O6 open mobile panel can't scroll in landscape → P4-21
2026-12-20 | P4-07 | IN REVIEW → CHANGES REQUESTED | program-manager | fix QA D1
2026-12-20 | P4-07 | CHANGES REQUESTED → IN REVIEW | coding-agent | QA D1 fixed: Contact aria-current bar below pill (specificity 0,3,2), text colour kept on-accent (7.06:1); M-07.1 rechecked
2026-12-20 | WAVE 1d | QA RE-CHECK | qa-accessibility | P4-07 PASS on v3 (D1 closed, M-07.1 still fixed, AC5/AC6 no regression, 0 errors); CSS 24,022 B (R28)
2026-12-20 | WAVE 1d | NOTE | program-manager | Security review predates M-07.1/D1/m-08.1/n-08.2 fixes; all were CSS selector/value changes and a comment move with no new URLs, data or markup; PM accepts without security re-run
2026-12-20 | P4-07 | IN REVIEW → DONE | program-manager | 3/3 PASS (after 2 fix rounds)
2026-12-20 | P4-08 | IN REVIEW → DONE | program-manager | 3/3 PASS
2026-12-20 | WAVE 1d | MERGED | cicd-integration | b0ef909 into main (--no-ff, no remote yet); Sprint 1 build complete
2026-12-21 | SPRINT 1 | STATUS REPORT | project-summary | docs/status/sprint-1.md (14/14 DONE, 42/42 verdicts PASS after 3 fix rounds)
2026-12-21 | SPRINT 1 | REVIEW | program-manager | live review in built-in browser (127.0.0.1:8640), 0 console errors. Nvard decisions: favicon OK at tab size; R22 raise request cap (Architect revises §8); R28 raise CSS target to 28 KB with per-section allowance, 30 KB cap kept; W3C online validator approved; R24 fix in Sprint 2 (Architect amends spec, one-offset change); token cleanup (--target-min, --border-width, z-index) in Sprint 2; GitHub account already renamed
2026-12-21 | P4-01 | AC9 | program-manager | W3C Nu validator approved by Nvard; validator.w3.org returned HTTP 503 twice → retry at start of Sprint 2 / P4-30
2026-12-21 | RAID D5 | CLOSED | program-manager | GitHub API: login nvardbaghdasaryan, account id 54790228 created 2019-09-02 (same account, renamed from nanchik); old name nanchik now unclaimed (404)
GATE | Sprint 1 review | APPROVED | 2026-12-21 | Nvard | Foundation accepted; decisions above; carry-overs: W3C AC9 (validator outage), P4-34 AC7 + P4-35 AC3–5 (need remote, D7)
2026-12-21 | ARCH AMEND | solution-architect | architecture.md amendments A1–A7 + ADR 0008 (budgets: requests ≤16/cap 18, CSS 28,672/cap 30,720 with per-task allowances; single scroll-padding offset 80px; tokens --target-min, --border-width, --focus-ring-offset, --z-header, --z-skip-link, --color-border-accent; chip border; mobile nav §6.2.1). Design changes pending Nvard's OK
GATE | Architecture amendments A1–A7 (post Sprint 1) | APPROVED | 2026-12-21 | Nvard | ADR 0008 budgets; phone nav: Contact always visible outside the menu, two-row phone header (P4-21 updates P4-07 code, AR-10); right-edge fade scroll cue; decorative 1px --color-border-accent on chips
2026-12-21 | P4-39 | — → TODO | business-analyst | Sprint 1 cleanup spec, 12 ACs (CSS ≤ 22,522 B); 15 specs amended per architecture A1–A7; README index updated
2026-12-21 | P4-39 | PM decisions | program-manager | own sub-wave 2a0 (branch feature/wave-2a0) before 2a; may also trim comments in layout.css block primitives if needed to reach 22,522 B (comments only); merging identical .button/.card transitions allowed; :has() fallback partly covering 48px of section padding in old browsers accepted (heading stays visible); "Contract Based" tag border decided when P4-12 builds; P4-21 stays one task (L)
2026-12-21 | P4-39 | TODO → IN PROGRESS | coding-agent | wave 2a0
2026-12-21 | P4-39 | IN PROGRESS → IN REVIEW | coding-agent | CSS 24,022 → 21,499 B; tokens added; single 80px offset (was 144px at all widths); chip border 1.87:1; screenshots byte-identical at 320/768/1440 JS on/off; M-07.1 and D1 unchanged
2026-12-21 | WAVE 2a0 | SECURITY REVIEW | security-reviewer | P4-39 PASS, no findings; private number 0 hits (tree + all history)
2026-12-21 | WAVE 2a0 | CODE REVIEW | code-reviewer | P4-39 PASS; m1 (2.4.11 ref dropped from header-nav comment) → fix with P4-21; m2 multi-line comments in block primitives → later trim. JS on/off identical screenshots expected (JS modules are no-op stubs until Sprint 3)
2026-12-21 | WAVE 2a0 | QA REVIEW | qa-accessibility | P4-39 PASS; anchors 79.5–80.4px (was 143–144) at 320/768/1440 JS on/off; screenshots byte-identical; chip 1.87:1; 0 errors; 16 requests. N1 skip link at ≥64em lands at 64px (geometry); N2 chips +2px may wrap more at 320
2026-12-21 | P4-39 | IN REVIEW → DONE | program-manager | 3/3 PASS
2026-12-21 | P4-09 | TODO → IN PROGRESS | coding-agent | wave 2a (batch 1 of 2)
2026-12-21 | P4-10 | TODO → IN PROGRESS | coding-agent | wave 2a (batch 1 of 2)
2026-12-21 | P4-11 | TODO → IN PROGRESS | coding-agent | wave 2a (batch 1 of 2)
2026-12-21 | P4-12 | TODO → IN PROGRESS | coding-agent | wave 2a (batch 1 of 2)
2026-12-21 | P4-11 | IN PROGRESS → IN REVIEW | coding-agent | 3 cards, chips from E27/E5/E30 only, 0 B CSS; AC8 chip selection (12 of 16 E27 delivery items) → Nvard at Sprint 2 review; 768px third card alone on row 2 (noted)
2026-12-21 | P4-13 | TODO → IN PROGRESS | coding-agent | wave 2a (batch 2)
2026-12-21 | P4-10 | IN PROGRESS → IN REVIEW | coding-agent | h2 + 3 paragraphs (102 words) + dl facts; E1 wording verified by PM against evidence; CSS +291 B vs 250 B allowance. PM decisions: accept +41 B (§8.2 20% rule); P4-10 AC2 "completed course" wording superseded by brief D5 (skills only) — spec note to be added by BA; AC7 copy approval → Nvard at Sprint 2 review
2026-12-21 | P4-14 | TODO → IN PROGRESS | coding-agent | wave 2a (batch 2)
2026-12-21 | P4-12 | IN PROGRESS → IN REVIEW | coding-agent | 6 roles, 16 bullets (Microsoft E1,E2,E4,E5; no E3/7.5), Education dl (E28); CSS +733 B vs 650 B. PM decisions: accept +83 B (§8.2 20% rule); no timeline dots (saves ~265 B); rail at list edge OK; role titles/dates trace to the evidence file's Roles headings (no E-ID) — reviewers note; Education h3 accepted; AC10 wording → Nvard at Sprint 2 review
2026-12-21 | P4-14 | IN PROGRESS → IN REVIEW | coding-agent | What I use (E5, E27, E30) + Skills I've gained (9 E29 chips, no course); CSS +100 B = allowance. Open for Nvard: 'at Microsoft' in E5 item, 'social content' wording, Make.com/Claude Code repeated in Expertise card. Architecture §3.3 line still says 'What I studied' → Architect to align with post-gate note
2026-12-21 | P4-13 | IN PROGRESS → IN REVIEW | coding-agent | 2 cards: E32 platform (no link/metrics/plugin names) + this portfolio (→ #how-built, repo link pending P4-36); CSS +241 B ≤ 250. Open for Nvard: 'reviewed pull requests' vs 'reviewed merges' wording (local merges until remote); E30 tag on card 2 for reviewers
2026-12-21 | P4-09 | IN PROGRESS → IN REVIEW | coding-agent | hero: eyebrow, h1 name + D6 role, D6 sub-line, Email me + how-built CTAs, CSS monogram + grid motif; CSS +2,184 B vs 1,000 B. Deviations: name at fs-3xl×0.78 to stay one line (AC6 vs §4.3); halo as box-shadow (no negative z-index token)
2026-12-21 | WAVE 2a | CSS BUDGET | program-manager | CSS total 25,048 B after wave 2a vs plan line 24,872 B (22,522 + 2,350 allowances): +176 B. Hero overran by 1,184 B, mostly absorbed by P4-39's 1,023 B unused reclaim. PM decision: accept; take 176 B from the 350 B PM reserve (reserve now 174 B); target 28,672 B and cap 30,720 B unchanged
2026-12-21 | WAVE 2a | SECURITY REVIEW | security-reviewer | PASS all 6; private number 0 hits (42 revisions); S-2a-1 low: repo link 404 until P4-36 (check at Release); docs/ becomes public with the repo
2026-12-21 | WAVE 2a | CODE REVIEW | code-reviewer | PASS P4-09, P4-10, P4-11, P4-12, P4-14; FAIL P4-13 M1 ('reviewed pull requests, never direct commits' untrue: no remote, 13 docs commits direct to main; site/ changes all via reviewed wave merges). Hero deviations accepted (name size token + halo/motif doc follow-ups m1–m3 → Architect); m4 hero minmax guard; content integrity clean across all 6 regions
2026-12-21 | P4-13 | IN REVIEW → CHANGES REQUESTED | program-manager | M1: Nvard chose wording "Every build wave reaches the main branch only after all three review gates pass."
2026-12-21 | P4-13 | CHANGES REQUESTED → IN REVIEW | coding-agent | M1 fixed with Nvard's wording; layout unchanged; guard PASS
2026-12-21 | WAVE 2a | CODE RE-CHECK | code-reviewer | P4-13 PASS (M1 closed; claim verified against history). BA follow-ups queued: P4-13 AC4 'PR-only' wording, P4-10 AC2 course wording; Architect follow-ups: name-size token, §4.8 halo, §4.9 motif, §3.3 'What I studied'
2026-12-21 | WAVE 2a | QA REVIEW | qa-accessibility | PASS P4-10, P4-11, P4-12, P4-13, P4-14; FAIL P4-09 D1 (hero CTAs wrap at exactly 768px, sub-pixel). D2 minor P4-12 timeline items capped at 65ch on desktop. 16 requests; ~120 KB first load; mobile LCP 744–900 ms, CLS 0; #contact landing re-check after P4-19
2026-12-21 | P4-09 | IN REVIEW → CHANGES REQUESTED | program-manager | fix QA D1 + code-review m4 (minmax guard)
2026-12-21 | P4-12 | IN REVIEW → IN REVIEW | program-manager | PM asks for QA D2 fix now (~35 B, within PM reserve)
2026-12-21 | P4-12 | IN REVIEW | coding-agent | QA D2 fixed: timeline items full width from 64em, bullets still 65ch; +27 B (P4-12 total 760 B vs 650, +17%, within 20% rule; PM reserve unaffected)
2026-12-21 | P4-09 | CHANGES REQUESTED → IN REVIEW | coding-agent | QA D1 fixed: 2fr/1fr from 48em, 7fr/5fr from 64em (AC6 ratio now from 64em — PM accepts, BA to update AC6 wording); minmax guards (m4); 1px sweep 320–1440 clean; +131 B from PM reserve (174 → 43 B)
2026-12-21 | WAVE 2a | QA RE-CHECK | qa-accessibility | P4-09 PASS (no CTA wrap 480–1440 at 1px), P4-12 PASS (full-width timeline, bullets 65ch); whole-page regression clean; CSS 25,206 B (+158 B vs 25,048: P4-09 +131 from PM reserve, P4-12 +27 within its 20%)
2026-12-21 | WAVE 2a | NOTE | program-manager | Security review predates P4-13 wording fix and P4-09/P4-12 CSS fixes (text and layout only, no new links/data/markup) — PM accepts without security re-run. Spec follow-ups for BA/Architect: P4-09 AC6 + §7 hero ratio (2fr/1fr 48–64em), P4-13 AC4, P4-10 AC2, name-size token, §4.8/§4.9/§3.3 wording
2026-12-21 | P4-09 | IN REVIEW → DONE | program-manager | 3/3 PASS (after 1 fix round)
2026-12-21 | P4-10 | IN REVIEW → DONE | program-manager | 3/3 PASS; copy approval at Sprint 2 review
2026-12-21 | P4-11 | IN REVIEW → DONE | program-manager | 3/3 PASS; chip selection approval at Sprint 2 review
2026-12-21 | P4-12 | IN REVIEW → DONE | program-manager | 3/3 PASS; bullets approval at Sprint 2 review
2026-12-21 | P4-13 | IN REVIEW → DONE | program-manager | 3/3 PASS (after M1 fix with Nvard's wording)
2026-12-21 | P4-14 | IN REVIEW → DONE | program-manager | 3/3 PASS; 3 wording questions at Sprint 2 review
2026-12-21 | WAVE 2a | MERGED | cicd-integration | 4fa177b into main (--no-ff, no remote yet); feature/wave-2b created
2026-12-21 | E32 | DECISION | Nvard | Agentic Career Intelligence Platform repo is now public (github.com/nvardbaghdasaryan/agentic-career-intelligence-platform). PM scan of the public repo: no phone number, no email, no secrets (one false positive: secret-scanner regex in scripts/check_repo.py). Nvard: link the repo on the Projects card, drop "private", keep facts as they are, no metrics. Evidence file E32 updated (private/, not committed). New follow-up task → wave 2b
2026-12-21 | P4-40 | — → TODO | business-analyst | ACIP repo link on Projects card 1, 10 ACs, 0 B CSS; wave 2b. Spec amendment notes added to P4-09 AC6, P4-10 AC2, P4-13 AC2–AC4
2026-12-21 | P4-16 | TODO → IN PROGRESS | coding-agent | wave 2b
2026-12-21 | P4-17 | TODO → IN PROGRESS | coding-agent | wave 2b
2026-12-21 | P4-19 | TODO → IN PROGRESS | coding-agent | wave 2b
2026-12-21 | P4-27 | TODO → IN PROGRESS | coding-agent | wave 2b
2026-12-21 | P4-27 | IN PROGRESS → IN REVIEW | coding-agent | head meta + JSON-LD Person (no phone) + robots.txt + sitemap.xml; 0 B CSS; requests 16. og:image tags omitted until P4-29 (Sprint 3) per spec — PM accepts (AC1 partial by design). Schema.org validator not run (external, needs Nvard OK); Lighthouse not run
2026-12-21 | WAVE 2b | ISSUE | program-manager | P4-16, P4-17, P4-19 agents stopped by usage limit mid-build; resumed after reset from saved state
2026-12-21 | P4-40 | TODO → IN PROGRESS | coding-agent | wave 2b (slot freed by P4-27)
2026-12-21 | P4-16 | IN PROGRESS → IN REVIEW | coding-agent | 2 offer cards (E31), +63 B of 200 B; 6 bullets + 2 offer sentences await Nvard (AC7). Third E31 role (AI PO / AI-ML PgM) stays in About, spec fixes 2 cards
2026-12-21 | E32 | NOTE | program-manager | stale "do not link" line in evidence E32 marked superseded (private file, not committed). CSS total mid-wave 27,454 B vs 28,672 B target — watch P4-17/P4-19
2026-12-21 | P4-40 | IN PROGRESS → IN REVIEW | coding-agent | card 1 links public ACIP repo, "private" removed, 0 B CSS. AC7 partial: cards equal height but link rows not aligned (card 2 row sits 54–142 px higher). PM: accepted for now; ~70 B flex/auto-margin fix in block project-card parked until P4-17/P4-19 CSS sizes are known (CSS 27.5 KB vs 28.7 KB target). Evidence E32 stale line already reconciled
2026-12-21 | P4-19 | IN PROGRESS → IN REVIEW | coding-agent | contact: visible mailto, reserved copy button (hidden, visibility rule keeps space), LinkedIn + GitHub with hand-drawn icons, no phone. +390 B vs 350 B (+11%, within 20% flex) — PM accepts. Copy button reuses .button--ghost (AC2 deviation accepted). 320px address breaks "...c/om" — PM accepts (no <wbr>, avoids ADR 0006 obfuscation question). Follow-up for BA: P4-25 messages must fit one line (~130 px at 320): "Email copied" / "Copy failed"; spec's longer fallback causes 59 px shift
2026-12-21 | P4-17 | IN PROGRESS → IN REVIEW | coding-agent | static relay, 8 nodes, 10 agents, Nvard gates; 689 B of 700 B cap. PM accepts the 4 size trade-offs (no static glow/gradient → P4-24; inherited-border connectors; square nodes; reuse of .project-card__links for the link row, cross-block reuse noted for review). Repo + task-log links 404 until P4-36 (pending rename)
2026-12-21 | P4-40 | NOTE | program-manager | link-row alignment fix (~70 B) moved to Sprint 3 polish (P4-30) — CSS budget kept for P4-18/P4-21/P4-24
2026-12-21 | WAVE 2b | BUILD DONE | program-manager | P4-16, P4-17, P4-19, P4-27, P4-40 all IN REVIEW; three review gates started in parallel
2026-12-21 | WAVE 2b | SECURITY REVIEW | security-reviewer | PASS P4-16, P4-17, P4-19, P4-27, P4-40. Private number: 0 hits (50 revisions). Low: S-2b-1 links resolve only after P4-36 (accepted); S-2b-2 check P4-25 uses textContent + fixed address
2026-12-21 | WAVE 2b | CODE REVIEW | code-reviewer | PASS P4-16, P4-17, P4-19, P4-27, P4-40; 6 minors. CSS 26,355 B (+1,149 B, within the 1,250 B planned for these tasks). Correction: the 27,454 B mid-wave figure logged earlier was a transient read during concurrent edits; P4-17 relay block measures 696 B (not 689). Follow-ups: m1 relay selectors → P4-24; m2 chip-list reused as row layout in Contact → Architect (shared row class later); m3 how-built header data-reveal → P4-23; m4 contact spacing → QA/P4-31; m5 Lighthouse SEO → QA at P4-30; m6 service-card button alignment → with P4-40 AC7 in P4-30
2026-12-21 | BACKLOG | AMENDED | business-analyst | wave 2b follow-ups added to P4-23 (AC8, PM confirms the one-attribute index.html exception), P4-24 (AC10–11), P4-25 (AC1/2/4/5 + AC8; reading the static mailto href counts as the fixed address), P4-29 (AC6), P4-30 (AC12–14), P4-36 (AC10, AC4/5)
2026-12-21 | WAVE 2b | QA REVIEW | qa-accessibility | PASS P4-16, P4-17, P4-19, P4-27, P4-40; 0 defects. 16 requests, 132 KB page, CLS 0, 0 console/CSP errors. #contact lands at 80 px up to ~815 px tall windows; taller windows hit page end (146–165 px, heading fully visible) — PM accepts as expected for the last section. Notes N1 (service-card link rows → P4-30 AC12), N2 (relay wrapping at 1024 → P4-24), N3 (idle border only as transient state → P4-24), Lighthouse not run (not approved; manual SEO check passes)
2026-12-21 | P4-16 | IN REVIEW → DONE | program-manager | 3/3 PASS; wording at Sprint 2 review
2026-12-21 | P4-17 | IN REVIEW → DONE | program-manager | 3/3 PASS; intro at Sprint 2 review
2026-12-21 | P4-19 | IN REVIEW → DONE | program-manager | 3/3 PASS; copy at Sprint 2 review
2026-12-21 | P4-27 | IN REVIEW → DONE | program-manager | 3/3 PASS; og:image → P4-29
2026-12-21 | P4-40 | IN REVIEW → DONE | program-manager | 3/3 PASS; wording at Sprint 2 review
2026-12-21 | WAVE 2b | MERGED | cicd-integration | 7069768 into main (--no-ff, no remote yet); feature/wave-2c created
2026-12-21 | P4-18 | TODO → IN PROGRESS | coding-agent | wave 2c
2026-12-21 | P4-18 | DECISION | Nvard | stat label "Phase gates approved" → "Gates approved" (value 6 counts every GATE | APPROVED line: 4 phase gates + Sprint 1 review + architecture amendments); "Tasks done" stays 30 (includes P0-01..P3-01). ADR 0005 label to be amended by the Architect
2026-12-21 | P4-18 | CSS BUDGET | program-manager | align-items:end granted: block 314 B vs 300 B, 14 B from PM reserve (43 → 29 B). CSS total 26,669 B
2026-12-21 | P4-18 | IN PROGRESS → IN REVIEW | coding-agent | 6 stats (10/6/30/21/5/165 as of main 7069768, 2026-12-21), label "Gates approved", numbers aligned; block 314 B; no JS. Reviews start once the BA spec note lands
2026-12-21 | WAVE 2c | REVIEWS STARTED | program-manager | P4-18 spec note landed; code, security, QA in parallel
2026-12-21 | WAVE 2c | SECURITY REVIEW | security-reviewer | PASS P4-18; no findings above informational (count-source comment names only public items)
2026-12-21 | WAVE 2c | CODE REVIEW | code-reviewer | PASS P4-18; stats independently recomputed at main 7069768 = page (10/6/30/21/5/165). m1: merge commit message must carry the ADR 0005 A3 commands (AC6, stands in for PR description); m2: rename --n → --stats-cols next time the block is touched
2026-12-21 | WAVE 2c | QA REVIEW | qa-accessibility | PASS P4-18; 0 defects. 2/3/6 columns, numbers aligned, contrast ≥ 8.48:1, JS-off identical, 16 requests, ~134 KB. Notes: N2 h3/"As of" spacing → P4-30 if Nvard wants
2026-12-21 | P4-18 | IN REVIEW → DONE | program-manager | 3/3 PASS; wording at Sprint 2 review
2026-12-21 | WAVE 2c | MERGED | cicd-integration | 6fa44ff into main (--no-ff, no remote yet); Sprint 2 build complete
2026-12-21 | WAVE 2c | NOTE | program-manager | code review m1 met: full A3 commands are in commit 95be868 (the task commit stands in for the PR description); merge message references A3. Sprint 2 build complete: 13 tasks DONE (P4-39, P4-09..P4-14, P4-16..P4-19, P4-27, P4-40)
2026-12-21 | SPRINT 2 | REVIEW | Nvard | status report docs/status/sprint-2.md. Decisions: site wording approval deferred into Sprint 3 ("Review later"); keep "at Microsoft" in AI "What I use"; keep Make.com + Claude Code in both places and ADD n8n, Lovable, converge.ai, OpenCode in both Expertise "AI & automation tools" and AI "What I use" (new evidence E34, self-reported 2026-12-21, exact spelling "converge.ai"); Lighthouse NOT approved (manual checks only — P4-27 AC6, P4-30 AC13 to be re-worded by BA); W3C validator retry approved
2026-12-21 | P4-01 | NOTE | program-manager | W3C validator retried with Nvard's approval: HTTP 503 again (service down, GET also 503). AC9 still carried over to release checks
2026-12-21 | STATS | NOTE | program-manager | build stats on the page stay "as of 2026-12-21 / main 7069768" (10/6/30/21/5/165); recount at main 6fa44ff gives 10/6/31/24/5/175 — refresh at Sprint 3 close per ADR 0005
2026-12-21 | P4-41 | — → TODO | program-manager | new Sprint 3 task: add n8n, Lovable, converge.ai, OpenCode to Expertise and AI sections (E34); BA to spec
GATE | Sprint 2 review | APPROVED | 2026-12-21 | Nvard | 13/13 tasks DONE, 39/39 review verdicts PASS after 2 fix rounds; wording approval carried into Sprint 3; new task P4-41 (AI tools); Lighthouse declined
2026-12-21 | SPRINT 3 | STARTED | program-manager | branch feature/wave-3a from main 4c1222b. Wave 3a batch 1: P4-21, P4-24, P4-25, P4-29; batch 2 (after): P4-22, P4-23, P4-26 (shares region header with P4-21), P4-41 (after BA spec)
2026-12-21 | P4-21 | TODO → IN PROGRESS | coding-agent | wave 3a
2026-12-21 | P4-24 | TODO → IN PROGRESS | coding-agent | wave 3a
2026-12-21 | P4-25 | TODO → IN PROGRESS | coding-agent | wave 3a
2026-12-21 | P4-29 | TODO → IN PROGRESS | coding-agent | wave 3a
2026-12-21 | P4-41 | SPEC | business-analyst | 12 ACs: 4 tools (n8n, Lovable, converge.ai, OpenCode; E34) in Expertise chips + AI "What I use", 0 B CSS. Lighthouse ACs replaced by manual/DevTools checklists (RAID I3). About paragraph still names only Make.com and Claude Code — raise with Nvard at wording approval
2026-12-21 | P4-25 | IN PROGRESS → IN REVIEW | coding-agent | copy-email.js only: shows button when clipboard available, copies the static mailto address, "Email copied"/"Copy failed" via textContent, clears after 3 s, 0 px shift, 0 B CSS
2026-12-21 | P4-41 | TODO → IN PROGRESS | coding-agent | wave 3a batch 2 (slot freed by P4-25)
2026-12-21 | P4-41 | IN PROGRESS → IN REVIEW | coding-agent | 8 tool chips in Expertise + 8 "What I use" items, exact spellings, E34 comments, 0 B CSS; W3C (needs Nvard OK again) and screen reader to QA
2026-12-21 | P4-23 | TODO → IN PROGRESS | coding-agent | wave 3a batch 2 (P4-22 waits for P4-21's new nav markup; P4-26 waits for P4-21's header)
2026-12-21 | P4-29 | IN PROGRESS → IN REVIEW | coding-agent | og-image.svg (outlined text) + og-image.png 1200×630, 36 KB; 5 og/twitter image tags added; 0 B CSS. PM accepts AC1 deviation: site address in Inter, not mono (mono is a system font stack, not self-hosted — outlining Apple fonts into a committed file raises licence questions). Generator scripts to be kept under design/og/ for rebuilds
2026-12-21 | P4-29 | NOTE | coding-agent | generator kept in design/og/ (README, outline.c, gen.py, png.py, quant.py); rebuild verified byte-identical; no absolute paths or personal data
2026-12-21 | P4-23 | IN PROGRESS → IN REVIEW | coding-agent | reveal.js + motion.css block reveal (+250 B, full allowance) + data-reveal on #how-built header. Hidden only when JS confirms support; reduced motion/JS off show all; focus reveals at once; CLS 0. PM accepts keyframe on .is-revealed instead of transition (keeps card hover transition). Agent rewrote motion.css twice during tests — P4-24 asked to confirm its relay block
2026-12-22 | P4-24 | IN PROGRESS → IN REVIEW | coding-agent | relay.js (1,320 B vs ~1 KB, accepted) + motion.css block relay; net CSS +875 B of 900 (components.css relay −44 B). idle→run→done once at 40% visible; deep links, reduced motion and JS off show the lit relay with no dim flash; relay block confirmed intact after P4-23's rewrites. PM decisions: (1) accept removing P4-17's idle rule (the paused first keyframe gives the idle look; avoids nodes stuck dim if reduced motion turns on mid-idle); (2) accept border-color in the keyframe (paint-only, like color); (3) accept reduced-motion lit look = P4-17's accent border without glow (lit state still met); (4) AC2 partial accepted: gate lights within its node's step, not after it (a separate delay doesn't fit the allowance); QA N2 wrap at 1024 routed to P4-30
2026-12-22 | P4-21 | IN PROGRESS → IN REVIEW | coding-agent | Phone menu: nav.js (matchMedia 63.99em, toggle/Escape/outside click/link click/focus-out close, no trap, no scroll lock); Contact moved out of the ul as nav CTA; panel scrolls within 100dvh; JS-off edge-fade cue; +420 B of 450 (header-nav +34, nav-toggle +4, motion nav +382); code-review m1 fixed. PM decisions: AC7 partial accepted (opens with fade, closes instantly — a close fade needs display/allow-discrete, more bytes and leaves links clickable while fading); AC14 partial accepted as recorded limitation (Chrome won't scroll a half-visible focused link clear of the fade with JS off; AA met) → RAID I4; existing header-focus page jump → RAID I4 / P4-30. AC9 (VoiceOver) and Safari mask-image/@starting-style to QA
2026-12-22 | P4-22 | TODO → IN PROGRESS | coding-agent | wave 3a batch 3 (P4-21 nav markup final)
2026-12-22 | P4-26 | TODO → IN PROGRESS | coding-agent | wave 3a batch 3 (P4-21 header final; slot:scroll-progress)
2026-12-22 | P4-22 | IN PROGRESS → IN REVIEW | coding-agent | active-section.js only (replaces P4-20 stub, same init signature): IntersectionObserver middle band (-45%/-50%) sets aria-current="true" on the 1 matching link of 7, clears it for hero/#expertise; no scroll listener, no IO → no-op; uses P4-21 styles unchanged; 0 B CSS. QA to eye the Contact-pill bar at 1440 (sits on the header's bottom edge)
2026-12-22 | P4-26 | IN PROGRESS → IN REVIEW | coding-agent | CSS-only bar in slot:scroll-progress (aria-hidden), components block scroll-progress 177 B + motion block scroll 269 B (smooth scroll + @supports animation-timeline: scroll()); all 6 ACs met in Chrome; hidden under reduced motion. +446 B vs 300 B allowance (49% over, beyond the 20% flex). CSS total 28,660 B (12 B under target 28,672; cap 30,720); leaves 12 B of the 350 B P4-30/P4-31 reserve — budget decision raised with Nvard
2026-12-22 | P4-26 | DECISION | Nvard | CSS budget: accept P4-26 as is (+446 B vs 300 B allowance), no trim planned. CSS total 28,660 B; reserve for P4-30/P4-31 is now 12 B; later fixes may go over the 28,672 B target but never over the 30,720 B cap
2026-12-22 | WAVE-3a | IN REVIEW | program-manager | all 8 tasks IN REVIEW; code, security and QA reviews started in parallel (brief review-3a.txt)
2026-12-22 | WAVE-3a | SECURITY REVIEW | security-reviewer | 8/8 PASS (docs/security-reviews/wave-3a.md). 0 private-number hits incl. design/ and PNG (no text chunks); no DOM-XSS sinks; clipboard write-only in a click handler. F1 low (outline.c fixed arrays, local generator) and F2 info (pr-checks.sh scans only site/; add design/) routed to P4-30; F3 info
2026-12-22 | WAVE-3a | CODE REVIEW | code-reviewer | 8/8 PASS (docs/reviews/wave-3a.md). CSS 28,660 B, 16 requests, JS 8,389 B (over 8,192 target, under 15 KB cap). Minors: m1 JS over target → P4-32; m2 motion.css one-line rules → P4-32; m3 generic --i/--p names → Architect (with 2c m2); m4 relay lit look lives in motion.css (absent under reduced motion) → Architect records exception §6.4/§4.7; m5 relay deep-link check ignores 80 px padding (no fix); m6 design/og/ missing from architecture §2 tree → Architect; merge commit records method
2026-12-22 | WAVE-3a | QA REVIEW | qa-accessibility | 8/8 PASS (docs/qa/wave-3a.md), 0 defects. 16 requests, CLS 0, 0 console/CSP errors, no overflow 320–1440 (JS on/off/reduced motion). P4-21 AC9 via accessibility tree (VoiceOver not run); Safari mask-image 15.4+ / @starting-style 17.5+ degrade safely, real Safari check → P4-30/31. O1 JS 8,389 B over 8,192 target → P4-32; O2 CSS headroom 12 B; N1–N4 cosmetic
2026-12-22 | WAVE-3a | 3/3 GATES PASS → MERGE | program-manager | handed to cicd-integration: one commit per task, docs commit, --no-ff merge into main
2026-12-22 | P4-25 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-41 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-29 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-23 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-24 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-21 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-22 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | P4-26 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in 913baff (wave 3a)
2026-12-22 | WAVE-3a | MERGED | cicd-integration | 8 task commits + docs commit 090748a, merge 913baff; pr-checks PASS; next: wave 3b (P4-30, P4-33)
2026-12-22 | P4-30 | W3C | program-manager | Nvard approved one W3C Nu validator check this wave; validator.w3.org returned HTTP 503 again → moved to release checks (P4-36); QA checks HTML by hand in P4-30
2026-12-22 | P4-30 | TODO → IN PROGRESS | coding-agent | wave 3b; branch feature/wave-3b from main 12d0c79. Routed items: RAID I4 (header-focus page jump; JS-off fade clearance), relay wrap at 1024 (QA 2b N2), AC12 link/CTA row alignment, AC14 contact spacing, stats h3/"As of" spacing (2c N2), security F1 (outline.c bounds). CSS: Nvard allows going over the 28,672 B target, never over the 30,720 B cap
2026-12-22 | P4-33 | TODO → IN PROGRESS | coding-agent | wave 3b, audit first (read-only); fixes after P4-30 finishes to avoid file contention
2026-12-22 | P4-33 | AUDIT (phase 1) | coding-agent | docs/reviews/P4-33.md on snapshot 12d0c79: AC1 68 rows (67 PASS, 1 n/a), AC2 12/12 "Do not say" 0 hits, AC3 0 privacy hits, AC4 45 comments IDs only. PM decisions: apply F1 (spacing in expertise evidence comment) and F2 (about comment E31 → E0, E31) after P4-30 finishes; replace the local username search term in the report with "the local username" (R27); brief §2/§6 E32 "private/no link" wording outdated → Product Owner amends brief to match the 2026-12-21 E32 decision (P4-40)
2026-12-22 | ARCH | AMENDED | solution-architect | architecture.md "Amendment 2026-12-22, wave 3a follow-ups" (B1–B12: §2 design/og + tools tree, §3.3 evidence-comment rules, §4.3 planned --fs-name, §4.8/§4.9 as built, §5.2 component custom-property naming, §6.4 relay lit-look exception, §7 hero ratios, §8.2 rule 3, §9.1 exemptions, §12 AR-11/AT-5/AT-6) + ADR 0008 amendment. PM decisions: budget reading matches Nvard's "accept as is" (P4-32 trims toward target where it can; not a merge/release condition); keep .chip-list/.project-card__links reuse for v1 and drop the .cluster cleanup (visible gap change); accept halo 1.7× at ≥48em; P4-32 takes B4 (--fs-name + remove unused token, ~−3 B), B3 renames only if bytes are freed; AR-11 → RAID R33; P4-09 AC6 / P4-14 wording drift left to the architecture-wins rule (both tasks DONE)
2026-12-22 | BRIEF | AMENDED | product-owner | D10 (E32 repo public, link approved, P4-40) added; §2, §5, §6, §10 O3, §11 R5 and header updated with SUPERSEDED notes; PM set Sources to D1–D10 / E0–E34 and recorded O3's screenshot half as not in v1
2026-12-22 | P4-30 | IN PROGRESS → IN REVIEW | coding-agent | docs/qa/P4-30.md (checklist, fix log, Nvard's 6-step Safari/VoiceOver check). Fixes: F1 RAID I4 header-focus jump fixed (base: html:has(.site-header :focus){scroll-padding-top:0}, +133 B; 408 px → 0); F2 AC4 "AI" nav link 38→44 px wide (+132 B); F3/F4 AC12 project/service cards flex column, rows at the foot (+79/+119 B); F5 relay agent-name gap ≥64em (+79 B); F6 security F1 outline.c argc check + glyph clamp, rebuild byte-identical. CSS 29,202 B (+542 B; 530 B over target, 1,518 B under cap — allowed by Nvard 2026-12-22). AC1–AC9, AC11–AC13 PASS; AC3 also needs Nvard's manual Safari/VoiceOver check; AC10 PARTIAL as accepted (P4-21 AC14). PM decisions: F1 counts as the one offset mechanism (same html scroll-padding-top property, conditional value, no scroll-margin) — reviewers confirm; F1 other-browser worst case accepted (nothing hidden; Nvard's checklist step 5); AC12 "same y" read as bottom-aligned for the Projects pair; AC14 contact gap judged unwanted → P4-31 (hook class .contact, ~80 B); text-only 200% zoom at 320/375 overflow (same on main) → P4-31. RAID I4 → fixed (header jump), JS-off fade clearance stays accepted
2026-12-22 | P4-33 | IN PROGRESS → IN REVIEW | coding-agent | phase 2: F1 (expertise comment spacing) and F2 (about comment E0, E31) applied, comments only; index.html diff = those 2 lines; AC3/AC4 re-run on final site/ + design/: 0 privacy hits, 45 comments IDs only; report uses "the local username" (R27). AC1–AC5 PASS (docs/reviews/P4-33.md)
2026-12-22 | WAVE-3b | IN REVIEW | program-manager | P4-30 and P4-33 IN REVIEW; code, security and QA reviews started (brief review-3b.txt). Docs on the branch: architecture amendment 2026-12-22, ADR 0008 amendment, brief D10
2026-12-22 | WAVE-3b | SECURITY REVIEW | security-reviewer | P4-30 PASS, P4-33 PASS (docs/security-reviews/wave-3b.md). outline.c closes wave-3a F1; OG SVG/PNG byte-identical to HEAD; 0 private-number hits. F1 low: full scratchpad path in P4-30.md → PM replaced it; same pattern in older reports → R32 / P4-36 cleanup. F2, F3 info
2026-12-22 | WAVE-3b | CODE REVIEW | code-reviewer | P4-30 PASS (m1 service-card :nth-last-child(2) coupling → P4-32; m2 no fix; m3 non-Chrome 0 px landing risk = Nvard's Safari step 5), P4-33 PASS (docs/reviews/wave-3b.md). Confirms F1 is the one offset mechanism and AC12 bottom alignment. Docs: d1 architecture §3.3 Projects row still 'private' and d2 .cluster still listed → Architect; R33 updated by PM; brief §5 'Course (E29)' and §6 E34 drift → Product Owner
2026-12-22 | BRIEF | AMENDED | product-owner | code review 3b drift: §5 AI row skills-only per D5 (old 'Course (E29)' superseded), §6 Tools row adds E34; PM added E34 to §5 Expertise and §6 inventory AI rows
2026-12-22 | ARCH | AMENDED | solution-architect | code review 3b: d1 §3.3 Projects row links the public E32 repo (D10; old text superseded); §3.4 P4-30 :has rule recorded as part of the single offset mechanism; d2 .cluster (B9) marked dropped in §5.2, §8.2, AR-11, AT-6; §8.2 post-3b note 29,202 B (530 over target, 1,518 under cap). Open items it listed were already decided by the PM earlier today (see ARCH entry above)
2026-12-22 | WAVE-3b | QA REVIEW | qa-accessibility | P4-30 PASS, P4-33 PASS (docs/qa/wave-3b.md), 0 defects. Header jump 408 → 0 px everywhere; 80/80 Tab targets land at 80 px ±1; nav links ≥44×44; AC12 aligned; 0 layout change below 48em; 11 widths no overflow; CLS 0; 16 requests, 143.8 KB. CSS overrun logged in RAID R33. PM applied QA C1–C5 to Nvard's Safari/VoiceOver checklist in P4-30.md (step 5 rewritten, preview URL, Esc step, versions, optional Firefox) and removed the scratchpad path from wave-3b.md. W3C: PM tried it with Nvard's approval (HTTP 503), now a release check
2026-12-22 | WAVE-3b | 3/3 GATES PASS → MERGE | program-manager | handed to cicd-integration: P4-30 commit, P4-33 commit, docs commit, --no-ff merge
2026-12-22 | WAVE-3b | NOTE | program-manager | CI/CD path grep caught the scratchpad path quoted in security wave-3b.md line 41 (F1 text); PM replaced it with <scratchpad>/P4-30/ (PM correction, wording otherwise unchanged); line 24 names search patterns only, accepted
2026-12-22 | P4-30 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in d80d56c (wave 3b)
2026-12-22 | P4-33 | IN REVIEW → DONE | program-manager | 3/3 PASS; merged in d80d56c (wave 3b)
2026-12-22 | WAVE-3b | MERGED | cicd-integration | commits a6485cf (P4-30), 076e138 (P4-33), dcfd8f7 (docs), merge d80d56c; pr-checks PASS; next: wave 3c (P4-31)
