# P4-32: Performance and budget pass
- Phase/Epic: 4 Build / E4 Quality & SEO | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-31, P4-27, P4-28 | Status: TODO

## User story
As a recruiter on a slow mobile connection, I want the page to appear almost instantly, so that I don't give up before reading it.

## Acceptance criteria
- AC1 Given Lighthouse mobile (3 runs, median) on the local server, When run, Then Performance ≥ 95 (floor 90), Best Practices = 100 (floor 95), SEO ≥ 95, LCP ≤ 1.8 s (cap 2.5 s), CLS = 0 (cap 0.01), TBT ≤ 50 ms (cap 150 ms).
- AC2 Given file sizes, When measured uncompressed, Then `index.html` ≤ 45 KB (cap 60), CSS total ≤ 20 KB (cap 30), JS total ≤ 8 KB (cap 15), fonts ≤ 110 KB (cap 140), images loaded ≤ 10 KB (cap 30).
  - **Amended 2026-12-21 (architecture A2, §8, §8.2; ADR 0008): the CSS part of AC2 now reads** "CSS total ≤ 28 KB (28,672 B; cap 30 KB = 30,720 B)", measured as the `wc -c` sum over the 6 files in `site/assets/css/`. If the total is above 28,672 B, this task trims back to the target (§8.2 rule 3) without deleting block markers, contrast or WCAG notes. The other AC2 numbers are unchanged.
- AC3 Given the network panel on first load, When counted, Then requests ≤ 12 (cap 15), total transfer ≤ 200 KB (cap 500), third-party requests = 0.
  - **Amended 2026-12-21 (architecture A1, §8, §8.1; ADR 0008): the request part of AC3 now reads** "requests ≤ 16 (cap 18)", counted as in §8.1 (Chrome DevTools or Lighthouse mobile, cache disabled, fresh load of `/`, every request up to `load`, favicon included). The set must match the §8.1 planned list; any extra first-load file is a finding even under the cap. If Lighthouse Performance is below 95 because of the `main.js` → module chain, add `<link rel="modulepreload">` for the 5 modules (§8.1 lever). Transfer and third-party numbers are unchanged.
- AC4 Given any budget is above target but below cap, When reported, Then `docs/qa/P4-32.md` lists the overage and a proposed fix; any cap breach fails the task.
- AC5 Given the results, When recorded, Then the Lighthouse JSON or screenshots are linked in the QA report.

### Amendment 2026-12-21 (Sprint 2 review: Nvard declined Lighthouse, manual checks only)
History above is kept. No Lighthouse runs, no browser extensions and no external services. Measurements use only the browser's built-in DevTools (Network and Performance panels, console) on the local server, with cache disabled, mobile emulation (e.g. 375 px) and "Fast 4G" plus 4× CPU throttling.
- **AC1 now reads:** Given 3 fresh loads of `/` (median), When measured by hand, Then: (a) LCP ≤ 1.8 s (cap 2.5 s), read from the Performance panel "LCP" marker or a `PerformanceObserver` for `largest-contentful-paint` in the console; the LCP element is hero text (P4-09 AC7); (b) CLS = 0 (cap 0.01), from the Performance panel "Layout shifts" track or a `PerformanceObserver` for `layout-shift` summed over load plus a full scroll to the footer; (c) no long task over 50 ms in the main thread during load (cap: none over 150 ms), from the Performance panel; (d) zero console errors and warnings, zero CSP violations, zero 404s, HTTPS-only URLs, no deprecated APIs reported in the console (stands in for Best Practices); (e) the SEO checklist of P4-27 AC6 (amended) items (a)–(j) passes (stands in for the SEO score); (f) fonts use `font-display: swap` and the preloaded font files match the ones actually used; images have explicit `width`/`height`. The Performance and Best Practices scores are not required.
- **AC3 amendment (A1) wording:** "Chrome DevTools or Lighthouse mobile" now reads "Chrome DevTools Network panel". The `modulepreload` lever applies if the Performance panel shows the `main.js` → module chain delaying LCP or adding a long task, instead of "Lighthouse Performance below 95".
- **AC5 now reads:** Given the results, When recorded, Then `docs/qa/P4-32.md` holds the manual measurement table (3 runs and median for each metric in AC1, plus AC2/AC3 numbers) and DevTools screenshots of the Network summary and Performance panel.

## Content sources
None.

## Out of scope
Minification or build tooling (ADR 0001).

## Notes for Coding Agent
- Refs: architecture.md §8. Fixes go into the owning files/blocks; sequence with the PM.
