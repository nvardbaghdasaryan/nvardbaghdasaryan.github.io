# P4-15: Course name, provider and completion date
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-14 | Status: CANCELLED (2026-12-19: Nvard decided the site shows the skills only, no course details)

## User story
As an AI-focused hiring manager (P3), I want to see the name, provider and date of the course she completed, so that I can place it in context.

## Acceptance criteria
- AC1 Given Nvard has supplied the course name, provider and completion date and said whether the provider may be named, When the PM records them as an addition to the evidence file (E29), Then this task is unblocked. Until then it stays BLOCKED.
- AC2 Given the details, When `slot:course-details` in the `ai` region is filled, Then it shows the course name, the provider only if Nvard approved naming it, and the completion month/year in a `<time>` element, followed by `<!-- evidence: E29 -->`.
- AC3 Given the text, When audited, Then it still claims completion only (no certificate, grade, or deployments) unless Nvard explicitly supplies and approves such a fact.
- AC4 Given the change, When diffed, Then only the slot lines inside the `ai` region changed.

## Content sources
E29 plus Nvard's D5 answer (to be added to `private/cv-evidence.md` by the PM; never copy private text into the repo beyond the public fields she approves).

## Out of scope
Any other AI & Automation copy.

## Notes for Coding Agent
- Modify: `index.html`, `slot:course-details` inside region `ai` only.
- If DEP-1 is still open at the last sprint, the section ships without the slot content (P4-14 is complete on its own); the PM records this.
