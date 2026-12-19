# Code Review: wave-1a (P4-01, P4-28, P4-34)

Reviewer: Code Reviewer agent | Date: 2026-12-19 | Branch: `feature/wave-1a` (uncommitted working tree)
Inputs: `CLAUDE.md` (incl. "Review granularity"), `docs/architecture.md` §2, §3, §4.8, §5, §8, §9, §10, task specs in `docs/backlog/`, `private/cv-evidence.md` (E0, E1, E32, E33).

**Overall wave verdict: PASS** (no blocker or major findings; minors listed per task)

| Task | Verdict |
|---|---|
| P4-01 Document shell | PASS |
| P4-28 Favicon set | PASS |
| P4-34 PR guard workflow | PASS |

Reviewer verification performed:
- Served `site/` with `python3 -m http.server` and loaded it in headless Chrome: every request 200 (index, 6 CSS, `/favicon.ico`), zero console messages, zero CSP violations.
- Ran `.github/scripts/pr-checks.sh` on the real tree (PASS) and on 15 scratch fixtures (results under P4-34).
- Confirmed `actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1` equals tag `v7.0.1` with `git ls-remote`.
- Measured the meta description: 151 characters, and it matches the AC8 string exactly.
- Extracted the PNG from the ICO and viewed it at 32 px and at 16 px, then viewed the 180 px PNG.

---

## P4-01: Document shell, `site/` scaffold and ownership regions
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `site/index.html`, `site/assets/{css,js/modules,fonts,img}` with `.gitkeep` in modules/fonts/img. Other new paths outside `site/` belong to P4-28/P4-34 |
| AC2 | MET | `site/index.html:2` `lang="en"`; head order at lines 4-13, 17-22 is charset, viewport, CSP (character-for-character match with §10.3), referrer, title, description, canonical, color-scheme, theme-color, then six stylesheets in §5.1 order. No `@import` |
| AC3 | MET | Slots at `index.html:15` (before CSS), `:24`, `:26`, `:28` (last). The AC says "three" but lists four; all four are present in §10.1 order |
| AC4 | MET | Skip link `:31` is the first focusable element; `header.site-header` `:34`; `main#main` `:38` with 9 sections in §3.1 id order (`:41`-`:132`); `footer.site-footer` `:145` |
| AC5 | MET | Every region is wrapped in `<!-- region:<name> (P4-xx) -->`/`<!-- /region:<name> -->` with the owners from Notes; nested `region:stats (P4-18)` at `:124` after the relay placeholder `:122`; one blank line between regions |
| AC6 | MET | Non-hero sections follow the §3.3 shell (e.g. `:49`-`:56`), with section numbers 01-08 per §3.1. One `h1` (`:43`) containing "Nvard Baghdasaryan", then only h2s, so no level is skipped |
| AC7 | MET | All six CSS files have a header comment and the empty owner blocks from Notes (`tokens.css:7`, `base.css:7`, `layout.css:7-17`, `components.css:7-53`, `sections.css:7-41`, `motion.css:7-25`) |
| AC8 | MET | `index.html:9` matches the AC string exactly; evidence comment at `:10`. The string is 151 characters, not 150: the "(150 chars)" note in the spec is a miscount, and 151 is within the §10.1 limit of 155. No finding |
| AC9 | PARTIAL | Reviewer confirmed zero console errors and zero CSP violations in headless Chrome. The W3C Nu validator was **not** run. A manual check found no conformance problems (valid doctype, charset first, empty `header`/`footer` allowed, `tabindex="-1"` on `main` allowed, unique ids) |
| AC10 | MET | No JS exists yet; the labels and headings are static HTML. The skip link is the first focusable element. `main tabindex="-1"` (`:38`) makes focus move to `main` reliably in every browser |

Content integrity: the description cites E0 (TPM, 8+ years, Yerevan; "8+ years" confirmed by Nvard at D8), E1/E0 (Microsoft Bing initiatives), E32 ("AI agents I build": built by Nvard) and E33 (the "Applied AI Solution Builder" descriptor). Nothing in it is inflated or goes past the ownership boundaries. **OK.**

Additions the AC did not ask for: `main tabindex="-1"`, hero `aria-labelledby="top-title"` and `h1#top-title`. These match §3.4 ("Sections use `aria-labelledby`") and the AC10 focus requirement. Accepted.

