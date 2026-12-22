# QA & Accessibility: Sprint 3 close-out

- Branch: `feature/sprint-3-close` (working tree, uncommitted), compared with `main` at `ceb015c`
- Date: 2026-12-22
- Agent: QA & Accessibility
- Task: **SPRINT-3-CLOSE** (curly apostrophes per Nvard's Sprint 3 decision Q5; build stats refresh per ADR 0005 A1–A3)
- Method: frozen copy of `site/` served by Python `http.server` on 127.0.0.1:9140; headless Google Chrome over the DevTools protocol (debug port 9540). No outside services. Server and browser stopped afterwards.

## Verdict

| Task | Verdict |
|---|---|
| SPRINT-3-CLOSE | **PASS** |

## Test matrix

| # | Test | Result |
|---|---|---|
| 1 | Diff scope: `site/index.html` only, 8 lines changed (2 apostrophes, 1 HTML comment, 1 "As of" date, 4 stat values) | PASS |
| 2 | No other text changed; CSP `<meta>` (single quotes) untouched | PASS |
| 3 | No straight apostrophes left in visible text or text attributes (`alt`, `aria-label`, `title`, `content`) | PASS (0 found) |
| 4 | ADR 0005 A3 commands re-run on `main` `ceb015c`: agents 10, gates 8, tasks done 43, review reports 40, changes requested 5, handoffs 254 | PASS (all 6 match the page) |
| 5 | `<data value>` equals the visible number for all 6 stats; `<time datetime="2026-12-22">` matches "22 Dec 2026" | PASS |
| 6 | 320 / 768 / 1440 px: scroll width = client width at load and after a full scroll; no element past the right edge | PASS |
| 7 | CLS after load and full scroll | 0 at all 3 widths |
| 8 | Console, exceptions and CSP violations | 0 at all 3 widths |
| 9 | Font coverage: U+2019 drawn by the self-hosted fonts (Inter for the nav link, Space Grotesk for the card heading), no fallback font | PASS |
| 10 | `.github/scripts/pr-checks.sh` | PASS |

## Screen-reader names (Chrome accessibility tree)

| Element | Role | Accessible name | Reads naturally |
|---|---|---|---|
| Nav link to `#how-built` | link | `How it’s built` (U+2019) | Yes |
| AI section card title | heading (level 3) | `Skills I’ve gained` (U+2019) | Yes |

The name is the plain text with no extra characters, split words or `aria-label` overrides. VoiceOver and NVDA read U+2019 inside a word as an ordinary apostrophe ("it's", "I've"). That last point is known screen-reader behaviour, not a live test. Nvard's manual Safari + VoiceOver check is still open in the release checklist (P4-36).

## Defects

None.

## Notes

- Nvard has not yet approved the overall site wording (W1–W210). This stays open into Release and does not count as a FAIL here.
