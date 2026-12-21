# Code Review: WAVE-2b (P4-16, P4-17, P4-19, P4-27, P4-40)

- Reviewer: Code Reviewer agent
- Date: 2026-12-21
- Branch: `feature/wave-2b` (uncommitted working tree), compared against `main` @ 4fa177b
- Inputs: `CLAUDE.md`, `docs/architecture.md` (§3.3, §4.10, §5, §6.3, §6.4, §7, §8, §8.2, §9.3, §10), ADR 0006, ADR 0008, the five backlog specs, `docs/task-log.md` (2026-12-21 PM decisions), `docs/product-brief.md` §8 / D5, `private/cv-evidence.md` (read only, nothing private quoted)
- Method: `git diff main -- site/`; per-block byte deltas computed from the block markers; `.github/scripts/pr-checks.sh` (guard): PASS; JSON-LD parsed and checked by hand (no outside validator, per PM); `sitemap.xml` parsed as XML; duplicate-ID scan (0); layout measured in headless Chrome on a frozen copy in the scratchpad (port 8791, stopped afterwards) at 320, 768, 1024 and 1440 px.

## Verdicts

| Task | Verdict | Blockers / majors | Minors |
|---|---|---|---|
| P4-16 Work with me | **PASS** | none | m6 |
| P4-17 How this site was built (static relay) | **PASS** | none | m1, m2, m3 |
| P4-19 Contact | **PASS** | none | m2, m4 |
| P4-27 SEO head | **PASS** | none | m5 |
| P4-40 ACIP repo link | **PASS** | none | none |

## CSS bytes (ADR 0008, §8.2)

| File | main | wave 2b | Δ |
|---|---|---|---|
| components.css | 8,708 | 9,722 | +1,014 |
| sections.css | 2,249 | 2,384 | +135 |
| other 4 files | 14,249 | 14,249 | 0 |
| **Total** | **25,206** | **26,355** | **+1,149** |

| Task | Blocks changed (measured) | Δ | Allowance | Status |
|---|---|---|---|---|
| P4-16 | `service-card` +63, `services` 0 | +63 B | 200 B | Under |
| P4-17 | `relay` +696, `how-built` 0 | +696 B | 700 B (AC10 hard line) | Under (4 B left). PM log says 689 B; measured block delta is 696 B, still ≤ 700 |
| P4-19 | `contact-links` +54, `copy-email` +201, `contact` +135 | +390 B | 350 B (+20% = 420) | +11%, PM accepted. Rule 2 holds: the wave's three allowances total 1,250 B against 1,149 B used, so the running total (26,355) is under its line (26,122 plan + 307 B reserve already drawn = 26,429) |
| P4-27 | none | 0 B | 0 B | OK |
| P4-40 | none | 0 B | 0 B | OK |

Total 26,355 B: under the 28,672 B target and the 30,720 B cap. Info for the PM: the task-log note "CSS total mid-wave 27,454 B" (line 166) does not match the measured `wc -c` sum. The real figure is 26,355 B after the whole wave, so there is about 1.1 KB more headroom than the log says.

## Ownership markers

Each task edits only its own areas:
- P4-16: region `services`, block `service-card`.
- P4-17: region `how-built`, outside the nested `region:stats`. Block `relay`.
- P4-19: region `contact`, blocks `contact-links`, `copy-email`, `contact`.
- P4-27: `slot:icons-social`, `slot:json-ld`, plus the new `robots.txt` and `sitemap.xml`.
- P4-40: card 1 of `projects` only.

No other region, slot or block changed. No inline styles, no `target`, no `tel:`, no `http://` (the sitemap `xmlns` namespace URI is the standard exemption and the guard allows it). No old account name anywhere.

---

