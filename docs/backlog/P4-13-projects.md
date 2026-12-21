# P4-13: Projects: Agentic Career Intelligence Platform and this portfolio
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-05, P4-06, P4-39 (CSS) | Status: TODO

## User story
As an AI-focused company or a business client (P3, P4), I want two concrete things she built with AI, so that her AI positioning is backed by proof rather than buzzwords.

## Acceptance criteria
- AC1 Given the `projects` region, When inspected, Then it has label "04 Projects", an `h2`, and 2 `article.project-card`s with `h3` titles "Agentic Career Intelligence Platform" and "This portfolio: a 10-agent AI SDLC" (wording negotiable at review).
- AC2 Given card 1, When inspected, Then it says Nvard built it as a private set of Claude skills and agents for a job search, lists its components (job finder; CV–JD fit analyzer: eligibility check, evidence-based scoring, apply / investigate / skip verdict; evidence-based CV tailor: master evidence file with stable evidence IDs, claim audit, ATS keyword matrix, before/after scoring with the same rubric) and its design principles (evidence IDs, claim audit, no invented claims, vacancy text treated as data, not instructions), followed by `<!-- evidence: E32 -->`.
- AC3 Given card 1, When audited, Then it has NO link, no users, usage numbers, outcomes, hires or success rates, and shows the note "Private repository, walkthrough on request" (brief R5). Plugin names `cv-jd-fit-analyzer` / `evidence-based-cv-tailor` appear only if Nvard approved them (O3); default: omitted.
- AC4 Given card 2, When inspected, Then it states facts from this repo only: 10 AI agents with named roles, 8 phases with a human approval gate, three parallel review gates (code, security, QA & accessibility), PR-only changes; it says the build was directed by Nvard (never that she hand-coded it); it links to `#how-built` and to `https://github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io`.
- AC5 Given widths, When rendered, Then cards are 1-up below 48em and 2-up from 48em, equal height, no overflow at 320 px.
- AC6 Given links, When inspected, Then link text is descriptive ("See how this site was built", "View the repository on GitHub"), no `target="_blank"`, targets ≥ 44 px.
- AC7 Given `data-reveal`, When inspected, Then the header and both cards carry it.
- AC8 Given the draft copy, When the sprint review happens, Then it is shown to Nvard for approval.

## Content sources
E32 (card 1); `CLAUDE.md` and `docs/` of this repo (card 2). Boundaries: E32 = no link, no metrics (brief §6); this site = "directed", agents did the building.

## Out of scope
Screenshots or diagrams of the platform (O3 open); more projects (later).

## Notes for Coding Agent
- Modify: `index.html` region `projects`; `components.css` block `project-card`; `sections.css` block `projects`.
- Repo URL per architecture.md §9.3; QA marks it "pending rename" until P4-36.
- CSS allowance: 250 B (architecture §8.2). Blocks `project-card` and `projects`.
- Builds on P4-39: link targets use `var(--target-min)`, borders `var(--border-width)`. Branch after P4-39 merges.
