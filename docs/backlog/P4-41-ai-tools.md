# P4-41: Add four AI build tools (n8n, Lovable, converge.ai, OpenCode) to Expertise and AI & Automation
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-11, P4-14 (both DONE) | Status: TODO
- Added 2026-12-21 after the Sprint 2 review (Nvard decision, evidence E34). Sprint 3, wave 3a (batch 2).

## User story
As an AI-focused hiring manager (P3), I want to see the full set of AI build tools she actually uses, so that I can judge her hands-on AI tooling breadth.

## Acceptance criteria
- AC1 Given the `expertise` region, card "AI & automation tools", When inspected, Then its `ul.chip-list` holds exactly these 8 chips in this order: "Copilot Studio", "Copilot-based agents", "Make.com", "Claude Code", "n8n", "Lovable", "converge.ai", "OpenCode". The four existing chips are unchanged in text and order.
- AC2 Given the AI & automation tools card, When inspected, Then the existing comment `<!-- evidence: E27,E5,E30 -->` after the card is extended to also cite E34 (e.g. `<!-- evidence: E27, E5, E30, E34 -->`), so every chip traces to an evidence ID.
- AC3 Given the `ai` region, block "What I use", When inspected, Then the `ul` keeps its 4 existing items unchanged (including the Copilot-based agents item with "at Microsoft", Nvard's decision 2026-12-21), and after "Claude Code" adds 4 `li` items in this order: "n8n", "Lovable", "converge.ai", "OpenCode", each followed by `<!-- evidence: E34 -->` (same pattern as the existing items, architecture §3.3).
- AC4 Given all new text, When compared character by character, Then the names are exactly "n8n", "Lovable", "converge.ai" (all lowercase, with the dot) and "OpenCode" (one word, capital O and C). No other spelling appears anywhere on the page (e.g. no "N8N", "Loveable", "Converge.ai", "Converge AI", "Open Code", "opencode.ai").
- AC5 Given the new items, When audited (content integrity, CLAUDE.md §5), Then they are tool names only: no descriptions, links, logos, projects, clients, dates, metrics or proficiency claims, and no new wording elsewhere implies anything was built or delivered with them (E34 boundary: tool use only).
- AC6 Given "Skills I've gained", When inspected, Then it is unchanged (the E29 chip "Workflow automation with n8n and Make.com" stays as it is; n8n appearing as both a skill and a tool is intended).
- AC7 Given CSS, When diffed against `main`, Then no CSS file changes (0 B CSS). The chips reuse `.chip` (with the P4-39 decorative border) and the list reuses the existing `ul` styling.
- AC8 Given widths 320, 375, 768, 1024, 1280 and 1440 px, When the Expertise section is viewed, Then the 8 chips wrap cleanly inside the card: no horizontal overflow, no chip clipped or split across lines, no chip wider than the card, and the three Expertise cards keep equal heights per row (P4-11 AC6).
- AC9 Given widths 320, 768, 1024 and 1440 px, When the AI section is viewed, Then at ≥ 64em the two cards ("What I use", "Skills I've gained") still sit side by side with equal heights and neither card looks visibly empty or overfull next to the other (QA records a short visual judgement and the two card heights); below 64em they stack as before. No horizontal page scroll (GA7).
- AC10 Given JS disabled and `prefers-reduced-motion: reduce`, When the page is viewed, Then all 8 chips and all 8 list items are visible; `data-reveal` on the existing cards is unchanged (no new `data-reveal` attributes needed).
- AC11 Given the W3C Nu validator and a screen reader pass on the two regions, When run, Then zero new errors, and the new chips/items are read as list items in the order of AC1/AC3.
- AC12 Given the final Expertise chips and "What I use" list, When the open site-wording approval happens (carried from the Sprint 2 review into Sprint 3), Then both lists are shown to Nvard and her approval or changes are logged in `docs/task-log.md`.

## Content sources
E34 (self-reported by Nvard 2026-12-21: n8n, Lovable, converge.ai, OpenCode; tool use only). n8n is also in E29 (as a skill). Existing items keep their sources: E5, E27, E30.

## Out of scope
- The About paragraph that names "Make.com and Claude Code" (region `about`, P4-10): unchanged in this task. If Nvard wants the new tools there too, the PM raises a separate change.
- The footer, Projects and How-built sections.
- Links to the tools' websites, logos or icons.
- Any CSS change.

## Notes for Coding Agent
- Modify only `site/index.html`: region `expertise` (card "AI & automation tools" `ul.chip-list` plus its evidence comment) and region `ai` (card "What I use" `ul`). Two regions with two different owners (P4-11, P4-14); this task is the only open task that edits them in wave 3a, so the PM keeps no other task on those regions in the same batch.
- Markup patterns to copy exactly: Expertise `<li class="chip">n8n</li>` etc.; AI `<li>n8n</li>` then `<!-- evidence: E34 -->` on its own line, matching the indentation of the existing items.
- CSS allowance: 0 B (architecture §8.2). Requests and JS unchanged.
- Supersedes P4-11 AC4 ("n8n … do NOT appear here") and extends P4-14 AC2 (see the dated amendment notes in those specs).
- Branch: part of `feature/wave-3a` (wave branch, CLAUDE.md §3); commit `feat(content): add n8n, Lovable, converge.ai, OpenCode to tools — P4-41`.
