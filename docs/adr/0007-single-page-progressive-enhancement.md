# ADR 0007: Single page, progressive enhancement, signature effect, no analytics

| Field | Value |
|---|---|
| Status | Accepted 2026-12-19 (G2: Agent Relay; G5: no analytics) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; Nvard approves the signature effect and analytics |
| Related | Brief A1 (single page), §4 (no third-party tracking), O5; RAID R3 (scope creep from effects); architecture.md §3, §6 |

## Context

- The brief assumes a single page with anchor navigation (A1) and asks the Architect to confirm it.
- The brief also asks for a few tasteful interactions: scroll progress, scroll-reveal, active nav, a mobile menu, and at most one "wow" effect with an AI/agent theme. All of them must respect reduced motion, and all content must work without JS.
- Open question O5 asks whether to add analytics.

## Decision

1. **One page, `index.html`, with 9 anchored sections** (`#top`, `#about`, `#expertise`, `#experience`, `#projects`, `#ai`, `#services`, `#how-built`, `#contact`). The URL fragment is the navigation, so there is no router and no history API.
2. **Progressive enhancement contract:**
   - The HTML holds all content in its final, visible state.
   - CSS provides layout and a no-JS mobile nav (a scrollable link row).
   - JS only adds behavior, and each module fails silently on its own (architecture.md §6.2–6.3).
3. **Enhancements and their tech:**

| Enhancement | Tech | Reduced motion |
|---|---|---|
| Scroll progress bar | CSS scroll-driven animation in `@supports`; no JS | Kept (it is position feedback, not autonomous motion); no transition |
| Scroll reveal | `reveal.js` + IntersectionObserver; hides only below-the-fold elements | Off |
| Active nav | `active-section.js` + IntersectionObserver; `aria-current` | Unchanged |
| Mobile menu | `nav.js`, disclosure pattern | Instant |
| Signature "Agent Relay" | `relay.js` toggles `data-relay`; CSS keyframes on the 8-phase `<ol>`; plays once | Off: final state shown |

4. **Signature effect = Agent Relay (recommended S1).** It visualizes the real 10-agent, 8-phase, gated pipeline, so it doubles as evidence for P3 (AI-focused companies) and supports R1/R4 (AI claims need proof). Alternatives for the gate: S2 hero pointer spotlight, S0 none.
5. **No analytics in v1.** G1/G3 are counted through the mailto subject (ADR 0006), and G2/G4 are self-reported. Adding any measurement tool later needs a new ADR (privacy, CSP and consent impact).

## Alternatives considered

| Option | Why not |
|---|---|
| Multi-page site (separate About / Projects pages) | More files and duplicated header/footer without a build step. The content fits one scroll, and recruiters prefer one link |
| JS-rendered sections (content in JS/JSON) | Breaks the no-JS rule, hurts SEO and LCP |
| Canvas/WebGL "neural network" particle background | Continuous CPU/GPU use and TBT/INP risk, distracting, poor on mobile battery, and it adds no information. Typical scope creep (R3) |
| Typing/scramble text effect on the headline | Hurts readability, confuses screen readers (needs ARIA workarounds) and delays the LCP text |
| S2 hero pointer spotlight as the signature | Cheap and pretty, but decorative only, does nothing on touch devices, and says nothing about her skills |
| JS scroll listener for the progress bar | Extra module and main-thread work. The CSS solution is sufficient, and the bar is decorative |
| Privacy-friendly analytics (Plausible, GoatCounter) | Third party, CSP widening and a possible cost. The brief's targets are measurable without it. It can be added later |

## Consequences

- Positive: a fast, robust and fully accessible baseline; about 8 KB of JS in total; one memorable effect that reinforces the positioning.
- Negative: no per-visit data. Success metrics depend on Nvard's self-reporting and the Gmail filter.
- Negative: the progress bar does not appear in browsers without scroll-driven animation support (accepted, decorative).
- Guardrail: the signature effect spec in architecture.md §6.4 is fixed. Any expansion goes through the PM to Nvard and needs a new ADR.