Findings:
- [minor] AC9: the W3C Nu validator has not been run. `site/index.html`. Required fix: the QA & Accessibility gate runs the Nu validator for this wave (vnu.jar locally, or the online checker with Nvard's OK) and records the result in `docs/qa/wave-1a.md`. If it reports any error, P4-01 reopens.
- [minor] Spec hygiene, no code change: P4-01 AC3 says "three" slots and AC8 says "150 chars". The BA should correct the backlog text to "four" and "151" so later reviewers are not misled.

---

## P4-28: Favicon set from the NB monogram
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `site/assets/img/favicon.svg`: `viewBox="0 0 32 32"`, `rect rx="7" fill="#0B0D12"`, N and B drawn as one `<path>` (no `<text>`) with `stroke="#9D8CFF" stroke-width="3.5"`, a `#4FD8EB` circle at (26.5, 5.5). No scripts, no external references (the `xmlns` is a namespace name, not a fetch) |
| AC2 | MET | `site/favicon.ico`: one 32×32 PNG-in-ICO entry (`file` and `sips` agree); visually matches the SVG |
| AC3 | MET | `apple-touch-icon.png`: 180×180, RGB colour type, `hasAlpha: no`; bg fill; visually matches |
| AC4 | MET | 389 + 557 + 2,688 = 3,634 B ≈ 3.5 KB ≤ 10 KB |
| AC5 | MET | 16 px downscale viewed: "N" and "B" stay distinct, and the B's bowls are readable |

Export method: `tools/raster.py` (stdlib Python, supersampled analytic rasteriser). The spec's fallback path was "stop and ask the PM". The PM accepted the script after the fact by closing RAID R17. No npm and no build step are involved: it is a one-off generator that is not part of the deployment.

Findings:
- [minor] Scope and placement: `tools/raster.py` is a 4th file, but the Notes say "Create the 3 files only". The `tools/` folder is also not in the architecture §2 tree. Required fix: the Solution Architect adds `tools/` (not deployed) to §2, or the file is removed before merge. Either way the PR description records the export method, as the Notes require.
- [minor] Drift risk: `tools/raster.py:5-11` copies the SVG geometry by hand ("mirrors favicon.svg exactly"). If `favicon.svg` changes, the ICO/PNG will silently diverge. Required fix: add a one-line comment to `favicon.svg`'s PR or to the script's docstring saying the two must be updated together, and that the script must be re-run after any SVG change. No code change is needed for this wave.
- [info] The ICO has transparent corners outside the rounded square. AC2 does not forbid this, and it looks right on both light and dark tab strips.

---

## P4-34: PR guard workflow (`checks.yml`)
Verdict: **PASS**

| AC | Status | Evidence |
|---|---|---|
| AC1 | MET | `.github/workflows/checks.yml:6-8` `pull_request` → `main`; `:10-11` `permissions: contents: read`; shell only; `:24` checkout pinned by full SHA `# v7.0.1` (verified against the upstream tag); `persist-credentials: false` |
| AC2 | MET | `.github/scripts/pr-checks.sh:43-54` uses `git ls-files` on `private/` and `**/private/**`. Fixture with a tracked `private/a.md` gives exit 1 with `private-files` |
| AC3 | MET | `pr-checks.sh:65-81`: `tel:`, `(+|00)374` plus a digit, and a generic international pattern. Fixtures `tel:`, `+374 …`, `00374-…` and `+1 (555) …` all fail |
| AC4 | MET | `:84-91` style attribute; `:94-115` handles opening tags that span several lines, with `src`/`ld+json` exemptions. Fixtures for inline style, a multi-line inline module and `data-src` without `src` all fail. `ld+json` and `src` scripts pass |
| AC5 | MET (with an accepted, narrow deviation) | `:118-127`. `http://` fails in HTML and in CSS (fixtures). The exemption is limited to 5 exact XML namespace URIs (`:33`). See the decision below |
| AC6 | MET | `:57-59` skips checks 2-5 when there is no `site/`. Fixtures for an empty tree and the clean real tree both give exit 0 |
| AC7 | PARTIAL | No GitHub remote exists yet (CLAUDE.md: local `--no-ff` merges until the remote exists), so there are no Actions run logs. The reviewer reproduced 15 local fixtures (12 bad cases fail, 3 clean cases pass) |
| AC8 | MET | `grep` for the digits of the private number in `.github/`, `site/` and `tools/` finds 0 matches. Only patterns are present |

**Decision on the namespace exemption (AC5 / §9.1 (4)): ACCEPTABLE.** XML namespace URIs are identifiers that are never fetched, and the SVG namespace must be exactly `http://www.w3.org/2000/svg`. Without the exemption, a literal AC5 check would fail on `favicon.svg`, which P4-28 AC1 requires. The two ACs cannot both be met literally. The exemption covers five exact strings and does not exempt whole domains, and `upgrade-insecure-requests` in the CSP removes any runtime mixed-content risk. The architecture text still has to be brought in line (finding below).

Findings:
- [minor] Architecture drift: §9.1 check (4) reads "fail if `site/` references `http://`" with no exemption. Required fix: the Solution Architect amends §9.1 (and ADR 0003 if needed) to name the XML-namespace exemption, so the guard and the spec agree.
- [minor] Exemption is matched anywhere on a line, not only in `xmlns` attributes: `pr-checks.sh:120` removes the namespace prefix wherever it appears. A reviewer fixture `<a href="http://www.w3.org/2000/svg/../../evil">` **passed**. The risk is low (the host is w3.org, and the CSP upgrades requests), but the fix is easy: anchor the exemption to `xmlns(:[a-z]+)?=["']` before the URI and require the closing quote after it.
- [minor] The `ld+json` exemption matches a prefix: `pr-checks.sh:104`. A fixture `<script type="application/ld+jsonp">alert(1)</script>` **passed**. At runtime the CSP (`script-src 'self'`) would still block it, but the guard should be exact. Fix: require a closing quote, whitespace or `>` after `ld\+json`.
- [minor] Extra file: `.github/scripts/pr-checks.sh` goes beyond the Notes' "Create `.github/workflows/checks.yml` only". Splitting the logic into a script so it can run locally is a reasonable choice, and the checks are shell only. Required fix: add `.github/scripts/` to the architecture §2 tree.
- [minor] AC7 evidence on GitHub is outstanding. Required fix: the PM records a RAID dependency. When the remote exists (before or as part of P4-35 branch protection), the CI/CD Integration Agent pushes one bad branch per check and one clean branch, links the run logs in the PR or `docs/task-log.md`, and then deletes the test branches. Until then, the local fixture evidence above stands in.

---

## Summary of required follow-ups (none block this wave)
1. QA gate: run the Nu validator on `site/index.html` (P4-01 AC9).
2. Solution Architect: amend architecture §2 (`tools/`, `.github/scripts/`) and §9.1 (namespace exemption).
3. Coding Agent (can be done in a later fix or a P4-35 PR): anchor the namespace exemption to `xmlns` attributes and make the `ld+json` match exact.
4. PM: add a RAID dependency for the GitHub-run evidence (P4-34 AC7). BA: fix the "three slots" and "150 chars" wording in P4-01.
