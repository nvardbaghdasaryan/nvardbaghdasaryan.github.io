# ADR 0008: Revise the request and CSS budgets after Sprint 1, and keep the multi-file split

| Field | Value |
|---|---|
| Status | Accepted 2026-12-21 (Nvard, Sprint 1 review: "raise cap" for R22, "raise target" for R28) |
| Date | 2026-12-21 |
| Deciders | Nvard (direction); Solution Architect (numbers and wording) |
| Related | architecture.md §5.1, §8, §8.1, §8.2; RAID R22, R28, R16; ADR 0001, 0004, 0007; `docs/status/sprint-1.md` §4 |
| Amends | architecture.md §8 rows "CSS total" (20 / 30 KB) and "Requests (first load)" (12 / 15), approved 2026-12-19 |

## Context

At the end of Sprint 1 the page shell already exceeded two Phase 1 budgets, even though no section had content yet:

- **Requests: 16** against a target of 12 and a hard cap of 15. The 16 are 1 HTML, 2 fonts, 6 CSS, 6 JS (`main.js` and 5 modules) and 1 favicon. Every one of them is a file the architecture itself planned (§5.1, §6.1). The original cap was simply mis-counted against the planned split.
- **CSS: 24,022 B** against a target of 20 KB (hard cap 30 KB), with about 14 tasks still to add CSS. A large share of the bytes are comments and block markers (an estimate, not measured). The markers are needed, because they define the per-task file ownership that lets agents work in parallel (RAID R16).

The quality bar in the brief (G5) is Lighthouse, not a request count or a byte count. Those budgets exist to protect Lighthouse ≥ 95 and CLS 0.

## Decision

1. **Keep the multi-file split** (6 CSS files, `main.js` plus one module per feature). Do not merge files.
2. **Request budget:** target ≤ 16 (exactly the planned set, listed in §8.1), hard cap 18. The 2 extra requests are headroom for browser behavior only, such as some browsers fetching both favicon formats. Any new first-load file needs an architecture amendment, even while the total is under the cap.
3. **CSS budget:** target ≤ 28 KB (28,672 B), hard cap 30 KB (30,720 B) unchanged. Each remaining task gets a byte allowance in §8.2. The allowances add up to exactly the target, after a 1,500 B reclaim in the Sprint 2 cleanup task (one-line comment rule, shorter token references).
4. Lighthouse ≥ 95 in all categories stays the release bar. If a budget and Lighthouse ever disagree, Lighthouse decides and the Architect reviews the budget.

## Alternatives considered

| Option | Why not |
|---|---|
| Merge the 6 CSS files into 1 (and the JS modules into `main.js`) | It would save 5 to 10 requests that cost very little here: one origin, HTTP/2, small files, no third parties. It would break the per-file and per-block ownership used for parallel waves (R16), make every wave conflict on one file, and blur the "one file per concern" contract that reviewers check. Without a build step (ADR 0001), merging would have to be done by hand, permanently |
| Add a build step that concatenates and minifies on deploy | It needs a new ADR against ADR 0001, and the deployed files would differ from the reviewed files (the same objection as in ADR 0005). Too much complexity to save about 7 KB uncompressed (about 2 KB gzipped) |
| Keep the 20 KB CSS target and trim hard | Of the 4,650 B still available, the hero, timeline and relay alone would use most of it. Trimming further would mean deleting the contrast and WCAG notes that reviewers rely on |
| Raise the CSS hard cap as well | It is not needed. 30 KB uncompressed is about 7 KB gzipped, which is still far below the 200 KB page target. Keeping the cap keeps the pressure on |

## Consequences

- Positive: the architecture now matches what was actually planned, so QA's budget checks measure real overruns, not design choices.
- Positive: parallel waves and per-block ownership keep working without merge conflicts.
- Negative: there is little CSS headroom. 6,150 B is spread over 14 tasks plus a 350 B Reserve (RAID AR-9). Overruns are visible per task, because QA reports each task's delta.
- Negative: the `main.js` → module import chain is a two-level request chain. If Lighthouse flags it, P4-32 may add `<link rel="modulepreload">` (no extra requests, allowed by the CSP).
- Revisit if Lighthouse Performance (mobile) falls below 95 because of the request count, or if the CSS total passes 28,672 B before Sprint 3 ends.