## P4-16 Work with me: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 label, h2, 2 `article.service-card`, h3s (E31) | MET | `site/index.html:383–384` (label "06 Work with me", h2), `:387` and `:401` (`article.card.service-card` with h3 "AI SDLC implementation for companies" and "Websites and applications for businesses"); `<!-- evidence: E31 -->` at `:399`, `:413` |
| AC2 "I help …" sentence, "What you get" + 3 bullets, mailto project subject | MET | `:389`, `:403` ("I help …", one sentence each); `:390–395`, `:404–409` (h4 plus 3 `li` each); `:396`, `:410` `mailto:<EMAIL>?subject=Portfolio%20inquiry%20(project)` with "Email me about a project" |
| AC3 no clients, prices, timelines, guarantees or numbers; proof links on the page only | MET | The copy has none of these. Proof links: `:397` → `#how-built`, `:411` → `#projects` |
| AC4 never framed as past titles or engagements | MET | Present-tense offer form only. Nothing says "I have delivered" or "clients". E31 is target positioning, and the copy stays inside it |
| AC5 1-up < 48em, 2-up ≥ 48em; ≥ 44 px links | MET | `.grid.grid--2` (layout.css:47–58). Measured: 320 px 1-up (288 px cards); 768/1024/1440 2-up; every link is 44–60 px high and ≥ 174 px wide |
| AC6 `data-reveal` on header and both cards | MET | `:382`, `:387`, `:401` |
| AC7 wording to Nvard | PENDING NVARD | Sprint 2 review (2 offer sentences, 6 bullets) |

Architecture/quality: one rule, token-only (`components.css` block `service-card`, `var(--space-4)`); h2 → h3 → h4 outline is correct. Content integrity: clean. The only source is E31 (offers, D3). No course, no plugin names, no PR claims.

## P4-17 How this site was built (static relay): PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 label, h2, 2-sentence intro (10 agents, Claude Code, Nvard approves every gate) | MET | `site/index.html:422–423`, `:426` |
| AC2 `ol.relay[data-js="relay"]`, 8 `li.relay__node` in order with number, phase, agent(s) as text | MET | `:428–471`; node 5 lists the 3 reviewers as separate stacked `div.relay__agent`s (`:456–459`) |
| AC3 "Gate: Nvard" on 0–3, 5–7; node 4 "Next: 3 parallel reviews"; 10 names exactly as §3.3 | MET | `:432/437/442/447/460/465/470` and `:452`. All 10 names match the §3.3 list character for character ("QA &amp; Accessibility", "CI/CD Integration Agent") |
| AC4 no-JS / reduced motion: all lit, readable | MET | No `data-relay` in the markup, so the default state is lit (accent border `components.css` block `relay`, `.relay__node`). The connectors inherit the accent border (computed `rgb(157,140,255)`). `relay.js` is still a stub and sets nothing. No glow or gradient: PM accepted, deferred to P4-24 |
| AC5 vertical < 64em, horizontal ≥ 64em, no page scroll at 320/1024; decorative connectors | MET | Measured `scrollWidth == viewport` at 320, 768, 1024, 1440. Nodes stack (288 px wide) at 320/768, and show as 8 columns (110 px at 1024, 126 px at 1440). No node overflows its box. Connectors are `::before` pseudo-elements |
| AC6 8-item ordered list, no decorative glyphs | MET | `ol` with `role="list"` (keeps the list role in Safari under the `list-style: none` reset at base.css:78) and `aria-label`. All content is text, with no glyphs |
| AC7 repo link and "See the full task log" → exact URL | MET | `:476–477`. The URLs use the final address. They 404 until P4-36 (pending rename, accepted) |
| AC8 static layout + idle/lit keyed on `[data-relay]`, no transition or keyframes | MET | The block has no `transition`, `animation` or `@keyframes`. `[data-relay=idle] li` dims the borders. Lit is the default (no attribute or `done`). `run` has no static rule, which is correct because the running look is P4-24's motion CSS |
| AC9 intro wording to Nvard | PENDING NVARD | Sprint 2 review |
| AC10 relay static CSS ≤ 700 B | MET | 696 B measured (`relay` +696, `how-built` 0) |

Content/process accuracy (not a career claim, checked against the repo):
- "10 AI agents … in Claude Code": matches CLAUDE.md §1.
- "8-phase": phases 0–7.
- "Nvard approves every phase gate": `GATE` lines at task-log:15/20/25/30/113/115.
- "every wave of work passes three parallel reviews … before it is merged": true. Each merged wave (1a, 1b, 1c, 1d, 2a0, 2a) has a code, security and QA report, and its `--no-ff` merge commit says "3/3 gates PASS".

The text makes no "pull request" claim.

