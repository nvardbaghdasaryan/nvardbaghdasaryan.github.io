# P4-14: AI & Automation section (tools used, course topics)
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): M | Depends on: P4-05, P4-06 | Status: TODO

## User story
As an AI-focused hiring manager (P3), I want to see which AI tools she actually uses and what she has studied, kept clearly apart, so that I can judge her AI fluency honestly.

## Acceptance criteria
- AC1 Given the `ai` region, When inspected, Then it has label "05 AI & Automation", an `h2`, and two blocks with `h3`s "What I use" and "What I studied", 1 column below 64em and 2 columns at ≥ 64em.
- AC2 Given "What I use", When inspected, Then it lists only: Copilot-based agents created and used at Microsoft for stakeholder follow-ups, deadline/status communications, quality reporting and management updates (E5); Copilot Studio (E27); Make.com and Claude Code (E30), each followed by an evidence comment. No named Make.com projects (O2 open), no "ML engineering" or "enterprise agent architecture" (E5 boundary).
- AC3 Given "What I studied", When inspected, Then it says she completed an Agentic AI and AI automation course and lists its topics from E29 (chatbot systems; workflow automation with n8n and Make.com; LLM integration with GPT, Claude and Gemini APIs; RAG systems and vector databases; AI agent design and deployment; AI automations for email, social content, CRM and reporting; building an AI-powered MVP; connecting AI with Projects, MCP, Skills and Schedules; local LLM deployment), followed by `<!-- evidence: E29 -->`.
- AC4 Given the course claim, When audited, Then it does not mention a certificate, grade, production or client deployments; the course name, provider and date are NOT shown, and a placeholder comment `<!-- slot:course-details (P4-15) -->` marks where they will go.
- AC5 Given topic lists, When rendered, Then they are `ul.chip-list` or plain `ul`, wrap at 320 px with no overflow.
- AC6 Given `data-reveal`, When inspected, Then the header and both blocks carry it.
- AC7 Given the draft copy, When the sprint review happens, Then it is shown to Nvard for approval.

## Content sources
E5, E27, E29, E30. Boundaries (brief §6): course = completed + topics; tools = uses Make.com and Claude Code.

## Out of scope
Course name, provider, date (P4-15, blocked on DEP-1).

## Notes for Coding Agent
- Modify: `index.html` region `ai`; `sections.css` block `ai`. Reuse `.card`/`.chip`.
