# P4-37: PR guard hardening (phone formats, anchored exemptions, style/handler checks)
- Phase/Epic: 4 Build / E5 CI/CD | Priority (MoSCoW): Must | Estimate (S/M/L): S | Depends on: P4-34 | Status: TODO
- Sprint: Sprint 1, wave 1b
- Origin: wave 1a reviews: `docs/security-reviews/wave-1a.md` F1, F2, F3; `docs/reviews/wave-1a.md` P4-34 minors (namespace anchor, `ld+json` prefix); `docs/qa/wave-1a.md` O3 (`tel:` false positive)

## User story
As Nvard, I want the PR guard to catch phone numbers in every common format and to stop the remaining CSP-breaking patterns, without failing on normal site content, so that no agent can leak my number or add inline code before contact details land in `site/` in Sprint 2.

## Acceptance criteria
All test cases below are **fake fixtures**. They are made only of the digits 0 and 9 and are created in throwaway git repos in the scratchpad, never in this repo. "Blocked" means `pr-checks.sh` exits 1 and names the check. "Allowed" means exit 0, unless another check fails.

**Phone formats (F1)**
- AC1 Given `site/index.html` contains an Armenian local-format number with a leading 0 (9 digits, first three together), When checks run, Then the job fails with `phone-am-national`. Blocked: `099 000 000`, `099-00-00-00`, `(099) 000000`, `099000000`. Allowed: the ISO date `<time datetime="2026-12-19">`, `2016-2024`, `2016 – 2024`, `0.75rem`, `#0B0D12`, `opacity: 0.9`.
- AC2 Given `site/` contains `374` followed by an 8-digit subscriber number with no `+` or `00` (spaces, dots, dashes or parentheses allowed between groups), When checks run, Then the job fails with `phone-am`. Blocked: `374 99 000 000`, `374-99-000000`, `(374) 99 000 000`, `37499000000`. Allowed: `width: 374px`, `1374`, `3.74`, `374 teams`.
- AC3 Given a phone number disguised with simple obfuscation, When checks run, Then the job fails with a phone check. Blocked: `&#43;374 99 000 000`, `&#x2B;374 99 000 000`, `&plus;374 99 000 000`, fullwidth `＋374 99 000 000`, and `099 000 000` with zero-width characters (U+200B, U+200C, U+200D, U+2060, U+FEFF) between the digits. Allowed: `&#43;` on its own with no digits after it (e.g. `A &#43; B`).
- AC4 Given a `tel:` used as a URL scheme, When checks run, Then the job fails with `phone-tel`. Blocked: `href="tel:+99000000"`, `href='tel:099000000'`, `href=tel:0`, `href="tel:"`, `TEL:+99 000 000` in text. Allowed: `<p>Intel: chips</p>`, `<p>Hotel: lobby</p>`, `<p>Tel: on request</p>` (no digit or `+` after it).

**Anchored exemptions (F2, code-review minors)**
- AC5 Given `site/` contains `http://`, When checks run, Then only an exact XML namespace URI inside an `xmlns` or `xmlns:<prefix>` attribute, followed directly by the closing quote, is exempt. Blocked: `<img src="http://www.w3.org/2000/svg.example/x.png">`, `<a href="http://www.w3.org/2000/svg/../../evil">`, `<a href="http://www.w3.org/2000/svg">`. Allowed: `<svg xmlns="http://www.w3.org/2000/svg">`, `xmlns:xlink='http://www.w3.org/1999/xlink'`, `<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">`, and the real `site/assets/img/favicon.svg`.
- AC6 Given an inline `<script>` without `src`, When checks run, Then it is exempt only if its `type` is exactly `application/ld+json` (followed by a closing quote, whitespace or `>`). Blocked: `<script type="application/ld+jsonp">`, `<script type="application/ld+json-x">`, `<script type=application/ld+jsonp>`. Allowed: `<script type="application/ld+json">`, `<script type='application/ld+json'>`, `<script type=application/ld+json>`.

**Inline style blocks and handlers (F3)**
- AC7 Given any `site/**/*.html` contains a `<style>` element, When checks run, Then the job fails with `inline-style-block`. Blocked: `<style>`, `<STYLE media="print">`, a `<style` opening tag split across lines. Allowed: `<p>&lt;style&gt; is not used</p>`, `class="lifestyle"`, `data-style="x"`, `<link rel="stylesheet" href="assets/css/base.css">`.
- AC8 Given any `site/**/*.html` contains an inline event-handler attribute inside a tag, When checks run, Then the job fails with `inline-handler`. Blocked: `<a onclick="x()">`, `<img src="a.png" ONERROR=x()>`, `<body onload = "x()">`, a handler on the second line of a multi-line tag. Allowed: `data-on="x"`, `<button data-action="open">`, prose outside tags such as `<p>Focus on outcomes = results</p>` and `<p>Status: ongoing = active</p>`.
- AC9 Given an `href`, `src`, `action` or `formaction` value that starts with `javascript:`, When checks run, Then the job fails with `javascript-url`. Blocked: `<a href="javascript:void(0)">`, `<a href=" JavaScript:x">`. Allowed: `<li>JavaScript: ES modules</li>` (prose, e.g. in the Skills section).

