# Security Review: Wave 3a

| Field | Value |
|---|---|
| Wave | 3a |
| Branch | `feature/wave-3a` (from `main` 4c1222b), changes uncommitted |
| Reviewer | Security Reviewer agent |
| Date | 2026-12-22 |
| Scope | `site/index.html` (head OG/Twitter tags, region header, slot:scroll-progress, region expertise, region ai, #how-built header), `site/assets/css/{layout,components,motion}.css`, `site/assets/js/modules/{nav,active-section,reveal,relay,copy-email}.js`, new `site/assets/img/og-image.png`, new `design/og-image.svg` and `design/og/` (`README.md`, `gen.py`, `png.py`, `quant.py`, `outline.c`), PM doc changes (backlog amendments, new `P4-41-ai-tools.md`, `raid-log.md`, `task-log.md`), `.github/scripts/pr-checks.sh` (run, unchanged in this wave) |

## Verdict per task

| Task | Verdict | Notes |
|---|---|---|
| P4-21 Mobile menu | **PASS** | `nav.js` changes state only through `hidden`, `classList` and `setAttribute` with fixed values. No sinks. The Contact link moved out of the `ul` but is still a same-page anchor. |
| P4-22 Active nav | **PASS** | `active-section.js` reads `href` values from static markup and sets or removes `aria-current="true"`. No sinks. |
| P4-23 Scroll reveal | **PASS** | `reveal.js` changes classes only. `data-reveal` on the #how-built header is a static attribute. Content stays visible without JS (classes are added only by JS). |
| P4-24 Relay animation | **PASS** | `relay.js` passes `location.hash` only to `getElementById` (not a selector, not HTML), so it cannot inject anything. `dataset.relay` is set only to the fixed strings `idle`, `run` and `done`. |
| P4-25 Copy email | **PASS** | Clipboard API used safely (details in check 3). The address comes from static markup and must match the `mailto:` href. Status text is set with `textContent` only. |
| P4-26 Scroll progress | **PASS** | Static `<div class="scroll-progress" aria-hidden="true">` plus CSS. The new CSS has no `url()`, `@import` or external origin. The +446 B budget figure is not a security matter. Nvard accepted it on 2026-12-22 (PM note). |
| P4-29 OG image | **PASS** | No private data in the SVG, the PNG (IHDR/PLTE/IDAT/IEND only, no text or metadata chunks) or the generator. All five meta URLs use https on the site's own origin and match architecture §10. One low finding (F1) and two informational notes. |
| P4-41 AI tools | **PASS** | Eight plain-text tool names (`li`) with evidence comments citing E34. Each item is a name only, with no links, logos or new origins. Wording is pending Nvard at the Sprint 3 review. That is not a security issue. |

## Checklist

| # | Check | Result | Evidence |
|---|---|---|---|
| 1 | Secrets | PASS | The diff and the new files have no key, token, secret, password or credential patterns. The generator uses no network or API. |
| 2 | Personal data | PASS | I took the private phone number from `private/cv-evidence.md` and searched for it without printing it: the full subscriber digits, the 2-3-3 and 2-2-2-2 groupings and the last 4 digits alone. I searched the whole working tree (except `.git/` and `private/`), including `design/og-image.svg` path data, the generator scripts, the README and the doc changes. **0 matches.** `strings` on `og-image.png` also found no match. The PR-guard phone patterns (+374/00374, international, national, `tel:`) run over `design/` and the new P4-41 spec also found nothing. The only contact detail is the email `baghdasaryan.nvard@gmail.com`, which is approved in `docs/product-brief.md` (Contact table). It was already on `main`. The OG card shows only the name, the headline A1, the site address and the monogram. The README states the rule "Never add an email, a phone number or new claims". |
| 2a | Local paths / usernames | PASS | `grep` for `/Users`, `/home/`, the local username, `/private/tmp`, `scratchpad` and Windows paths across `design/`, `site/`, `.github/` and the P4-41 spec: **0 matches**. `gen.py` builds paths from `__file__` and uses `tempfile.mkdtemp`. The README uses `$PWD`, `mktemp -d` and the generic `/Applications/Google Chrome.app` install path. The SVG `<title>` and comments hold only the name, the headline, token notes and evidence IDs (E0, E33). The macOS `com.apple.provenance` xattr on the new files is not stored by git. |
| 3 | XSS / DOM safety | PASS | No `innerHTML`, `outerHTML`, `insertAdjacentHTML`, `document.write`, `eval`, `new Function` or string `setTimeout` anywhere in `site/assets/js`. All five modules write the DOM only through `textContent`, `classList`, `hidden`, `setAttribute` and `dataset`, always with fixed values. **copy-email.js:** the button is revealed only when `window.isSecureContext` is true and `navigator.clipboard.writeText` is a function. Otherwise it stays `hidden`. `writeText` runs only inside a click handler (a user gesture), and a synchronous throw or a rejection shows "Copy failed". The copied value is the link's visible text, accepted only if it equals the `mailto:` href address before `?`, so altered markup cannot get an arbitrary string copied. The module only writes to the clipboard and never reads it (no `readText`), so no clipboard data is read. Status messages are constants set through `textContent`. |
| 3a | CSP compliance | PASS | No inline handlers, inline `<script>` (only the existing `application/ld+json`), `style=` attributes or `<style>` blocks. The modules set no inline styles. CSS-driven motion fits `style-src 'self'`. `main.js` still imports the same 5 modules (they were stubs before), so no new script origins or requests. |
| 4 | Third-party resources | PASS | No new origins in the HTML, CSS or JS. No `target="_blank"` anywhere in `site/` (0 occurrences), so `noopener` does not apply. The generator runs locally only: `clang`/CoreText, standard-library Python and a local Chrome. No downloads. |
| 5 | Headers and meta | PASS | The CSP meta (`default-src 'none'; script-src 'self'; style-src 'self'; font-src 'self'; img-src 'self'; base-uri 'none'; form-action 'none'; object-src 'none'; upgrade-insecure-requests`) and `referrer` = `strict-origin-when-cross-origin` are unchanged. **OG/Twitter meta:** `og:image` and `twitter:image` = `https://nvardbaghdasaryan.github.io/assets/img/og-image.png`, the value specified in architecture.md §10 (line 645). It is https on the same origin as `og:url` and `canonical`, and it maps to the new file `site/assets/img/og-image.png`. `og:image:width`/`height` = 1200/630 match the PNG IHDR. `og:image:alt` is plain text with `&amp;` escaped. No query strings or tracking parameters. The page does not load these URLs itself, so the CSP does not affect them. |
| 6 | Repository hygiene | PASS | `.gitignore` covers `private/`, `.env`, `.env.*` and `.DS_Store`. The `.DS_Store` files in `site/`, `site/assets/`, `docs/` and the root show as ignored. No `__pycache__`, `.pyc` or `.env` files in `design/`. The untracked files to be added are `design/` (6 files), `site/assets/img/og-image.png` and `docs/backlog/P4-41-ai-tools.md`, and all are fine to commit. Nothing is staged (`git diff --cached` is empty). No tracked paths under `private/`. |
| 7 | `pr-checks.sh` | PASS | `.github/scripts/pr-checks.sh` is unchanged in this wave (last changed in P4-38). Run on the working tree: all 6 sections OK, `RESULT: PASS`, exit 0. |

## Findings

### F1 (low, not blocking): `outline.c` writes glyphs into fixed 512-entry arrays without a bounds check
`CGGlyph g[512]; CGPoint p[512]; CTRunGetGlyphs(run, CFRangeMake(0,n), g);` overflows the stack if one glyph run has more than 512 glyphs. The tool is a local design-time generator. `gen.py` calls it with fixed strings of 30 characters or fewer, and it never ships to the site or runs in CI, so it cannot be exploited in practice. Optional hardening when the file is next touched: clamp `n` to 512 (or allocate `n` entries) and check `argc >= 8` before reading `argv`.

### F2 (informational): the PR guard does not scan `design/`
`pr-checks.sh` scans `site/` only (plus the `private/` tracking check). `design/og-image.svg` and the generator are outside its scope, so a future edit to the card source would not be phone-checked in CI. I scanned them by hand for this wave and found nothing. P4-30 or a later guard task could add `design/` to the phone scans, using `SVG_BLANK` for path data. No action needed for wave 3a.

### F3 (informational): the generator README names a Chrome command line
The README runs local headless Chrome with a throwaway `--user-data-dir` in `mktemp -d` and a `file://$PWD/...` URL. No real profile, no network target and no personal path, so it is safe to publish.

### Doc changes (public at release)
The backlog amendments, the P4-41 spec, the RAID entries (R30, I3, I4) and the task-log lines contain only process data: acceptance-criteria wording, byte budgets, browser-behaviour notes and decisions by Nvard (first name only, already public). There is no phone number, no quoted `private/` content beyond the evidence-ID label E34 (as for earlier IDs) and no local paths. The task-log note "no absolute paths or personal data" for P4-29 is confirmed by this review.

## Result
P4-21, P4-22, P4-23, P4-24, P4-25, P4-26, P4-29, P4-41: **PASS**. There are no critical, high or medium findings. Wave 3a is cleared on the security gate.