## P4-19 Contact: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 label "08 Contact", large h2, one sentence, visible address in `mailto:…?subject=Portfolio%20inquiry` | MET | `site/index.html:489–490`, `:492`, `:494`. The h2 uses the shared `.section__title` size and the address is set at `--fs-xl`. Copy approval is AC7 |
| AC2 `button.copy-email[data-js][hidden]` + empty `p[role=status].copy-email__status`, reserved space | MET (deviation accepted) | `:496–497`. Adds `button button--ghost` classes (PM accepted). The space is kept because `.button` sets `display:inline-flex` (an author rule, which beats the UA `[hidden]` style) and `.copy-email[hidden]{visibility:hidden}` keeps the box invisible and out of the tab order and accessibility tree. Measured: a 44 px row is reserved at every width |
| AC3 LinkedIn (brief §8) + GitHub, visible text, inline SVG `aria-hidden` + `focusable="false"`, no `target` | MET | `:500–501`. The LinkedIn URL matches brief §8 line 140. The icons are hand-drawn generic marks (a box with "in", a branch glyph), not copied logos |
| AC4 no phone, no `tel:`, no form, no obfuscation | MET | Guard check 2 passes. The address is plain text in both the link text and the `href` |
| AC5 JS off: address visible, selectable, mailto works; copy button not shown | MET | Static markup. The button is `visibility:hidden` while `hidden` |
| AC6 targets ≥ 44×44; 320 px address wraps without scroll | MET | Measured: address 288×65 at 320 px (it wraps, `overflow-wrap:anywhere`), 45 px high at 1440; profile links 136–152×44; copy button 44 high. `scrollWidth` 320. Mid-domain break accepted by the PM |
| AC7 heading and sentence to Nvard | PENDING NVARD | "Let’s talk" / "Email is the best way to reach me about a role or a project." |

Content: the sentence is tagged E31 (`:493`). It makes no career claim, so the tag is harmless. No phone. The email shown is the approved one from brief §8.

## P4-27 SEO head: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 icons + OG/Twitter in §10.1 order | PARTIAL (accepted) | `site/index.html:27–37`: 3 icon links, then `og:type`, `og:site_name`, `og:title` (identical to `<title>`, :8), `og:description` (identical to the meta description, :9), `og:url`, `twitter:card`. The `og:image*` and `twitter:image` tags are left out until P4-29, as the spec Notes allow and the PM accepted. A comment at `:37` records this. All 3 icon files exist (`site/favicon.ico`, `site/assets/img/favicon.svg`, `site/assets/img/apple-touch-icon.png`), so no 404 |
| AC2 one JSON-LD Person exactly as §10.2; no telephone or worksFor; validator | MET (validated by hand) | `:43–54`. Parses as JSON. The keys and values match §10.2 in order, with the placeholders filled from brief §8. No `telephone` and no `worksFor`. Every property is a valid schema.org `Person` / `PostalAddress` property. The Schema.org validator was not used (the PM does not allow it) |
| AC3 robots.txt | MET | `site/robots.txt` has the exact three directives |
| AC4 sitemap.xml valid, one `<url>`, `lastmod` YYYY-MM-DD | MET | Parses as XML with the sitemaps 0.9 namespace, one `<loc>https://nvardbaghdasaryan.github.io/</loc>`, `<lastmod>2026-12-21</lastmod>` |
| AC5 absolute URLs only on the final domains; 0 old name; 0 `http://` | MET | Guard checks 5 and 1 pass. The only `http://` string is the sitemap `xmlns` namespace URI, which is required by the protocol and exempt in the guard |
| AC6 Lighthouse SEO ≥ 95 | NOT VERIFIED HERE | Lighthouse is a QA measurement. Code review cannot run it. See m5 |

Content: the `og:description` repeats the already-approved P4-01 meta description and carries `<!-- evidence: E0, E1, E32, E33 -->` (`:35`). "8+ years" and "Microsoft Bing programs" trace to E0/E1, "AI agents I build" to E32, and the role descriptor to E33. The JSON-LD `jobTitle` is the E33 descriptor plus the TPM title, with `<!-- evidence: E0, E33 -->` (`:55`). No phone.