**No false positives, no regressions**
- AC10 Given the real `site/` tree on the branch (including CSS such as `calc(100% + 2rem)`, `nth-child(2n+1)`, `50+ teams`, `8+ years`, ISO dates in `<time datetime="…">`, and `<!-- evidence: E0, E1, E32, E33 -->` comments), When checks run, Then the job passes. A fixture containing each of those strings also passes.
- AC11 Given inline SVG geometry in HTML (`d`, `points`, `viewBox`, `transform` values), When checks run, Then the plus-less phone patterns (AC1, AC2) do not flag it. Allowed: `<path d="M374 99 000 000z">`, `viewBox="0 0 24 24"`.
- AC12 Given the existing P4-34 fixtures (QA wave 1a matrix N1–N10 and P1–P4: tracked `private/` file, `tel:` link, `+374 99 000000`, `00374-99-000-000`, `+1 (555) 010-0000`, `style="…"`, inline `<script>`, multi-line inline module, `http://` in HTML and in CSS `url()`, `ld+json` plus `src` scripts, no `site/`, `data-style`, "2016-2024, 50+ teams, 8+ years"), When checks run, Then each gives the same result as before.
- AC13 Given `pr-checks.sh`, When grepped, Then it contains no run of 7 or more consecutive digits and no real phone number in any form (patterns only, as in P4-34 AC8). The PR description lists every fixture with its exit code and check name.
- AC14 Given the workflow, When inspected, Then it still uses only bash, git, grep, sed, tr and find (no npm, no new actions), and `.github/workflows/checks.yml` is unchanged.

## Content sources
None. Never write, copy or derive the real phone number, in code, fixtures, comments or the PR. Use only the 0/9 fake numbers above.

## Out of scope
- Scanning `docs/` or all tracked files for phone patterns (security F4, info); raise separately if wanted.
- `CODEOWNERS` for `.github/` (F4); belongs with P4-35 branch protection.
- Scanning text chunks inside binary files (F4).
- Fullwidth digits and other heavy obfuscation (homoglyph digits, base64, images of text).
- Running the checks on real GitHub test branches (P4-34 AC7, RAID dependency on the remote).
- Architecture §2 / §9.1 text updates (Solution Architect follow-up).

## Notes for Coding Agent
- Owner: CI/CD Integration Agent. Modify `.github/scripts/pr-checks.sh` only. Refs: architecture.md §9.1, §10.3 (CSP); ADR 0003.
- Normalise before the phone checks, per line so line numbers survive: decode `&#43;`, `&#x2b;`/`&#x2B;`, `&plus;` and fullwidth `＋` to `+`; delete zero-width characters (match their UTF-8 bytes with `LC_ALL=C` sed). Then run all phone patterns on the normalised text.
- Suggested patterns (tune against the ACs, not the other way round):
  - national: `(^|[^0-9.#])0[1-9][0-9]([ .()-]*[0-9]){6}([^0-9]|$)` (security F1)
  - plus-less 374: `(^|[^0-9.#+])\(?374\)?[ .()-]*[0-9]{2}[ .()-]*[0-9]{3}[ .()-]*[0-9]{3}([^0-9]|$)`
  - tel scheme: `(^|[^A-Za-z0-9])tel:[[:space:]]*[+0-9(]` or `(href|src)[[:space:]]*=[[:space:]]*["']?[[:space:]]*tel:` (case-insensitive)
  - For AC11, blank the values of `d=`, `points=`, `viewBox=` and `transform=` before the AC1/AC2 patterns only.
- Namespace exemption: replace the free-floating `sed s#NS##g` with an anchored form such as `xmlns(:[A-Za-z]+)?[[:space:]]*=[[:space:]]*(["'])(NS_LIST)\2`.
- `ld+json`: require `application/ld\+json(["'[:space:]>]|$)` in the tag.
- AC7/AC8/AC9: reuse the check-4 approach (flatten newlines, extract tags with `grep -oiE '<[a-z][^>]*>'`) so handlers are only matched inside tags. Handler pattern inside a tag: `[[:space:]]on[a-z]+[[:space:]]*=`. Style block: `<style([[:space:]>]|$)` on the flattened file.
- Keep one `fail` name per check (`phone-am-national`, `phone-am`, `phone-tel`, `phone-intl`, `inline-style-block`, `inline-handler`, `javascript-url`, plus the existing ones) so reviewers can map fixtures to ACs.
- Branch: `fix/P4-37-guard-hardening`. Any diff under `.github/` is security-relevant: the Security Reviewer must re-run the F1–F3 fixtures.
