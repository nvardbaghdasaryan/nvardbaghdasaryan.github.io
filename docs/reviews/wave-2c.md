# Code Review: WAVE-2c

Branch `feature/wave-2c` (from `main` 7069768), uncommitted working tree reviewed 2026-12-21.
Tasks in wave: P4-18.

| Task | Verdict |
|---|---|
| P4-18 Build stats | **PASS** (2 minor findings; wording pending Nvard at the Sprint 2 review) |

## P4-18: Build stats

Verdict: PASS

### Stat recomputation (AC2)

I ran the ADR 0005 Amendment A3 commands myself against `main` (`git rev-parse main` = `706976871574…`, i.e. 7069768).

| Stat | Command result | Page (`site/index.html`) | Match |
|---|---|---|---|
| AI agents | 10 (`.claude/agents/` lists the 10 agent files from the CLAUDE.md team table) | 10 (:481) | Yes |
| Gates approved | 6 (Discovery, Architecture, Requirements, Planning, Sprint 1 review, Architecture amendments A1–A7) | 6 (:485) | Yes |
| Tasks done | 30 (P0-01, P1-01, P2-01, P3-01 + 26 P4 tasks; P0-00 excluded) | 30 (:489) | Yes |
| Review reports | 21 | 21 (:493) | Yes |
| Changes requested | 5 lines (P4-38 ×1, P4-07 ×2, P4-13 ×1, P4-09 ×1) | 5 (:497) | Yes |
| Logged handoffs | 165 | 165 (:501) | Yes |

None of the numbers is inflated. The labels match what is counted. "Gates approved" is accurate because the count includes non-phase gates (Nvard's decision, ADR 0005 A1). Without the rename, "Phase gates approved: 6" would have been mislabelled, since there are only 4 phase gates. "Tasks done: 30" includes the 4 document tasks, which ADR 0005 A2 states explicitly and Nvard approved.

### Acceptance criteria

| AC | Status | Evidence |
|---|---|---|
| AC1 `dl.stats`, 6 pairs, labels per ADR 0005 (amended), `<data value="N">N</data>` | MET | `site/index.html:476-503`. The labels are in the A1 order: AI agents · Gates approved · Tasks done · Review reports · Changes requested · Logged handoffs. Each `dd` holds `<data value="N">N</data>`, and each `value` matches its visible text |
| AC2 Values recompute to match | MET | Table above. All 6 match the A3 commands at main 7069768 |
| AC3 "As of `<time datetime>`" | MET (wording pending Nvard) | `site/index.html:475`: `As of <time datetime="2026-12-21">21 Dec 2026</time>`. The count date is the same as the wave/PR date |
| AC4 2/3/6-up; `--fs-stat`, `--color-signal`, `tabular-nums`; muted labels | MET | `components.css:379-398`: `repeat(var(--n, 2), 1fr)`, 3 at 48em, 6 at 64em; `font-size: var(--fs-stat)`, `color: var(--color-signal)`, `font-variant-numeric: tabular-nums`. The labels use `.section__label` (`layout.css:27-34`), which sets `--color-text-muted`, `--font-mono` and `--fs-xs` (architecture §4 mono for stats captions). `components.css` loads after `layout.css` (`index.html:21-22`), so `.stats` overrides `.grid`'s template, and `.grid` still supplies the gap. `align-items: end` is granted (spec amendment, task log CSS BUDGET line) |
| AC5 No JS | MET | Static HTML only. No JS files changed (`git diff --stat`) |
| AC6 Counting method in PR description | PARTIAL (minor, see m1) | No PR exists yet (local `--no-ff` merge stands in). The method is documented durably in ADR 0005 A3 and is referenced in the HTML comment at `index.html:474` and in the task log. The merge commit message still has to carry it |

### Architecture conformance

- Ownership: the `index.html` diff is limited to inside `<!-- region:stats (P4-18) -->`…`<!-- /region:stats -->` (:473-504). The CSS diff is limited to inside `block:stats (P4-18)`…`/block:stats` (`components.css:378-399`). No other site file was touched. The `.stats` rule is in `components.css`, as listed in architecture §5 row 4.
- The h2 "How this site was built" → h3 "Build stats" heading order matches architecture §3 (h2, h3).
- Tokens: no raw hex, px or durations. The spacing value `--space-5` and the type and colour values all come from tokens.
- CSS bytes: the block body is 313–315 B depending on how blank lines are counted, consistent with the logged 314 B (300 B allowance + 14 B granted from the PM reserve). CSS total: `main` = 26,355 B; working tree = 26,669 B (+314). This matches the log and is under the 28,672 B target.
- The repo and "See the full task log" links already exist outside the region (`index.html:505-508`, P4-17), so ADR 0005 item 5 is satisfied without duplication.

### Code quality

- Semantic: `dl > div > dt + dd` is valid HTML, `<data>` is used correctly, and `<time datetime>` is valid.
- No dead code and no duplication. `.section__label` is reused for the captions instead of a new rule.

### Content integrity

No career claims are made. The block contains only process statistics, each traceable to `docs/task-log.md` or the review folders. Nothing was invented or inflated.

### Findings

- [minor] m1, AC6: the counting commands must appear in the PR description, or in the merge commit body while there is no remote. Required: the CI/CD agent includes the six ADR 0005 A3 commands (or an explicit pointer to "ADR 0005 Amendment A3" plus the counted commit 7069768) in the wave 2c merge commit message.
- [minor] m2, `components.css:380, 390, 396`: the local custom property name `--n` is very generic. Every other block-local property is block-prefixed (for example `--node-size`). Suggestion: `--stats-cols` at the next touch. Also, `1fr` is used where `.grid` uses `minmax(0, 1fr)`. With these short values this is harmless at 320px, so no change is required now.

### Notes (not findings)

- The values count `main` at 7069768, as A3 specifies, not the wave's own head commit. The wave 2c handoff lines will show up in the next sprint-close recount. This is by design.
- The h3 "Build stats" and the "As of" line wording are pending Nvard at the Sprint 2 review.
