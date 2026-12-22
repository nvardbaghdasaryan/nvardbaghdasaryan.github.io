# Security Review: Release (P4-36 Stage A) and AC10 privacy scan

- Reviewer: security-reviewer
- Date: 2026-12-22
- Scope: uncommitted diff on `chore/release-prep` (base `main` e91ea55, 13 files); every tracked file in the working tree; full history of all 17 local refs (111 commits); `.github/workflows/`
- No server was started. No network calls. `private/` was read only to derive search patterns; no value from it is written here.

## Verdicts

| Item | Verdict |
|------|---------|
| P4-36 Stage A (A3 docs hygiene, A5 sitemap + build stats) | **PASS** |
| P4-36 AC10 (no private data in tracked files or history) | **PASS** |

## Checklist

| # | Check | Result | Evidence |
|---|-------|--------|----------|
| 1 | Secrets | PASS | Regex sweep (AWS, GitHub PAT/`gh*_`, `sk-`, Slack, Google API, PEM private keys, `key/secret/token/password = <16+ chars>`) over tracked files: 0. Over `git log --all -p`: 0. |
| 2 | Phone number (AC10) | PASS | The number in `private/` was found by script. The pattern matches its 8-digit national part with up to 3 non-alphanumeric characters between digits. This covers `+374`, `374`, `0`-prefixed, spaced, dotted, dashed, bracketed and `tel:` forms. Sanity check: 1 match in the private file. Tracked working tree: 0. `git grep` on each of the 111 commits from `git rev-list --all`: 0 commits match. `git log --all -p` (diffs and commit messages): 0. |
| 3 | Quotes from `private/` (AC10) | PASS | 0 of the 62 long lines in the evidence file appear word for word in tracked files. Some 50-character windows do overlap (in `site/index.html`, `docs/status/sprint-2.md` and `sprint-3.md`, and a few backlog and review files). All of them come from the career-role sections and the "candidate-provided additions" section. That is published CV content with traced evidence IDs. None comes from private notes or contact data. |
| 4 | Paths into `private/` (AC10) | PASS | 27 mentions of `private/cv-evidence.md` are the documented source name (CLAUDE.md, reviews). They name the file without reproducing its content. `private/a.md` and `private/no…` are test-fixture or prose fragments. `private/tmp` appears only in "grep patterns used" lines. |
| 5 | `private/` never tracked (AC10) | PASS | `git log --all -- private` prints nothing. `git ls-files` has no `private/` entry. |
| 6 | `.env` | PASS | No `.env*` path in any commit (`git log --all --name-only`). `.gitignore` covers `private/`, `.env`, `.env.*`, `.DS_Store`. |
| 7 | Diff: XSS / DOM | PASS | The `site/index.html` diff changes only text and `<data value>` numbers in the stats region, plus one HTML comment. No new scripts, handlers, links or origins. `sitemap.xml` changes only `<lastmod>` to 2026-12-22 (AC5). |
| 8 | Diff: A3 hygiene | PASS | 11 changed lines in 10 report files replace absolute scratchpad paths with `<scratchpad>/...`. The working tree still has no absolute local path. The only remaining `/Users`, `/private/tmp` and `claude-501` strings are on pattern-only lines (wave-3a/3b/3c/3d security reports), and those were kept by decision. |
| 9 | Workflows publish only `site/` | PASS | `pages.yml` uploads `path: site` and runs on push to `main` or by manual dispatch. It runs with `contents: read` and `persist-credentials: false`, and actions are pinned by SHA. `checks.yml` only runs the guard script on PRs and deploys nothing. Ignored `site/.DS_Store` files are not tracked, so the artifact from checkout cannot contain them. |
| 10 | Repo hygiene | PASS | `git status`: only the 13 expected modified files. Nothing staged, nothing untracked outside ignored files. |

## Findings

None at critical, high, medium or low severity.

## Notes: what the public history reveals (no action; Nvard chose to keep full history)

- N1. Older commits contain absolute scratchpad paths. They are in 11 report files (wave-1a to wave-3a QA reports, wave-1c security report) and in up to 13 history lines. They show the macOS temp-folder layout and a numeric user id. They do not show the account name or anything personal. HEAD after this release commit will have only pattern-only mentions.
- N2. The old handle `nanchik` is the local username and the commit author name. It appears in 14 tracked files (none in `site/`) and in every commit's author field.
- N3. The author and committer email on all 111 commits is the GitHub noreply address (`<id>+nanchik@users.noreply.github.com`). No personal email is exposed.
- N4. The history shows the whole agent process: task log, reviews and changes requested. This is intended, since the site links to it (P4-17).
- N5. 17 local branches exist. Only push `main` (and the `v1.0.0` tag) to the public remote, unless Nvard wants the feature branches published. Their content was included in this scan either way.

## Result for the release checklist

AC10: 0 phone matches (all formats) in tracked files and in all 111 commits on all refs. 0 quotes from private notes. `private/` never tracked. No secrets. No `.env`. The release may proceed.
