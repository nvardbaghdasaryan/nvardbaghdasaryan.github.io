# Code Review: wave-2a

Branch: `feature/wave-2a` (uncommitted working tree vs `main`, `git diff main`). Date: 2026-12-21. Reviewer: Code Reviewer agent.
Specs: `docs/backlog/P4-09` … `P4-14`; architecture amendments A1–A7, §3.3, §4.3, §4.8, §4.9, §4.10, §5.1, §5.2, §7, §8.2, §11; brief D1, D5, D6, D8 and §6 ownership boundaries; backlog README gate B1–B3; PM decisions for wave 2a in `docs/task-log.md`.
Method: line-by-line diff read; every visible claim checked against `private/cv-evidence.md`; `git log` checks of repo-process claims; CDP probe (headless Chrome, served working tree on :8640) at 320/375/768/1024/1440 px: `scrollWidth == clientWidth` at every width, no element in `main` overflows, hero name renders on one line at every width, both webfonts loaded, no console errors or exceptions. CSS total 25,048 B (matches the PM's budget line); `index.html` 22,275 B (≤ 45 KB).

## Verdict per task

| Task | Verdict | Blocking findings |
|---|---|---|
| P4-09 Hero, monogram, motif | **PASS** | none (minors m1–m4) |
| P4-10 About, facts | **PASS** | none (minor m5) |
| P4-11 Expertise | **PASS** | none (nit n1) |
| P4-12 Experience timeline | **PASS** | none (minors m6, n2) |
| P4-13 Projects | **FAIL** | M1 (false repo-process claim) |
| P4-14 AI & Automation | **PASS** | none (doc note m7) |

Wave verdict: **FAIL** (P4-13 only; the other five tasks may proceed). The P4-13 fix is a one-line copy change.

---

## P4-09 Hero: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 eyebrow, h1 spans, A1 headline, sub-line | MET | `index.html:65-72`: mono eyebrow via `.section__label`; `span.hero__name` + `span.hero__role` with `span.hero__accent` "Applied AI Solution Builder"; the sub-line matches brief D6/A1 word for word |
| AC2 CTAs | MET | `index.html:75-76`: `button--primary` mailto with `?subject=Portfolio%20inquiry` (brief §8 address); `button--ghost` → `#how-built` |
| AC3 evidence comment, E33 boundary | MET | `index.html:73` `<!-- evidence: E0, E1, E5, E6, E32, E33 -->` right after the headline/sub-line block; E33 is shown as a descriptor next to the TPM title, with no employer; no E31 target appears |
| AC4 monogram per §4.8 | MET with deviation | `index.html:65` exact markup; `components.css:226-258`: 7rem / 10rem at 48em (`inline-size` + `aspect-ratio`, fixed, no CLS), `--radius-lg`, padding-box/border-box gradient border with `--monogram-border`, signal node with `--node-*` tokens. The halo is a `box-shadow`, not a radial layer (see verdict below) |
| AC5 static grid motif | MET with deviation | `sections.css:5-11`: 48 px / 1 px grid with tokens `--motif-*`; static (nothing in `motion.css`). Conic grid plus a radial overlay instead of 2 linear-gradients plus a mask (m3) |
| AC6 320–767 layout, name on one line, CTAs | MET | Probe: name 1 line at 320 (28.45 px), 375, 768, 1024, 1440; monogram above the text below 48em (DOM order); CTAs grid, then flex from 30em (`sections.css:40-50`); 7fr/5fr from 48em (`sections.css:52-62`) |
| AC7 LCP/CLS | Deferred to QA | No layout-shifting constructs: fixed monogram size, box-shadow halo is ink overflow only |
| AC8 contrast, no gradient text | MET | Accent on bg 7.06:1, muted on bg 9.02:1 (§4.2, comment `sections.css:28`); gradient used only on the monogram border |
| AC9 copy shown to Nvard | Pending | Sprint 2 review |

**Verdict on the hero deviations (requested by the PM):**

1. **Name at `calc(var(--fs-3xl) * .78)` (`sections.css:19-22`) vs §4.3: ACCEPT, with a follow-up (m1).** The deviation is needed. The probe confirms the name is about 9.7em wide. At an unscaled `--fs-3xl` it overflows 288 px at 320, and at 1440 it would need about 700 px while the 7fr column is about 620 px. So §4.3's note (36 px fits "Baghdasaryan") cannot satisfy AC6's "full name on one line" in a 2-column hero at any width. The deviation was disclosed and logged. However, `.78` is an untokenized magic coefficient in a component rule. Required follow-up: the Architect amends §4.3 with a dedicated token (e.g. `--fs-name`, as a clamp, or `--fs-3xl` × 0.78 written as a token), and the value moves to `tokens.css` (P4-32 or the next wave that owns the tokens block). Not blocking.
2. **Halo as `box-shadow` instead of a radial layer behind the tile (§4.8; `components.css:225,237`): ACCEPT (m2).** The reasoning is sound. A `::before` behind the tile needs `z-index: -1`, and §4.10 forbids raw z-index values. The box-shadow is decorative, uses the `--monogram-halo` token colour, adds no layout or request, and on screen it reads as the specified soft accent glow (verified at 1440). Small gaps: the blur is `var(--monogram-size)` (7rem) at every width, so at ≥ 48em (10rem tile) the halo is about 1.7× the tile instead of 2×. Also, `--monogram-halo-spread: 200%` in `tokens.css` is now unused (a dead token). Required follow-up: the Architect updates §4.8 to describe the box-shadow halo. Either use `--monogram-size-md` for the blur in the existing 48em rule, or accept the difference. Remove or repurpose `--monogram-halo-spread` (the tokens block is outside this wave's ownership, so route it to the next tokens owner).

The CSS overrun (2,184 B vs a 1,000 B allowance) is beyond the §8.2 20 % rule. The PM covered it from the reserve per rule 2 (task log 2026-12-21), so it is not a code-review finding. The hero/monogram CSS contains no redundant declarations to trim.

## P4-10 About: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 label, h2, 2–3 paragraphs ≤ 120 words, first person, no hype | MET | `index.html:85-96`: 3 paragraphs, 102 words; h2 "Program delivery, now with applied AI" |
| AC2 content scope + evidence comment per paragraph | MET (D5 supersedes the "completed course" wording, PM decision) | p1 = E0 + E1 (verbatim scope: 50+ internal feature teams, 100+ answer experiences); p2 = E33 descriptor + E29 skills (workflow automation, LLM integration, AI agent design) + E30 tools; p3 = E31 as "open to" / "I help". No course named or implied. Comments follow each block (`index.html:89,91,93,95`) |
| AC3 `dl.facts` 4 pairs | MET | `index.html:97-106`, wording exactly as specified, followed by `<!-- evidence: E0, E31, E33 -->` |
| AC4 E31 never as a past title | MET | Only "I am open to …" and "I help …" |
| AC5 measure; 1 col → 2 col at 48em | MET | `p`/`dd` capped by `base.css` `:where(...)` measure; `components.css` `.facts` grid `auto 1fr` from 48em |
| AC6 `data-reveal` on header and dl | MET | `index.html:86,97` |
| AC7 copy to Nvard | Pending | Sprint 2 review |

## P4-11 Expertise: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 3 cards in order | MET | `index.html:119-159` |
| AC2 ≤ 12 chips, E27 only | MET | 12 chips: 10 E27 areas (source wording) + Azure DevOps, Jira |
| AC3 Data & reporting chips | MET | Exactly the 7 source items |
| AC4 AI tools only | MET | Copilot Studio, Copilot-based agents, Make.com, Claude Code; no E29 topics |
| AC5 no bars/percentages; evidence comment per card | MET | `index.html:136,149,160` |
| AC6 1/2/3-up, chip outline, no own chip styling | MET | `.grid--3`; `block:expertise` is empty (0 B); probe: no overflow at 320 |
| AC7 `data-reveal` | MET | header and 3 cards |
| AC8 chip selection to Nvard | Pending | Sprint 2 review |

## P4-12 Experience: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 6 items, h3, employer, `<time>` | MET | `index.html:174-247`, `datetime="YYYY-MM"` on every start and end |
| AC2 titles, dates, "Contract Based" | MET | All 6 titles and dates match the evidence file's Roles headings exactly; the overlap is kept (D8). "Contract Based" uses `.chip` (PM decision) |
| AC3 bullet caps + per-bullet evidence | MET | 4/4/2/2/2/2; a comment follows every `li` |
| AC4 default selection (B1 a) | MET | Microsoft E1, E2, E4, E5 (no E3 and no "7.5" anywhere on the page); IDT E6–E9; E10, E13; E14, E15; E20, E22; E24, E25 |
| AC5 ownership boundaries | MET | E2 says "Coordinated the rollout of ranking-signal requirements for consumption by answer-ranking models" (not built); E5 uses "Created and used"; E9 keeps "within assigned engineering workstreams"; the two 95% figures stay in their own roles; E13/E14 have no added baselines. Rewording only shortens or reorders the source (e.g. E24 drops "strategic"). No new facts |
| AC6 education `dl` + E28 | MET | `index.html:249-260`, h3 "Education" (PM decision), no certifications |
| AC7 rail, 11rem date column, subtle dates, tabular-nums | MET | `components.css:283-306`; probe at 1024/1440: date at x=57/201 with width 176 (11rem), role offset to the right; `time` gets tabular-nums from `base.css` |
| AC8 6-item list, rail not announced | MET | `ol role="list"` keeps list semantics under `list-style:none`; rail is a border; no dots (PM decision) |
| AC9 `data-reveal` | MET | header and each item |
| AC10 wording to Nvard | Pending | Sprint 2 review |

## P4-13 Projects: FAIL

| AC | Status | Evidence |
|---|---|---|
| AC1 2 cards, titles | MET | `index.html:272-305` |
| AC2 card 1 content + E32 | MET | "A private set of Claude skills and agents that I built for my own job search", plus components and principles as in E32; `<!-- evidence: E32 -->` |
| AC3 no link, no metrics, note, no plugin names (B2) | MET | No `href` in card 1; note "Private repository, walkthrough on request"; plugin names absent |
| AC4 card 2 repo facts, "directed", links | **PARTIAL** | 10 agents, 8 phases, 3 parallel gates, "I directed the build" are all accurate. **The PR bullet is false (M1).** Repo URL `https://github.com/nvardbaghdasaryan/nvardbaghdasaryan.github.io`: https, same tab; marked pending P4-36 |
| AC5 1-up / 2-up, no overflow | MET | `.grid--2`; probe: no overflow at 320 |
| AC6 descriptive link text, no `_blank`, ≥ 44 px | MET | `.button` with `--target-min` |
| AC7 `data-reveal` | MET | header and both cards |
| AC8 copy to Nvard | Pending | Sprint 2 review |

## P4-14 AI & Automation: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 two h3 blocks, 1 col → 2 col at 64em | MET | `index.html:319-348`; `sections.css` `.ai__grid` at 64em |
| AC2 "What I use", E5 wording, per-item evidence | MET | E5 item keeps "created and used at Microsoft" and the source purposes; Copilot Studio (E27), Make.com, Claude Code (E30); comment after each `li`; no ML engineering or agent-architecture claim |
| AC3 E29 skills, no course, E29 comment | MET | 9 chips matching the AC3 list; `<!-- evidence: E29 -->` |
| AC4 no course/provider/date/certificate/deployments | MET | "Skills I've gained", with no course reference anywhere on the page |
| AC5 lists wrap at 320 | MET | probe: no overflow |
| AC6 `data-reveal` | MET | header and both cards |
| AC7 copy to Nvard | Pending | Sprint 2 review |

---

## Cross-cutting checks

- **Content integrity (all six regions):** every career claim traces to the cited evidence ID with source-faithful wording. No invented metrics, employers, titles, dates, tools or certifications. Ownership boundaries are respected: Bing work is "managed/coordinated"; IDT is delivery management; E5 is "created and used Copilot-based agents"; E33 is a descriptor; E31 appears only as goals. E32 has no link, metrics or plugin names. No course is named or implied (D5). No phone number and no private text in comments (comments hold IDs only). The one inaccurate statement is a repo-process claim on the Projects card (M1).
- **Ownership:** edits stay inside regions `top`, `about`, `expertise`, `experience`, `projects`, `ai` and blocks `monogram`, `facts`, `timeline`, `project-card`, `hero`, `about`, `experience`, `ai`. Block markers are intact.
- **Tokens:** no raw colours and no `z-index` in the diff. Raw values: `.78` (m1) and `11rem` (n2, specified literally in §7).
- **Heading order (whole page):** h1 → h2 About → h2 Expertise → h3 ×3 → h2 Experience → h3 ×6 + h3 Education → h2 Projects → h3 → h4 ×2 → h3 → h2 AI → h3 ×2 → h2 Work with me / How built / Contact. One h1, no skipped levels.
- **Semantics / CSP:** no inline `style`, no `on*` handlers, no `target`. Lists, `dl`, `time` and `article` are used correctly. Comments inside `ul` sit between `li`s (valid).
- **Links:** all external links are https and open in the same tab. The mailto matches brief §8.
- **Progressive enhancement:** all content is static HTML. `data-reveal` is attribute-only until P4-23, so the page is fully readable with JS off.
- **CSS comment rule (§5.1):** all new comments are one line and ≤ 100 characters.

## Findings

| ID | Severity | Task | Location | Finding | Required fix |
|---|---|---|---|---|---|
| M1 | **major** | P4-13 | `site/index.html:299` | "Changes reach the main branch only through reviewed pull requests, never direct commits" is false for this repo, and the card links visitors to the repo where they can check it. No remote exists, so no pull request has ever been opened. `git log --first-parent main` shows 13 direct (non-merge) commits to `main` (Sprint 0 through Phase 3 docs, 2026-12-19). This is an inflated claim on a portfolio whose selling point is integrity (CLAUDE.md §5 spirit, checklist item 5). AC4's "PR-only changes" wording does not match the repo's history. | Replace it with a true statement. Every `site/` change reached `main` through a reviewed wave merge, and no direct commit touched `site/`, so for example: "Every build wave reaches the main branch only after all three review gates pass" or "Site code reaches the main branch only through reviewed merges". Switch to "pull requests" only once real PRs exist (P4-36 can update it). BA to amend P4-13 AC4 accordingly |
| m1 | minor | P4-09 | `site/assets/css/sections.css:19-22` | `calc(var(--fs-3xl) * .78)` is an untokenized coefficient. Deviation accepted (see verdict) | Architect amends §4.3 with a name-size token; move the value into `tokens.css` in the next task that owns the tokens block (or P4-32) |
| m2 | minor | P4-09 | `site/assets/css/components.css:237`; `tokens.css` `--monogram-halo-spread` | Box-shadow halo accepted. The blur stays 7rem on the 10rem tile, and `--monogram-halo-spread` is now dead | Architect updates §4.8; optionally set the blur to `--monogram-size-md` in the 48em rule; remove or repurpose the dead token via the tokens owner |
| m3 | minor | P4-09 | `site/assets/css/sections.css:5-11` | Motif uses a conic grid with a radial overlay to `--color-bg` instead of §4.9's "two linear-gradients masked by a radial gradient". The visual result is equivalent and it is static | Architect aligns the §4.9 wording (no code change needed) |
| m4 | minor | P4-09 | `site/assets/css/sections.css:53` | `grid-template-columns: 7fr 5fr` uses bare `fr` (min-content floor), unlike the `minmax(0, …)` pattern in `layout.css`. No overflow today (probe), but a longer role line could force overflow at 768 | Consider `minmax(0, 7fr) minmax(0, 5fr)` (P4-31 can take this) |
| m5 | minor | P4-10 | `site/assets/css/sections.css:66` | `.about div > * + *` qualifies by element type and matches any nested div, against §5.2's single-class guidance | Target the container explicitly (e.g. `.about .container > * + *`, or a class) in a later touch |
| m6 | minor | P4-12 | `site/assets/css/components.css:281` | The comment "subtle on surface 5.27:1" sits on `.timeline` (the rail rule) but describes `.timeline__date` | Move the ratio note to `.timeline__date` at the next edit |
| m7 | minor (doc) | P4-14 | `docs/architecture.md` §3.3 AI row | §3.3 still says "What I studied" (course topics); the site correctly follows D5 / P4-14 "Skills I've gained" | Architect aligns §3.3 (already noted in the task log) |
| n1 | nit | P4-11 | `site/index.html:160` | `<!-- evidence: E27,E5,E30 -->` has no spaces, unlike every other comment | Normalize to `E27, E5, E30` at the next touch |
| n2 | nit | P4-12 | `site/assets/css/components.css:302` | `11rem` date column is a raw length (taken literally from §7) | Optional token if the Architect wants zero raw lengths |
| n3 | nit | P4-13 | `site/index.html:306` | Card 2 evidence comment cites E30, but its claims come from the repo (CLAUDE.md, `docs/`), not from E30 | Optional: leave as is (§3.3 allows only IDs) or drop the comment |
| n4 | nit | P4-13 | `site/index.html:296` | "CI/CD Integration" vs the agent's site name "CI/CD Integration Agent" (§3.3) | Optional wording alignment |

Items for Nvard at the Sprint 2 review (not findings): P4-09 AC9, P4-10 AC7, P4-11 AC8, P4-12 AC10, P4-13 AC8, P4-14 AC7 copy approvals. The repo URL in P4-13 stays "pending rename" until P4-36.

---

## Re-check after M1 (2026-12-21)

Change: `site/index.html:299` now reads "Every build wave reaches the main branch only after all three review gates pass." (wording chosen by Nvard).

| Check | Result | Evidence |
|---|---|---|
| Claim accurate against repo history | Yes | All 5 build-wave merges on `main` (1a `d28a522`, 1b `b739234`, 1c `4ffedb5`, 1d `b0ef909`, 2a0 `a6ce566`) have code, security and QA PASS records in `docs/task-log.md` (lines 39–41, 59–61, 77–82, 94–104, 120–122) before the merge. Where a gate failed (1d), the wave merged only after the re-check passed. No direct commit on `main` touches `site/` (13 first-parent non-merge commits, all docs). The two non-wave merges (`1cd6d79`, `962df72`) change no `site/` file. The claim says nothing about pull requests or direct commits, so it no longer conflicts with the docs-only direct commits |
| Rest of the region unchanged | Yes | `index.html` diff vs `main` is still 248 lines changed. The only change in the `projects` region since the first review is line 299. Card 1 (E32: no link, metrics or plugin names) and the card 2 links are the same as reviewed |

M1: **closed**. P4-13 verdict: **PASS** (nits n3 and n4 remain optional). The BA should still align the P4-13 AC4 "PR-only changes" wording with the new copy.

Updated wave verdict: **PASS**. All 6 tasks pass, with the minors and nits listed above.
