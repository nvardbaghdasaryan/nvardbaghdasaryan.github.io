# Security Review: Wave 3c

| Field | Value |
|---|---|
| Wave | 3c |
| Branch | `feature/wave-3c` (from `main` 7dc38a9), changes uncommitted, nothing staged |
| Reviewer | Security Reviewer agent |
| Date | 2026-12-22 |
| Scope | `site/index.html` (1 class), `site/assets/css/sections.css` (hero, contact), `site/assets/css/components.css` (timeline), new `docs/qa/P4-31.md`, 19 new PNGs in `docs/qa/P4-31/`, `docs/qa/P4-30.md` (Safari layout add-on), `docs/raid-log.md`, `docs/task-log.md`, `.github/scripts/pr-checks.sh` (run) |

## Verdict per task

| Task | Verdict | Notes |
|---|---|---|
| P4-31 Responsive and cross-browser pass | **PASS** | Site change is one HTML class and three plain CSS declarations: no new origins, no `url()`, no script change. The 19 screenshots have no metadata chunks and show only public page content (no browser UI). The new and changed docs have no absolute local paths, no local username and no private number. `pr-checks.sh` passes. No findings above informational. |

## Checklist

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | The full diff and `docs/qa/P4-31.md` have no key, token, password, bearer, `ghp_`, `sk-`, `AKIA` or private-key patterns. The only hits were the words "task-log" and "token" (meaning a design token). The PNGs have no text chunks (see 2c). |
| 2 | Personal data (private number) | PASS | I read the number from `private/cv-evidence.md` into a variable and never printed it. (a) The subscriber digits, after removing every non-digit from each line, were found in 0 of the 7 changed or new text files. (b) The last 4 digits appear in 0 added lines and 0 times in `P4-31.md`. (c) `+374`, `00374` and `tel:` appear in 0 added lines. (d) A `strings` scan of all 19 PNGs found neither the last 4 digits nor the username. The screenshots show only brief §8 contact details (email, LinkedIn and GitHub buttons, city). |
| 2a | Local username and paths in docs | PASS | The local username (from `whoami`) is in 0 added lines of the diff and 0 times in `P4-31.md`. `/Users/`, `/home/`, `/private/`, `/tmp/`, `file://` and session-id patterns: 0 hits. "scratchpad" appears only as the words "a scratchpad folder" (`P4-31.md` lines 8 and 115), with no path, as the PM asked. The P4-30 add-on uses the existing local preview URL `http://127.0.0.1:8640/`, which was already in the file on `main`. That is a loopback URL, not a filesystem path. |
| 2b | Private text in docs | PASS | The `P4-31.md`, RAID I5/R33 and task-log lines describe layout, bytes, browsers and decisions only. The career text they quote ("Contract Based", "Nvard Baghdasaryan", Microsoft) is already on the public page. They cite no content from `private/`. |
| 2c | PNG metadata | PASS | I parsed the chunks of all 19 files. Each has only `IHDR`, `IDAT` and `IEND`, with no `tEXt`, `iTXt`, `zTXt`, `eXIf`, `tIME` or `iCCP`, and no bytes after `IEND`. Sizes are 320–1920 × 400–800 px. 1024 px and wider "top" captures are saved at half scale. The total is about 0.95 MB, and the largest file is 134 KB. |
| 2d | PNG visible content | PASS | I viewed all 19. They are viewport-only captures from headless Chrome or Edge: no address bar, tabs, title bar, file path, desktop, dock or OS UI. They show only public page content: the header and nav, the hero (name, "Yerevan, Armenia", role, intro), the About heading, the Contact section (approved email, Copy email, LinkedIn and GitHub buttons), and the Microsoft timeline row (title, "Contract Based", dates, all already public). |
| 3 | XSS / DOM safety | PASS | No JS changed. The added site lines have 0 `innerHTML`, `eval(`, `document.write`, `on*=` handlers or `javascript:`. The HTML change only adds the class token `contact` to an existing `<section>`. |
| 3a | CSP compliance | PASS | The added CSS is `overflow-wrap: anywhere`, `grid-template-columns: minmax(0, 1fr)` and a `calc()` margin from existing custom properties. It has no `url()`, `@import` or `style=`, so it fits `style-src 'self'`. |
| 4 | Third-party resources | PASS | No new origins, links or `target="_blank"`. Per `P4-31.md`, testing used only local headless Chrome and Edge. Nothing was sent to an outside service, nothing was downloaded, and safaridriver was not enabled, which matches Nvard's 2026-12-22 decision. |
| 5 | Headers and meta | PASS | `<head>` is untouched. The CSP meta and `referrer` policy are unchanged. |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*` and `.DS_Store` (`git check-ignore` confirms). `git ls-files private`: 0. `git diff --cached`: empty. There is no `.DS_Store` in `docs/qa/P4-31/`. The untracked files (`docs/qa/P4-31.md` and the 19 PNGs) are fine to commit. The ~10 MB full-page captures stayed in the scratchpad, not the repo. |
| 6a | Servers | PASS (info) | The P4-31 ports (8800, 8801, debug 9700–9720) are not listening, so the agent stopped its servers as `P4-31.md` says. Still listening: 9010/9011 and 9120/9121 (the parallel code and QA review gates for this wave, within their ranges) and 8640/8765 (Nvard's own preview servers, not touched). I started no servers. |
| 7 | `pr-checks.sh` | PASS | `.github/` is unchanged against `main`. Run on the working tree: all 6 sections OK, `RESULT: PASS`, exit 0. |

## Findings

### F1 (informational): macOS `com.apple.provenance` extended attribute on the PNGs
The new PNGs carry the macOS `com.apple.provenance` extended attribute, which macOS adds to files that apps create. Git does not store extended attributes, so the attribute is not committed and does not leak. No action needed.

### F2 (informational): the screenshots publish the approved email as an image
The Contact captures show the email address. It is an approved public contact (brief §8) and is already in the page text, so this adds no exposure. Recorded only so the R32 public-repo inventory (P4-36) knows that `docs/qa/` images contain contact details.

## Result
P4-31: **PASS**. No critical, high, medium or low findings. Wave 3c is cleared on the security gate.