## P4-40 ACIP repo link: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 note replaced by one `a.button.button--ghost` to the repo | MET | `site/index.html:313–315` ("View the code on GitHub") |
| AC2 exact https URL, no tracking, same tab, works without JS | MET | The URL matches exactly. No `target` and no `rel` |
| AC3 "private" removed; intro wording | MET | `:299`: "A set of Claude skills and agents that I built for my own job search." No "private" anywhere in card 1 |
| AC4 only the intro and the note→link swap change; no new claims | MET | The diff shows exactly 2 hunks inside card 1. Title, components and principles are unchanged |
| AC5 `evidence: E32` kept; no plugin names | MET | `:317`. Neither `cv-jd-fit-analyzer` nor `evidence-based-cv-tailor` appears in `site/` |
| AC6 ≥ 44×44, focus ring, tab order | MET | Inherited `.button` (min `--target-min`), with the global `:focus-visible` ring. Measured 245×44 (1440) and 238×60 (320) |
| AC7 equal heights, aligned link rows | PARTIAL (accepted) | The heights are equal. Row alignment moved to Sprint 3 (P4-30) by the PM, task-log:170 |
| AC8 0 B CSS; reuses `.project-card__links` | MET | No CSS change. Wrapper `p.project-card__links` |
| AC9 nothing else changes | MET | Card 2 and the rest of `projects` are unchanged |
| AC10 wording to Nvard | PENDING NVARD | Sprint 2 review |

Content: "built" is accurate for E32 (her own project). The repo is public and linking it is approved (E32, 2026-12-21). No metrics, users or outcomes.

---

## Findings

All findings are minor. None blocks a task.

- **[minor] m1 (P4-17): type selectors instead of the element class.** `components.css` block `relay`: `.relay li + li::before`, `[data-relay=idle] li` and the media-query `.relay li + li::before`. §5.2 asks for single-class specificity where possible. `[data-relay=idle]` is also unscoped, so it would match any element with that attribute. Required fix: when P4-24 opens this block (it owns the relay motion and has a 900 B allowance), switch to `.relay__node + .relay__node::before` and `.relay[data-relay=idle] .relay__node`. P4-17 cannot do it now, because only 4 B of its 700 B line remain.
- **[minor] m2 (P4-17, P4-19): classes reused across blocks.** `.project-card__links` in `#how-built` (`site/index.html:475`) was accepted by the PM. **New and not on the accepted list:** P4-19 uses `.chip-list` as a generic flex row for the copy-email wrapper (`:495`, a `div`) and for the profile links (`:499`). That makes a chip component class into a layout helper. Required fix: Architect/PM decision. Either accept it, or have P4-30/P4-32 add one shared row primitive (for example in `layout.css` block `primitives`) and replace the three borrowed classes. That would probably save bytes overall.
- **[minor] m3 (P4-17): header without `data-reveal`.** The `#how-built` header (`site/index.html:421`) is the only section header without `data-reveal`. The P4-17 spec does not require it. Required fix: none in this task. Flag for P4-23 (scroll reveal) so the behavior matches the other sections.
- **[minor] m4 (P4-19): double heading gap.** `div.container.grid` (`site/index.html:487`) adds `--grid-gap` between the header and the sentence on top of `.section__header { margin-block-end: var(--space-7) }`. So the gap from the heading to the sentence in Contact is 16–24 px larger than in other sections. It does not break layout. Required fix: QA to judge visually. If it is unwanted, fix it in P4-31.
- **[minor] m5 (P4-27): AC6 Lighthouse SEO not yet measured.** AC2 was checked by hand instead of with the validator, as the PM directed. Required fix: QA runs local Lighthouse SEO (≥ 95; canonical may be flagged until release) and records it in `docs/qa/wave-2b.md`.
- **[minor] m6 (P4-16): CTA rows do not line up.** The CTA rows of the two service cards do not align at ≥ 48em: card 2's buttons sit 27–54 px higher, because its copy is shorter. This is not an AC, and it is the same pattern as P4-40 AC7 (parked to P4-30). Required fix: include `service-card` in the P4-30 link-row alignment fix.

Info (no action on the tasks): the PM log figures 689 B (P4-17) and 27,454 B (mid-wave total) differ from the measured 696 B and 26,355 B. QA's per-task delta is the figure of record.

## Content integrity summary

- Every career claim added in this wave has an evidence tag next to it: E31 for the services and the contact sentence, E32 for card 1, and E0/E1/E32/E33 for the head meta and JSON-LD.
- No invented clients, metrics, prices, outcomes or titles.
- The offers are framed as offers (E31 target positioning), never as past engagements.
- No course name, provider or date (D5).
- No plugin names (B2).
- No phone number anywhere in `site/`. No `tel:`.
- The process claims about this repo are accurate and none of them mentions "pull request".
