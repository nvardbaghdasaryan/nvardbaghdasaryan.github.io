# Security Review: Wave 1d

- Branch: `feature/wave-1d` (uncommitted working tree, compared with `git diff main`)
- Reviewer: Security Reviewer agent
- Date: 2026-12-20
- Tasks: P4-07 (header and nav: `index.html` region `header`, `layout.css` block `header-nav`, `components.css` block `nav-toggle`), P4-08 (footer: `index.html` region `footer`, `layout.css` block `footer`)
- Inputs: `docs/backlog/P4-07-site-header-nav.md`, `docs/backlog/P4-08-footer.md`; `docs/product-brief.md` §8 (D1, D2); `docs/architecture.md` §9.3, §10.3; ADR 0006; RAID D5, R4

## Verdicts

| Task | Verdict | Notes |
|------|---------|-------|
| P4-07 | **PASS** | Only same-page fragment links (`#top`, `#about` … `#contact`). The inline SVG icon is a single `<path>` with presentation attributes. It has no script, no `foreignObject`, no `use`/`image`/`xlink:href` and no external references. It is `aria-hidden` and `focusable="false"`. No new CSS `url()`, `@import` or other origins. No personal data. |
| P4-08 | **PASS** | Only approved contacts (brief §8): LinkedIn, GitHub and the email address. No phone and no `tel:`. Both external links use https and open in the same tab (§10.3). The mailto has only the approved `?subject=Portfolio%20inquiry` (ADR 0006). One low finding about the GitHub username, which only exists after the rename (SEC-1d-01). |

No critical or high findings.

## Checklist

| # | Item | Result | Evidence |
|---|------|--------|----------|
| 1 | Secrets | PASS | The diff (`site/index.html`, `layout.css`, `components.css`, `docs/raid-log.md`, `docs/task-log.md`) has no keys, tokens or credentials. |
| 2 | Personal data | PASS | **Private number:** I searched for its last 8 digits, with up to 3 separator characters allowed between digits, and for its last 6 digits. I searched every tracked file in its working-tree version (the only changes are modified tracked files, and `git ls-files -o --exclude-standard` is empty) and the whole `git log --all -p`. 0 hits in both. **`tel:`** appears nowhere in `site/`. **Contacts:** the email in the footer mailto is the brief §8 address. Showing it publicly is approved (architecture G6, ADR 0006). The LinkedIn URL matches brief §8 exactly. The GitHub URL matches brief §8 / D2 and architecture §9.3. `nanchik` appears nowhere in `site/` (P4-08 AC4). **`private/`:** `git ls-files private` is empty. No `private/` path appears anywhere in history. Nothing is staged. |
| 3 | XSS / DOM safety | PASS | No inline event handlers. No `style=` attributes or `<style>` elements. No inline scripts. No `javascript:` URLs. No `innerHTML`, `eval` or `document.write`. This wave adds no JS. The SVG `fill`/`stroke` presentation attributes are not style attributes, so `style-src 'self'` does not apply to them. |
| 4 | Third-party resources / link policy | PASS | The only external origins are hyperlinks to `https://www.linkedin.com/...` and `https://github.com/...`. No resources load from them. No `target="_blank"` anywhere in `index.html`, as §10.3 requires (same tab), so `noopener` is not needed. Both external links use https. The mailto is well formed and has only `subject=Portfolio%20inquiry`: no `cc`, `bcc` or `body`, and no extra recipients. |
| 5 | Headers and meta | PASS | The CSP meta and `referrer` meta are unchanged and match §10.3 / §10.1. Nothing new needs a CSP change: the SVG is inline markup with no fetch, the CSS has no new `url()`, and the links are navigations, which `default-src` does not govern. |
| 6 | Repository hygiene | PASS | `git check-ignore -v` confirms that `.gitignore` covers `private/`, `.env` and `.DS_Store`. `git status` shows only the 5 expected modified files. `git diff --cached` is empty. |
| 7 | Guard on the real tree | PASS | `bash .github/scripts/pr-checks.sh .` printed `RESULT: PASS` with exit 0 (all 6 checks OK). |

## Findings

### SEC-1d-01 (low): GitHub link points to a username Nvard does not own yet (P4-08)

The footer links to `https://github.com/nvardbaghdasaryan`. This is deliberate (brief D2, architecture §9.3, RAID D5). Today the account is still named `nanchik`, so until the rename that URL points to whoever holds the name `nvardbaghdasaryan`. I did not check availability, so the account's details are not sent to an outside service.

**Risks**
1. **Forward squat:** someone registers `nvardbaghdasaryan` before Nvard renames. Then the rename fails, and so do the planned Pages origin `nvardbaghdasaryan.github.io`, the canonical/OG/JSON-LD URLs and the footer link. If the site went live anyway, a recruiter would land on an account someone else controls, which allows impersonation.
2. **Reverse squat:** after the rename, GitHub releases `nanchik`. Anyone can then register it and take over the old `github.com/nanchik` links still on her CV, LinkedIn or earlier applications (brief R4).

**Why low:** the site is not public yet. The rename is a dependency that must be done before Release (DEP-2 / D5), and P4-36 plus the §9.3 release search already gate it. Nothing exposes the link to visitors until then.

**Mitigation (recommended)**
- Nvard checks now that `github.com/nvardbaghdasaryan` returns 404 (the name is free), and does the rename as early as possible instead of waiting until just before Release. This closes the squat window.
- If she cannot rename yet, she can hold the name with a free placeholder account and remove it right before the rename. Only do this if GitHub's terms allow it for her case. Otherwise, renaming early is the simpler fix.
- After the rename, she can optionally register a new free account named `nanchik` with a profile README that points to the new account, so the old links cannot be taken over. She should also update the GitHub link on her CV and LinkedIn the same day.
- Add a Release gate step (P4-36 / CI/CD agent): confirm that `https://github.com/nvardbaghdasaryan` is Nvard's own account (it has the portfolio repo) before the site goes live. If the rename has not happened, block Release.
- PM: add the squat risk to RAID next to R4 / D5.

### Observations (no action required)
- **O1:** The footer has an HTML source comment (`<!-- source: brief §8 ... evidence: E30 -->`) that anyone can see with view-source. It holds no private data, only document references and an evidence ID. This is acceptable. The PM may want to remove traceability comments at release to keep the published source clean, but that is optional.
- **O2:** The `hidden` attribute on `.nav-toggle` and the `data-js` hooks prepare for P4-21. No JS is added in this wave. P4-21's security review must confirm that the toggle script uses `classList`/`setAttribute` only, with no `innerHTML`.
