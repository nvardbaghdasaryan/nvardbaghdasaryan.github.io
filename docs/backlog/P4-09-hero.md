# P4-09: Hero with headline, CTAs, NB monogram and grid motif
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-04, P4-05, P4-06, P4-39 (CSS) | Status: TODO

## User story
As a recruiter or hiring manager (P1, P2), I want to see her name, role, a one-line proof of scale and an "Email me" button in the first screen, so that I can decide in seconds and contact her immediately.

## Acceptance criteria
- AC1 Given the `top` region, When inspected, Then it contains: a mono eyebrow "Yerevan, Armenia"; one `h1` with `span.hero__name` "Nvard Baghdasaryan" and `span.hero__role` "Technical Program Manager & Applied AI Solution Builder" (headline A1), where "Applied AI Solution Builder" is wrapped in an accent-colored element; and the sub-line "AI-native delivery: 8+ years shipping programs, from Microsoft Bing to fintech, now built with AI agents."
- AC2 Given the CTAs, When inspected, Then there is a `button--primary` link "Email me" → `mailto:<EMAIL>?subject=Portfolio%20inquiry` and a `button--ghost` link "See how this site was built" → `#how-built`.
- AC3 Given the claims, When audited, Then an `<!-- evidence: E0, E1, E5, E6, E32, E33 -->` comment follows the headline/sub-line block and no other claim appears. "Applied AI Solution Builder" is presented as her role descriptor, never with an employer name (E33 boundary).
- AC4 Given the monogram, When inspected, Then it is `<div class="monogram" aria-hidden="true">NB</div>` styled per §4.8: square, fixed size (7rem; 10rem at ≥ 48em), `--radius-lg`, `--color-surface-2` fill with a 2px `--gradient-signal` border via the padding-box/border-box double background, signal node dot top-right, accent halo. No image request.
- AC5 Given the hero background, When rendered, Then the static 48px grid motif with radial mask is visible (pure CSS, §4.9), and it does not move in any motion mode.
- AC6 Given widths 320–767 px, When rendered, Then the monogram is above the text, the name fits on one line at 320 px, and CTAs stack (side by side from 30em). At ≥ 48em the hero is 2 columns (text 7fr, monogram 5fr).
  - **Amended 2026-12-21 (wave 2a QA D1; PM acceptance in `docs/task-log.md`): AC6 column ratio and name size updated.** The hero is 2 columns at `2fr 1fr` (text, monogram) from 48em to 63.99em, and `7fr 5fr` from 64em; columns use `minmax` guards so nothing overflows. The 7fr/5fr ratio at 48em left the name column too narrow. The name size `calc(var(--fs-3xl) * .78)` (deviation from §4.3, needed to keep the name on one line at 320 px) is accepted; the Architect owns any follow-up token for it. All other AC6 conditions (monogram above text below 48em, one-line name at 320 px, CTAs stacked until 30em) are unchanged.
- AC7 Given Lighthouse mobile, When run, Then the LCP element is hero text, and CLS from the hero is 0.
- AC8 Given contrast measurement, When checked, Then the accent span and the sub-line pass 4.5:1 on the hero background; no gradient text is used.
- AC9 Given the draft copy (eyebrow, headline, sub-line, CTA labels), When the sprint review happens, Then it is shown to Nvard for approval (O6: A1 is the default unless she picks A2).

## Content sources
E0 (8+ years, TPM), E1 (Microsoft Bing), E6 (fintech platform at IDT), E5 and E32 ("built with AI agents"), E33 (Applied AI Solution Builder). Location: brief §8. Ownership: E33 is a descriptor, not a title; E31 targets never appear here.

## Out of scope
Photo (none in v1); animation of any hero element; scroll reveal on the hero (it is above the fold).

## Notes for Coding Agent
- Modify: `index.html` region `top`; `components.css` block `monogram`; `sections.css` block `hero`.
- Tokens: §4.1, §4.3 (`--fs-3xl`, `--fs-xl`, `--fs-lg`), §4.8, §4.9 tokens from P4-02. Breakpoints §7.
- Do not add `data-reveal` in the hero.
- CSS allowance: 1,000 B (architecture §8.2). Blocks `monogram` and `hero`.
- Builds on P4-39: use `var(--target-min)` for the CTA targets (already on `.button`) and the §4.10 tokens; no raw `z-index` (§4.10 rule). Branch after P4-39 merges.
