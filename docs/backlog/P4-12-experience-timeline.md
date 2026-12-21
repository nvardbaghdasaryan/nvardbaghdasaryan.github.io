# P4-12: Experience timeline (6 roles) and education
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): L | Depends on: P4-04, P4-05, P4-39 (CSS) | Status: TODO

## User story
As a hiring manager (P2), I want every role with its official title, employer, dates and a few concrete, honestly-worded results, so that I can judge her scope and judgment.

## Acceptance criteria
- AC1 Given the `experience` region, When inspected, Then it has label "03 Experience", an `h2`, and `ol.timeline` with exactly 6 `li.timeline__item`s, newest first, each with `h3` role title, employer, and a `<time datetime="YYYY-MM">` start and end in month-year form.
- AC2 Given the roles, When compared with the evidence file, Then titles and dates are exactly: Program Manager · Microsoft · Aug 2024 – Jul 2026, with a pill tag "Contract Based"; Engineering Program Manager · IDT · Jul 2023 – Sep 2024; Corporate IT Unit Manager · Digitain · Jun 2022 – Apr 2023; IT Project Manager · Digitain · Feb 2021 – Jun 2022; Data and System Analyst (HR, HRIS) · Digitain · Jul 2018 – Jan 2021; Data Analyst / Department Coordinator · Ucom · Feb 2017 – Jun 2018. The Microsoft/IDT overlap is kept as is (D8).
- AC3 Given bullets, When counted, Then Microsoft and IDT have ≤ 4 each and the other four roles ≤ 2 each; every bullet is followed by an evidence comment with its ID(s).
- AC4 Given the default bullet selection (unless Nvard changes it at the Phase 2 gate), When inspected, Then: Microsoft E1, E2, E4, E5; IDT E6, E7, E8, E9; Corporate IT Unit Manager E10, E13; IT Project Manager E14, E15; Data and System Analyst E20, E22; Ucom E24, E25. Wording may be shortened but must not add facts.
- AC5 Given ownership boundaries, When audited, Then: Bing bullets say managed/coordinated, never built/trained/designed models (E1–E3); if E3 is used, its score reads exactly "average content-key quality score of 7.5 against the defined threshold"; E5 says "created and used Copilot-based agents" for follow-ups, status, quality reporting, management updates; IDT bullets describe delivery management and E9's owned decisions "within assigned engineering workstreams", never coding or architecture design; the two 95% figures (E4 partner-request closure, E15 on-time delivery) stay in their own roles and are never combined; E13/E14 percentages keep source wording with no added baseline or time window.
- AC6 Given education, When inspected, Then a small `dl` after the timeline lists "Master in Public Administration, Public Administration Academy (PAARA), 2013–2015" and "Bachelor of Economics, Armenian State University of Economics, 2008–2012", followed by `<!-- evidence: E28 -->`. No certifications section exists.
- AC7 Given widths, When rendered, Then below 64em the timeline is a single column with a decorative rail (`--color-border-strong`); at ≥ 64em there is an 11rem date column plus content. Dates use `--color-text-subtle` or muted, `tabular-nums`. No overflow at 320 px.
- AC8 Given a screen reader, When reading the list, Then it announces a 6-item list, and the decorative rail and dots are not announced.
- AC9 Given `data-reveal`, When inspected, Then the header and each `li.timeline__item` carry it.
- AC10 Given the bullet wording, When the sprint review happens, Then it is shown to Nvard for approval.

## Content sources
E1, E2, E4, E5 (and E3 only if Nvard swaps it in), E6–E10, E13, E14, E15, E20, E22, E24, E25, E28. Titles/dates: evidence file "Roles". D8 confirms overlap and "8+ years".

## Out of scope
Headcount, budget/P&L, PMP/SAFe (no evidence); logos of employers (brand imitation risk).

## Notes for Coding Agent
- Modify: `index.html` region `experience`; `components.css` block `timeline`; `sections.css` block `experience`.
- Tokens: §4.1 (`--color-border-strong`), §4.3, §4.5 (`--radius-pill` for the tag); §7 (`lg` timeline layout). HTML budget: keep this section ≤ 12 KB.
- CSS allowance: 650 B (architecture §8.2). Blocks `timeline` and `experience`.
- Builds on P4-39: the rail and any dividers use `var(--border-width)`; no raw `z-index`. If the "Contract Based" tag reuses `.chip`, it inherits the chip outline (§4.2 covers chips outside cards); if it is its own `.timeline__tag`, use `--radius-pill` (§4.5) and ask the PM before adding a border. Branch after P4-39 merges.
