# QA & Accessibility: release prep (P4-36 Stage A)

**Date:** 2026-12-22 · **Branch:** `chore/release-prep` (uncommitted, from `main` e91ea55)
**Verdict: PASS**

Method: a frozen copy of `site/` (checked identical to the working tree with `diff -rq`) served on 127.0.0.1 and loaded in headless Chrome at 320, 768 and 1440 px, scrolled to the bottom. Server and browser stopped afterwards.

## Test matrix

| # | Test | 320 | 768 | 1440 |
|---|------|-----|-----|------|
| 1 | Build stats text reads 10/8/47/49/6/273 | PASS | PASS | PASS |
| 2 | `<data value>` matches the text (10/8/47/49/6/273) | PASS | PASS | PASS |
| 3 | "As of 22 Dec 2026" (`datetime="2026-12-22"`) | PASS | PASS | PASS |
| 4 | No horizontal scroll (scrollWidth = clientWidth), no element past the viewport | PASS | PASS | PASS |
| 5 | No overflow inside the stats `dt`/`dd` cells | PASS | PASS | PASS |
| 6 | CLS = 0 | PASS | PASS | PASS |
| 7 | Console errors/warnings, exceptions, CSP violations = 0 | PASS | PASS | PASS |
| 8 | No 4xx/5xx responses | PASS | PASS | PASS |

| # | Other checks | Result |
|---|--------------|--------|
| 9 | `site/sitemap.xml` is well-formed (`xmllint --noout`) | PASS |
| 10 | `lastmod` is 2026-12-22 | PASS |
| 11 | `.github/scripts/pr-checks.sh` | PASS (all checks) |
| 12 | `index.html` size within budget (≤ 45 KB target) | PASS: 39,378 B. CSS and JS are unchanged in this diff |
| 13 | The only diff in `site/` is the stats region (four values plus the source comment) and the sitemap `lastmod` | PASS |

The stats counts themselves (ADR 0005 recount at e91ea55) belong to Code Review. QA checked only that the page shows the numbers in the brief and that the markup matches them.

Not re-tested here because nothing changed in their scope: keyboard, reduced motion, no-JS and contrast. The stats are static markup that already passed those checks in earlier waves.

## Defects

None.
