# Code Review: release (P4-36 Stage A)
Verdict: PASS

Scope: uncommitted changes on `chore/release-prep` (from `main` e91ea55): A3 docs hygiene, A5 build stats and sitemap, task-log lines.

| Check | Status | Evidence |
|---|---|---|
| A5 build stats match ADR 0005 A3 at `main` e91ea55 | MET | I re-ran the six commands in `docs/adr/0005-build-stats-data.md:71-89` against `main` (e91ea55) and got 10 / 8 / 47 / 49 / 6 / 273. `site/index.html:502-530` shows the same values, both the `<data value>` and the visible text. The source comment names e91ea55 and the date is "As of 22 Dec 2026" |
| Sitemap lastmod | MET | `site/sitemap.xml:5` is `2026-12-22` and the file is well-formed XML (xmllint) |
| A3 path replacements stay readable and change nothing else | MET | `git diff --word-diff` shows 12 replacements across 10 files (9 in `docs/qa/`, 1 in `docs/security-reviews/wave-1c.md`). Each one swaps only the absolute scratchpad prefix for `<scratchpad>/` and keeps the subfolder (`qa-1c/`, `sec-1c/fx/` and so on). The surrounding words and punctuation are unchanged. No other lines changed |
| No absolute local paths left in docs or site | MET | The remaining `/Users/`, `/home/` and `/private/tmp` hits are in `docs/security-reviews/wave-3a.md:30`, `wave-3b.md:24`, `wave-3c.md:23` and `wave-3d.md:23`. They only name grep patterns and are kept by decision |
| Task log | MET | `docs/task-log.md:291-292` add the Phase 6 "Ready to publish" decision and the P4-36 Stage A line. Both stats lines match the recount |
| `pr-checks.sh` | MET | `.github/scripts/pr-checks.sh` exits 0, 6/6 sections OK |
| Content integrity | MET | Only the counts changed. No career wording was touched |

Findings:
- [minor] The brief says 11 reports, but the diff touches 10 files with 12 replacements (`docs/qa/wave-1a.md` and `docs/qa/wave-2b.md` have 2 each). Fix: say "10 reports" in the task-log line at `docs/task-log.md:292` when it is next edited.
- [minor] `docs/qa/wave-1b.md:93` still says `scratchpad/qa1b/fx/` without the angle brackets. It is a relative path that does not leak anything. Optional fix: change it to `<scratchpad>/qa1b/fx/` so it matches the rest.
- [minor, informational] The release commit adds this report and two task-log lines, so after the merge, `main` will recount above 49 and 273. The page states that its counts are as of e91ea55, as ADR 0005 A3 allows, so no change is needed unless a recount is wanted at push time.
