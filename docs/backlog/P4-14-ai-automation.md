# P4-14: AI & Automation section (tools used, skills gained)
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-05, P4-06, P4-39 (CSS) | Status: TODO

## User story
As an AI-focused hiring manager (P3), I want to see which AI tools she actually uses and which AI skills she has gained, kept clearly apart, so that I can judge her AI fluency honestly.

## Acceptance criteria
- AC1 Given the `ai` region, When inspected, Then it has label "05 AI & Automation", an `h2`, and two blocks with `h3`s "What I use" and "Skills I've gained", 1 column below 64em and 2 columns at ≥ 64em.
- AC2 Given "What I use", When inspected, Then it lists only: Copilot-based agents created and used at Microsoft for stakeholder follow-ups, deadline/status communications, quality reporting and management updates (E5); Copilot Studio (E27); Make.com and Claude Code (E30), each followed by an evidence comment. No named Make.com projects (O2 open), no "ML engineering" or "enterprise agent architecture" (E5 boundary).
- AC3 Given "Skills I've gained", When inspected, Then it lists the skills from E29 as skills, with no mention of a course (Nvard's decision D5, 2026-12-19) (chatbot systems; workflow automation with n8n and Make.com; LLM integration with GPT, Claude and Gemini APIs; RAG systems and vector databases; AI agent design and deployment; AI automations for email, social content, CRM and reporting; building an AI-powered MVP; connecting AI with Projects, MCP, Skills and Schedules; local LLM deployment), followed by `<!-- evidence: E29 -->`.
- AC4 Given the skills list, When audited, Then it names no course, provider, date, certificate or grade, and claims no production or client deployments (skills, not delivered client work).
- AC5 Given topic lists, When rendered, Then they are `ul.chip-list` or plain `ul`, wrap at 320 px with no overflow.
- AC6 Given `data-reveal`, When inspected, Then the header and both blocks carry it.
- AC7 Given the draft copy, When the sprint review happens, Then it is shown to Nvard for approval.

### Amendment 2026-12-21 (Sprint 2 review, Nvard decisions, evidence E34)
History above is kept. AC2 is extended by P4-41: "What I use" also lists "n8n", "Lovable", "converge.ai" and "OpenCode" (E34), after "Claude Code", each with `<!-- evidence: E34 -->`. Nvard decided to keep "at Microsoft" in the Copilot-based agents item. AC7 wording approval stays open into Sprint 3.

## Content sources
E5, E27, E29, E30; E34 (from P4-41). Boundaries (brief §6): E29 = skills gained, no course reference, no deployments claimed; tools = uses Make.com and Claude Code.

## Out of scope
Any course name, provider or date (D5: not shown; P4-15 cancelled).

## Notes for Coding Agent
- Modify: `index.html` region `ai`; `sections.css` block `ai`. Reuse `.card`/`.chip`.
- CSS allowance: 100 B (architecture §8.2). Block `ai`.
- Builds on P4-39: chips already carry the decorative `--color-border-accent` outline (§4.2); add no chip styling here. Branch after P4-39 merges.
