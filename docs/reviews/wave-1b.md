# Code Review: wave-1b (P4-02, P4-03, P4-20, P4-35, P4-37)

Reviewer: Code Reviewer agent | Date: 2026-12-19 | Branch: `feature/wave-1b` (uncommitted working tree)
Inputs: `CLAUDE.md` (incl. "Review granularity"), `docs/architecture.md` §4, §5.1, §6, §8, §9, §10.3, ADR 0002/0003/0004/0007, task specs in `docs/backlog/`, `docs/task-log.md`, `docs/raid-log.md`.

**Overall wave verdict: PASS** (no blocker or major findings; minors listed per task)

| Task | Verdict |
|---|---|
| P4-02 Design tokens | PASS |
| P4-03 Self-hosted fonts | PASS (AC4 deferred to P4-04, as the spec allows) |
| P4-20 JS skeleton | PASS (AC4 PARTIAL: 2 transient preload warnings caused by P4-03, see F-20.1) |
| P4-35 Pages deploy workflow | PASS (AC3-AC5 PARTIAL, blocked on the remote, RAID D7) |
| P4-37 PR guard hardening | PASS |

Reviewer verification performed:
- Served `site/` with `python3 -m http.server` (127.0.0.1) and loaded it in headless Chrome with console logging: every request 200 and same-origin (index, 6 CSS, 2 woff2, `main.js`, 5 modules), zero errors, zero CSP violations, **two warnings** ("preloaded using link preload but not used") for the two fonts, because `@font-face` does not exist until P4-04.
- `git ls-remote` confirmed every pinned SHA in `pages.yml` equals its tag: checkout v7.0.1, configure-pages v6.0.0, upload-pages-artifact v5.0.1, deploy-pages v5.0.1.
- `shasum -a 256` of both woff2 files matches the prefixes/suffixes in `docs/task-log.md:56`; both start with the `wOF2` magic bytes.
- Ran `pr-checks.sh` on the real tree (PASS, exit 0) and on 59 fake 0/9 fixtures in throwaway repos in the scratchpad: every P4-37 AC1-AC12 case gave the expected result and check name. Two extra probes (`.jsonld`, `.xhtml` containing `http://`) were allowed; see F-37.1.
- Grepped `pr-checks.sh` for runs of 7+ digits: none. `checks.yml` has no diff.
- Content integrity: this wave adds no career claims (index.html changes are 2 `<link>` tags and 1 `<script>` tag only). Nothing to trace to `private/cv-evidence.md`.

---

## P4-02: Design tokens
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `tokens.css:8-116` is a single `:root` rule. All §4.1 neutrals (`:10-17`) and palette A only (`:20-24`), `--gradient-signal` (`:27`), §4.3 (`:30-54`), §4.4 (`:58-74`), §4.5 (`:77-80`), §4.6 incl. `--accent-rgb: 157 140 255` and `--signal-rgb` (`:83-87`), §4.7 (`:91-97`). Every value compared to architecture §4 character for character; no palette B value present |
| AC2 | MET | §4.8 as tokens at `:100-110` (`--monogram-size` 7rem, `-md` 10rem, border 2px, letter sizes 2.75rem/4rem, tracking -0.04em, `--node-size` 10px, inset 12px, node glow, halo, halo spread 200%); §4.9 at `:113-115` (`--motif-cell` 48px, 1px line, `rgb(255 255 255 / 0.04)`) |
| AC3 | MET | `grep -rnE '#[0-9a-fA-F]{3,8}' site/assets/css/` matches only `tokens.css` |
| AC4 | MET (pending QA measurement) | Hex values are exactly the §4.2 inputs; the ratio measurement itself is QA's |

Findings:
- [minor] F-02.1: Tokens not named in architecture §4 were added: `--link-underline-offset` (`tokens.css:55`), `--focus-ring-width` (`:88`), and the §4.8/§4.9 names chosen by the agent (`:100-115`). Values all come from §4 text, so they are sound. Required fix: Solution Architect adds these names to §4.3/§4.6/§4.8/§4.9 so later tasks and reviewers use one list (doc follow-up, not a code change).
- [minor] F-02.2: `--focus-ring-width` sits in the "4.6 Shadows" group but its comment cites §4.2 (`tokens.css:88`). Cosmetic; move it or fix the comment when the file is next touched.

---

