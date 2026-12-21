# ADR 0005: "How this site was built" stats are static HTML, updated at each sprint close

| Field | Value |
|---|---|
| Status | Accepted 2026-12-19 (G7) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; PM operates it; Nvard approves |
| Amended | 2026-12-21: label rename and counting clarifications (see "Amendment 2026-12-21" below) |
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

## Amendment 2026-12-21: "Gates approved" label and repeatable counting commands

**Source:** Nvard's decision on 2026-12-21, recorded in `docs/task-log.md` (P4-18 DECISION line). The original decision text above is kept unchanged. Where it differs, this amendment takes precedence.

### A1. Label rename

The stat label **"Phase gates approved" becomes "Gates approved"**. The counting rule did not change: it counts every `GATE | … | APPROVED` line in `docs/task-log.md`. That includes the SDLC phase gates, sprint reviews and architecture amendment gates, so "Phase gates" was a misleading label. The order of the six stats on the site stays the same: AI agents · Gates approved · Tasks done · Review reports · Changes requested · Logged handoffs.

### A2. Clarifications applied to the first count (as of `main` at `7069768`)

| Stat | Clarified rule |
|---|---|
| Gates approved | Every line that starts with `GATE |` and contains `APPROVED`, whatever kind of gate it is |
| Tasks done | Unique task IDs that have a `→ DONE` transition, excluding `P0-00`. This **includes** the document tasks `P0-01`..`P3-01` (brief, architecture, backlog, sprint plan). Nvard chose to keep them |
| Changes requested | The number of `→ CHANGES REQUESTED` transition **lines**. A task sent back twice counts twice |
| Logged handoffs | Every dated line (`YYYY-MM-DD |`) in the task log, of any type |
| Review reports | `.md` files in `docs/reviews/`, `docs/security-reviews/` and `docs/qa/` |

### A3. Repeatable commands

Run these from the repository root. They read the committed `main` tree, not the working copy, so the result depends only on the commit. To get the "As of" value, record the `main` commit hash and the date of the count.

```sh
# AI agents
git ls-tree --name-only main .claude/agents/ | wc -l

# Gates approved
git show main:docs/task-log.md | grep -cE '^GATE \|.*APPROVED'

# Tasks done
git show main:docs/task-log.md | grep -E '→ DONE' | grep -v '^[0-9-]* | P0-00 |' | cut -d'|' -f2 | sort -u | wc -l

# Review reports
git ls-tree -r --name-only main docs/reviews docs/security-reviews docs/qa | grep -c '\.md$'

# Changes requested
git show main:docs/task-log.md | grep -c '→ CHANGES REQUESTED'

# Logged handoffs
git show main:docs/task-log.md | grep -cE '^[0-9]{4}-[0-9]{2}-[0-9]{2} \|'
```

The PM uses these commands at sprint close, and the Code Reviewer uses the same commands to recompute the values (Decision item 2). If the task-log line format changes, update this section in the same PR.
