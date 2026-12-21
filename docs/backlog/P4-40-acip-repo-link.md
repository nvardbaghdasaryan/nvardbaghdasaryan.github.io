# P4-40: Link the public Agentic Career Intelligence Platform repository on the Projects card
- Phase/Epic: 4 Build / E2 Content | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-13 (DONE) | Status: TODO
- Sprint 2, wave 2b. Added 2026-12-21 after Nvard's E32 decision (`docs/task-log.md`, 2026-12-21: repo made public, "link the repo on the Projects card, drop 'private', keep facts as they are, no metrics"). Supersedes P4-13 AC3 for card 1's link.

## User story
As an AI-focused company or a technical hiring manager (P3, P2), I want to open the code of the Agentic Career Intelligence Platform from its project card, so that I can check her AI work myself instead of asking for a walkthrough.

## Acceptance criteria
- AC1 Given card 1 of the `projects` region, When inspected, Then the note "Private repository, walkthrough on request" is gone and in its place is one link `<a class="button button--ghost" href="https://github.com/nvardbaghdasaryan/agentic-career-intelligence-platform">` with descriptive text (default "View the code on GitHub"; negotiable at review).
- AC2 Given that link, When inspected, Then the URL is exactly `https://github.com/nvardbaghdasaryan/agentic-career-intelligence-platform` (https, no tracking parameters), it opens in the same tab (no `target` attribute, no `rel` needed), and it works with JS disabled.
- AC3 Given the card intro, When read, Then the word "private" no longer appears anywhere in card 1, and the intro reads "A set of Claude skills and agents that I built for my own job search." (wording negotiable at review).
- AC4 Given card 1, When diffed against `main`, Then only the intro sentence and the note-to-link swap change: the title, components list and design principles are unchanged, and no metrics, users, usage numbers, outcomes, hires, success rates or other new claims are added.
- AC5 Given card 1, When audited, Then `<!-- evidence: E32 -->` is still present after the card content, and neither plugin name (`cv-jd-fit-analyzer`, `evidence-based-cv-tailor`) appears anywhere on the page (Phase 2 gate B2).
- AC6 Given the link, When measured, Then its target is at least 44×44 px (`var(--target-min)`, inherited from `.button`), it has a visible focus ring, and keyboard Tab reaches it in reading order.
- AC7 Given widths 768, 1024 and 1440 px, When rendered, Then both project cards still have equal height and their link rows align; at 320 px there is no overflow and the link text wraps or fits without clipping.
- AC8 Given the CSS, When diffed, Then no CSS is added (allowance 0 B). If the link row needs a wrapper, it reuses the existing `.project-card__links` class already used by card 2 (the `p.project-card__muted` note element is replaced, not restyled); no new class or rule.
- AC9 Given card 2 and the rest of the page, When diffed, Then nothing outside card 1 in region `projects` changes (GA10).
- AC10 Given the final wording (intro sentence and link label), When the Sprint 2 review happens, Then it is shown to Nvard for approval before the task is DONE.

## Content sources
E32 (updated by Nvard 2026-12-21: repository public). Boundaries: no metrics or outcomes (brief §6, unchanged); no plugin names (B2); "built" is accurate for E32 (her own project).

## Out of scope
Screenshots, README excerpts or star counts from the repo; changes to card 2; any CSS; the "pending rename" status of card 2's portfolio repo link (P4-36).

## Notes for Coding Agent
- Modify: `index.html` region `projects`, card 1 only. No CSS file changes.
- Reuse `.button.button--ghost` (P4-06) and, if needed, the existing `.project-card__links` wrapper from card 2 so the card's link row matches card 2 and equal heights hold.
- The account is already renamed, so the URL is final (not "pending rename"). The PM scanned the public repo (no phone, email or secrets).
- CSS allowance: 0 B (architecture §8.2). Branch `feature/wave-2b` per the wave convention.
- GA2: no `target="_blank"`, no inline styles.