## P4-03: Self-hosted fonts and license
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `site/assets/fonts/` holds exactly `space-grotesk-latin-wght-normal.woff2`, `inter-latin-wght-normal.woff2`, `OFL.txt` (`.gitkeep` deleted). `OFL.txt:1-2` has both copyright lines, followed by the full SIL OFL 1.1 text (93 lines, LF only) |
| AC2 | MET | 22,288 + 48,368 = 70,656 B (69 KB), under the 110 KB target |
| AC3 | MET | `index.html:16-17`: exactly two `<link rel="preload" as="font" type="font/woff2" crossorigin href="assets/fonts/…">` in `slot:font-preload`; `git diff` shows no other P4-03 edits |
| AC4 | PARTIAL (by design) | Both fonts load once from the same origin, no other origin contacted. The "preloaded but not used" warning is still present, as the spec expects until P4-04 adds `@font-face` |

Findings:
- [minor] F-03.1: The spec asks for the Fontsource package version and download URL in the PR description. They are not recorded anywhere yet (`task-log.md:53,56` give the source but not the versions). Required fix: CI/CD agent puts both package versions and URLs in the wave 1b merge commit / PR description.
- [minor] F-03.2: Acceptance of AC4 depends on P4-04. Required: P4-04's review re-runs the network/console check and closes P4-03 AC4 explicitly.

---

## P4-20: JS module skeleton and `main.js`
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `index.html:29`: exactly `<script type="module" src="assets/js/main.js"></script>` in `slot:script` |
| AC2 | MET | `main.js:5-9` imports the 5 modules from `./modules/`; `:11-13` builds `ctx` with the exact `matchMedia` query; `:15-21` calls each `init(ctx)` in its own `try/catch` with `console.warn` only |
| AC3 | MET | Each module is one `export function init(ctx) {}` with a header naming its owner (P4-21 `nav.js:1`, P4-22 `active-section.js:1`, P4-23 `reveal.js:1`, P4-24 `relay.js:1`, P4-25 `copy-email.js:1`) |
| AC4 | PARTIAL | Chrome: 0 errors, 0 CSP violations, but 2 warnings (font preloads, caused by P4-03, not by P4-20). Firefox/Safari not checked (handed to QA) |
| AC5 | MET | No `window.` assignment, `innerHTML`, `fetch` or non-relative import in `site/assets/js/` |
| AC6 | MET | Stubs do nothing; the no-JS page is identical. Total JS 1,701 B (budget 8 KB) |

Findings:
- [minor] F-20.1: With wave 1b merged, `main` shows 2 console warnings until P4-04 lands, which breaks the letter of AC4 ("zero warnings"). Not caused by this task. The `task-log.md:55` note says "0 console/CSP errors" and does not mention the warnings. Required: PM schedules P4-04 before any deploy/sprint review, and the P4-04 review re-checks P4-20 AC4. Do not run `workflow_dispatch` on `pages.yml` before then.
- [minor] F-20.2: `site/assets/js/modules/.gitkeep` is now redundant (the folder has 5 files). Remove it, as P4-03 did for `fonts/.gitkeep`. (Same for `site/assets/img/.gitkeep`, left by P4-28 in wave 1a.)

---

## P4-35: GitHub Pages deploy workflow
Verdict: **PASS** (remote-dependent ACs tracked in RAID D7)

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `pages.yml:6-9` push to `main` + `workflow_dispatch`; `:11-14` exactly the 3 permissions; `:16-18` concurrency `pages`, `cancel-in-progress: false`; steps `:29-44` checkout → configure-pages → upload-pages-artifact (`path: site`, `:40`) → deploy-pages |
| AC2 | MET | `pages.yml:30,35,38,44` all pinned by 40-char SHA with version comment; SHAs verified against tags with `git ls-remote` |
| AC3 | PARTIAL | No remote yet. Exact settings steps for Nvard are not written down yet (see F-35.1) |
| AC4 | PARTIAL | `path: site` limits the artifact to `site/` by construction; the real artifact cannot be inspected until the first deploy |
| AC5 | PARTIAL | Needs the first deploy. All asset paths in `index.html` are relative |

Findings:
- [minor] F-35.1: AC3 requires the exact repo-settings steps to be given to Nvard. They are not in the repo yet. Required: add them to RAID D7 (or the P4-35 PR text): Settings > Pages > Source = GitHub Actions; branch protection on `main` with "Require a pull request" and required status check **"Privacy and CSP guard"** (the job name in `checks.yml`), no direct pushes; then log her confirmation in `task-log.md`.
- [info] `persist-credentials: false` and `timeout-minutes: 10` are good additions beyond the spec.

