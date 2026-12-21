# P4-16: Work with me (Services)
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Should | Estimate (S/M/L): M | Depends on: P4-05, P4-06 | Status: TODO

## User story
As a business client (P4), I want to see what she offers and how to start a conversation, so that I can send a project inquiry.

## Acceptance criteria
- AC1 Given the `services` region, When inspected, Then it has label "06 Work with me", an `h2`, and 2 `article.service-card`s with `h3`s "AI SDLC implementation for companies" and "Websites and applications for businesses" (E31).
- AC2 Given each card, When inspected, Then it has a one-sentence offer in "I help …" form, a "What you get" list of exactly 3 bullets, and a link "Email me about a project" → `mailto:<EMAIL>?subject=Portfolio%20inquiry%20(project)` (ADR 0006).
- AC3 Given the offer copy, When audited, Then it contains no past-client claims, client names, prices, timelines, guarantees or outcome numbers; the only proof it points to is on this page (link to `#how-built` for the AI SDLC card, to `#projects` for the websites/apps card).
- AC4 Given E31, When audited, Then the offers are never framed as past job titles or past engagements.
- AC5 Given widths, When rendered, Then cards are 1-up below 48em and 2-up from 48em; links are ≥ 44 px targets.
- AC6 Given `data-reveal`, When inspected, Then the header and both cards carry it.
- AC7 Given the offer wording and the 6 "What you get" bullets, When the sprint review happens, Then they are shown to Nvard for approval (D3: "worded as offers").

## Content sources
E31 (offers). Supporting proof referenced, not restated: E5, E29, E30, E32, this repo.

## Out of scope
Pricing, booking or contact forms, testimonials (Won't v1).

## Notes for Coding Agent
- Modify: `index.html` region `services`; `components.css` block `service-card`; `sections.css` block `services`.
- CSS allowance: 200 B (architecture §8.2). Blocks `service-card` and `services`.
