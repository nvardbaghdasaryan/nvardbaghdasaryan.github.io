# P4-10: About section with fact list
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-04, P4-05, P4-39 (CSS) | Status: TODO

## User story
As a recruiter (P1), I want a short first-person summary plus key facts (location, experience, focus, what she is open to), so that I can match her to a role without reading the full timeline.

## Acceptance criteria
- AC1 Given the `about` region, When inspected, Then it has label "01 About", an `h2` title, and 2–3 paragraphs totalling ≤ 120 words, in first person, no hype words.
- AC2 Given the paragraphs, When audited, Then they cover only: 8+ years managing software delivery, IT transformation and cross-functional projects (E0); Microsoft Bing scope (E1); her Applied AI Solution Builder direction (E33) with what she uses (Make.com, Claude Code, E30) and the completed course (E29, "completed", no certificate or grade); and goals worded as "open to" / "I help" (E31). Each paragraph is followed by an evidence comment.
  - **Amended 2026-12-21 (brief D5; PM decision in `docs/task-log.md`, wave 2a): the "completed course" wording in AC2 is superseded.** Per D5 the site shows the skills gained only (E29): the About text does not mention a course, its completion, provider, certificate or grade. The E33 direction and the tools in use (Make.com, Claude Code, E30) are still covered. This matches the Content sources boundary above and P4-14.
- AC3 Given `dl.facts`, When inspected, Then it has 4 pairs: Based in → Yerevan, Armenia; Experience → 8+ years (E0); Focus → Technical program management and applied AI (E0, E33); Open to → AI Product Owner, AI/ML Program Manager and TPM roles; AI SDLC and website/app projects (E31, brief G2), followed by an evidence comment.
- AC4 Given any E31 target, When read, Then it never appears as a past or current job title (no "AI Product Owner at …", no "as an AI/ML Program Manager I …").
- AC5 Given widths 320–1440 px, When rendered, Then prose stays within `--measure`, and the fact list is 1 column on mobile and 2 columns (term/description) from 48em.
- AC6 Given `data-reveal`, When inspected, Then the section header and the fact list carry `data-reveal` (§6.2).
- AC7 Given the draft narrative, When the sprint review happens, Then it is shown to Nvard for approval before the task is DONE.

## Content sources
E0, E1, E29, E30, E31, E33. Boundaries (brief §6): E29 = skills gained only, no course reference; E30 = uses the tools, no named Make.com projects; E31 = "open to" only; availability (O4) is omitted.

## Out of scope
Photo, availability/relocation statements (O4), CV download (Could, deferred).

## Notes for Coding Agent
- Modify: `index.html` region `about`; `components.css` block `facts`; `sections.css` block `about`.
- Tokens: §4.3, §4.4; architecture.md §3.3 (About row).
- CSS allowance: 250 B (architecture §8.2). Blocks `facts` and `about`.
- Builds on P4-39 (§4.10 tokens, e.g. `--border-width` for any divider); branch after it merges.
