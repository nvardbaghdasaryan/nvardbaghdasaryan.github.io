# P4-32: Performance and budget pass
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-31, P4-27, P4-28 | Status: TODO

## User story
As a recruiter on a slow mobile connection, I want the page to appear almost instantly, so that I don't give up before reading it.

## Acceptance criteria
- AC1 Given Lighthouse mobile (3 runs, median) on the local server, When run, Then Performance ≥ 95 (floor 90), Best Practices = 100 (floor 95), SEO ≥ 95, LCP ≤ 1.8 s (cap 2.5 s), CLS = 0 (cap 0.01), TBT ≤ 50 ms (cap 150 ms).
- AC2 Given file sizes, When measured uncompressed, Then `index.html` ≤ 45 KB (cap 60), CSS total ≤ 20 KB (cap 30), JS total ≤ 8 KB (cap 15), fonts ≤ 110 KB (cap 140), images loaded ≤ 10 KB (cap 30).
- AC3 Given the network panel on first load, When counted, Then requests ≤ 12 (cap 15), total transfer ≤ 200 KB (cap 500), third-party requests = 0.
- AC4 Given any budget is above target but below cap, When reported, Then `docs/qa/P4-32.md` lists the overage and a proposed fix; any cap breach fails the task.
- AC5 Given the results, When recorded, Then the Lighthouse JSON or screenshots are linked in the QA report.

## Content sources
None.

## Out of scope
Minification or build tooling (ADR 0001).

## Notes for Coding Agent
- Refs: architecture.md §8. Fixes go into the owning files/blocks; sequence with the PM.
