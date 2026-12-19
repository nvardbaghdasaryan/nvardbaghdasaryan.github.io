# ADR 0005: "How this site was built" stats are static HTML, updated at each sprint close

| Field | Value |
|---|---|
| Status | Proposed (Phase 1 gate, decision G7) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; PM operates it; Nvard approves |
| Related | Brief §5 (Must: "live stats from `docs/task-log.md`; readable without JS"), RAID A4/A6, ADR 0001, 0003 |

## Context

The "How this site was built" section must show the SDLC phases, the 10 agents, gates and stats taken from `docs/task-log.md`. There is no build step (ADR 0001). Only `site/` is deployed (ADR 0003), so `docs/` is **not** on the Pages origin. The content must be visible without JS. The task log changes at every state transition, but visitors only need numbers that are accurate as of the last release.

## Decision

1. **The numbers live directly in `index.html` as the single source on the page.** The markup is a `dl.stats` where each value is wrapped in `<data value="N">N</data>`, plus a line "As of <time datetime="YYYY-MM-DD">…</time>".
2. **The PM updates them at each sprint close** (and at Release), in the same PR as the sprint-close docs. This is a fixed item in the sprint-close checklist. The Code Reviewer recomputes each number from `docs/task-log.md` and the review folders, and fails the PR on any mismatch.
3. **No JS involvement.** The stats are plain content. (The relay animation in the same section is independent.)
4. **Stat definitions** (fixed, so anyone can recompute them):

| Stat (label on site) | Definition |
|---|---|
| AI agents | 10 (the team table in CLAUDE.md) |
| Phase gates approved | Count of lines in `docs/task-log.md` that start with `GATE |` and contain `APPROVED` |
| Tasks done | Count of distinct task IDs with a `→ DONE` transition, excluding `P0-00` (setup) |
| Review reports | Number of `.md` files in `docs/reviews/` + `docs/security-reviews/` + `docs/qa/` |
| Changes requested | Count of `→ CHANGES REQUESTED` transitions (shows the review loop is real) |
| Logged handoffs | Count of task-log lines that start with a date (`YYYY-MM-DD |`) |

5. A link "See the full task log" points to `docs/task-log.md` on GitHub (an absolute repo URL, architecture.md §9.3), so visitors can verify the numbers.

## Alternatives considered

| Option | Why not |
|---|---|
| `site/data/build-stats.json` fetched by JS, with an HTML fallback | Two copies of the same numbers (JSON + fallback) that can drift from each other. Adds a request, `connect-src`, a fetch module and a possible layout shift, all to show numbers the HTML already holds |
| JS fetches and parses `docs/task-log.md` at runtime | `docs/` is not deployed, so it would need `raw.githubusercontent.com` (a third party, CORS, CSP widening, rate limits). Couples the site to a markdown format; fails without JS; shift when numbers arrive |
| GitHub Actions computes stats at deploy time and injects them into HTML | Truly "live" at each deploy, but it is a build step (needs an ADR exception and script maintenance) and makes deployed HTML differ from reviewed HTML |
| GitHub API from the browser | Third party, rate-limited, needs JS, and is overkill |

## Consequences

- Positive: zero JS, zero requests, CSP stays at `default-src 'none'`, perfect no-JS behavior, and the reviewed HTML is exactly what is deployed.
- Negative: the stats are "as of the last sprint close", not real-time. The visible "As of" date keeps this honest, and the brief's A4 already says "at commit time".
- Negative: a manual step can be forgotten (RAID AR-1). Mitigations: the sprint-close checklist and the Code Reviewer recompute check.
- Revisit if the manual update is missed twice. Option: a CI *check* (not a build) that recomputes the numbers and fails the PR on mismatch, approved by a new ADR.
