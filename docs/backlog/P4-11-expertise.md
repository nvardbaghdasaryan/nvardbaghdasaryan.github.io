# P4-11: Expertise: three skill cards
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-05, P4-06, P4-39 (CSS) | Status: TODO

## User story
As a keyword-driven recruiter (P1), I want her skills grouped into three scannable cards, so that I can confirm the keywords in a job description at a glance.

## Acceptance criteria
- AC1 Given the `expertise` region, When inspected, Then it has label "02 Expertise", an `h2`, and 3 `article.card`s with `h3` titles in this order: "Program delivery", "Data & reporting", "AI & automation tools".
- AC2 Given "Program delivery", When inspected, Then its `ul.chip-list` holds ≤ 12 chips chosen only from E27 areas of expertise plus the delivery tools Azure DevOps and Jira (E27).
- AC3 Given "Data & reporting", When inspected, Then its chips come only from E27: Data-Driven Decision Making, Performance Tracking & Reporting, Power BI & Data Analytics, Power BI/Titan, DAX, SQL, Advanced MS Excel (source wording).
- AC4 Given "AI & automation tools", When inspected, Then its chips are only: Copilot Studio (E27 "AI Tools/Copilot Studio"), Copilot-based agents (E5), Make.com and Claude Code (E30). Course topics (n8n, RAG, vector databases, GPT/Gemini APIs, etc., E29) do NOT appear here, because studying a topic is not using a tool.
- AC5 Given the cards, When inspected, Then there are no proficiency bars, percentages, star ratings or years per skill; each card is followed by an evidence comment.
- AC6 Given widths, When rendered, Then cards are 1-up below 48em, 2-up at 48em, 3-up at 64em, with equal-height cards and chips wrapping without overflow at 320 px.
  - Amended 2026-12-21 (architecture A5, §4.2; RAID R23): inside each card, every chip shows its 1px `--color-border-accent` outline from P4-06/P4-39, so the chips read as pills against the card. This task adds no chip styling of its own (no border, hover, focus or cursor rules in `block:expertise`). QA checks the outline is visible at 320 and 1440 px.
- AC7 Given `data-reveal`, When inspected, Then the header and each card carry it.
- AC8 Given the chip selection for "Program delivery", When the sprint review happens, Then it is shown to Nvard for approval.

### Amendment 2026-12-21 (Sprint 2 review, Nvard decision, evidence E34)
History above is kept. AC4 is superseded by P4-41: the "AI & automation tools" card now also lists "n8n", "Lovable", "converge.ai" and "OpenCode" (E34, tools Nvard uses), after "Claude Code". n8n is allowed here because E34 records it as a tool she uses, not only as a course topic (E29). The other E29 topics (RAG, vector databases, GPT/Gemini APIs) still do not appear in this card.

## Content sources
E27, E30, E5; E34 (from P4-41). Boundary: no certifications (none in evidence), no PMP/SAFe.

## Out of scope
Course topics (P4-14), soft-skill claims not in E27.

## Notes for Coding Agent
- Modify: `index.html` region `expertise`; `sections.css` block `expertise`. Reuse `.card`, `.chip` from P4-06 and `.grid` from P4-05.
- CSS allowance: 100 B (architecture §8.2). Block `expertise`; cards and chips already exist.
- Builds on P4-39 (tokens `--target-min`, `--border-width`, chip border); branch after it merges.