---

## P4-37: PR guard hardening
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `PHONE_NATIONAL` `pr-checks.sh:47`, check at `:134-138`; all 4 blocked fixtures fail with `phone-am-national`; the date/CSS fixtures pass |
| AC2 | MET | `PHONE_AM_BARE` `:46`, `:128-133`; all 4 blocked with `phone-am`; `374px`, `1374`, `3.74`, `374 teams` pass |
| AC3 | MET | `NORMALISE` `:55-57` decodes `&#43;`, `&#x2B;`, `&plus;`, fullwidth plus, strips 5 zero-width chars and their numeric entities, per line; all 5 obfuscations blocked; `A &#43; B` passes |
| AC4 | MET | `PHONE_TEL` `:49`, case-insensitive `:122`; all 5 blocked with `phone-tel`; `Intel:`, `Hotel:`, `Tel: on request` pass |
| AC5 | MET | Anchored `NS_ATTR`/`NS_STRIP` `:35-37`; the 3 lookalike URLs are blocked; `xmlns`, `xmlns:xlink`, sitemap `urlset`, real `favicon.svg` pass |
| AC6 | MET | `:177` requires `application/ld\+json` followed by quote, space, `>` or end; `ld+jsonp`, `ld+json-x` (quoted and unquoted) blocked; 3 valid forms pass |
| AC7 | MET | `:153-162` on the flattened file; `<style>`, `<STYLE media>`, split tag blocked; `&lt;style&gt;`, `lifestyle`, `data-style`, stylesheet link pass |
| AC8 | MET | `:204-213` tag-aware with quoted values removed first; 4 blocked incl. multi-line tag; prose with `on … =` passes |
| AC9 | MET | `:214` (also `xlink:href`); both blocked; `JavaScript: ES modules` prose passes |
| AC10 | MET | Real tree PASS; `calc(100% + 2rem)`, `nth-child(2n+1)`, `50+ teams`, `8+ years`, ISO `<time>`, evidence comment all pass |
| AC11 | MET | `SVG_BLANK` `:61` applied to the plus-less patterns only; `<path d="M374 99 000 000z">` and `viewBox` pass |
| AC12 | MET | P4-34 cases re-run: `+374 99 000000`, `00374-99-000-000`, `+1 (555) 010-0000`, `style=`, inline `<script>`, CSS `url(http://…)` still blocked with the same check names |
| AC13 | MET (PR text pending) | No 7+ digit run in the script; patterns only. Fixture table must go in the PR description (68/68 per `task-log.md:58`) |
| AC14 | MET | Only bash, git, grep, sed, tr, find (`printf` is a builtin); `checks.yml` unchanged |

### Assessment of the PM decision (http check limited to browser-loaded types)
**Sound, with one tightening.** The `insecure-http` check exists to stop mixed content and insecure subresource loads that CSP `upgrade-insecure-requests` would hide or break. A plain-text file never makes the browser fetch anything, so `http://scripts.sil.org/OFL` in `OFL.txt` is not a risk. Editing a license text to satisfy a linter would be worse, because OFL redistribution expects the text unchanged. The phone checks still scan `.txt` (verified: `099 000 000` in a `.txt` is blocked), so the privacy guarantee is not weakened. The task log records the decision (`task-log.md:57`).

The weakness is how it is done: `WEB_FILES` (`pr-checks.sh:81`) is an **allow-list**, so it fails open. Any browser-loaded type not on the list skips the check (verified: `http://` in `a.jsonld` and `a.xhtml` passes).

Findings:
- [minor] F-37.1: Flip the exemption to a deny-list. Either exempt `\.txt$` only, or better, exempt only the exact path `site/assets/fonts/OFL.txt`, so every other file stays covered whatever its extension. Also update P4-37 AC5 or add a note in the spec, because the AC text says only `xmlns` URIs are exempt and the `.txt` exemption is a recorded scope change.
- [minor] F-37.2: Stale message at `pr-checks.sh:115`: "checks 2-8 skipped". The sections are numbered 2-6. Required fix: "checks 2-6".
- [minor] F-37.3: The style, script and handler checks (`:159`, `:183`, `:219`) use `-name '*.html'` only, so `.htm`/`.xhtml` files are not scanned. This was already the case in P4-34 and the architecture says `*.html`. Fix it together with F-37.1, or record it as accepted.
