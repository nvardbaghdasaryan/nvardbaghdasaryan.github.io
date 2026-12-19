# P4-33: Full-page content integrity and privacy audit
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-09 to P4-14, P4-16 to P4-19 (all content merged) | Status: TODO

## User story
As Nvard, I want every career claim on the live page traced to evidence and every ownership boundary respected, so that no recruiter or hiring manager ever catches an inflated or invented claim (brief G6).

## Acceptance criteria
- AC1 Given every sentence in `site/index.html` that states a fact about Nvard, When audited, Then each is followed by an `<!-- evidence: … -->` comment whose IDs actually support it; 100% traceability, recorded as a table (claim → IDs → verdict) in `docs/reviews/P4-33.md`.
- AC2 Given the ownership-boundary table in product-brief.md §6, When each row is checked against the page, Then no "Do not say" item appears (e.g. no "built ranking models", no E3 percentage, no merged 95%, no certificate, no E32 link or metrics, no E31 target as a past title, no headcount/P&L/PMP/SAFe).
- AC3 Given `site/`, When grepped, Then there is no phone number, no `tel:`, no country-code pattern, no `nanchik`, no text copied from `private/` beyond public facts, and the email/LinkedIn values exactly match brief §8.
- AC4 Given evidence comments, When inspected, Then they contain only IDs (no private text).
- AC5 Given any failure, When found, Then it is fixed in the owning region (or raised to the PM if wording needs Nvard) before the task is DONE.

## Content sources
All IDs used on the page; product-brief.md §6 and §8.

## Out of scope
New content.

## Notes for Coding Agent
- Mostly a read-only audit; fixes stay inside owning regions. Run after P4-30 if possible to avoid file contention.
