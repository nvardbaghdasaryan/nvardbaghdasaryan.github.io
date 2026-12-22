# QA & Accessibility: wave 4a

- Branch: `feature/wave-4a` at `32e7db9` (checked out, clean), compared with `main` where useful
- Date: 2026-12-22
- Agent: QA & Accessibility
- Tasks in wave: **P4-42** Hero, About, Experience, Projects redesign (Nvard's request) · **P4-43** Education & Certifications, Contact
- Method: `site/` served by Python `http.server` on 127.0.0.1 (port 9141; a second server on 9142 served a same-origin iframe wrapper for the 320 px check). Headless Google Chrome 159 driven over the DevTools protocol (debug ports 9541–9547): device-metrics emulation, emulated `prefers-reduced-motion`, script execution disabled, real `Tab`/`Enter`/`Space` key events and mouse clicks, the accessibility tree, and a response rewrite of `motion.css` to simulate a browser without scroll-driven animation support. No Lighthouse, axe, W3C validator or outside services. All servers and browsers were stopped at the end. Edge and Safari were not tested (manual only).

## Verdict

| Task | Verdict |
|---|---|
| P4-42 | **PASS** |
| P4-43 | **PASS** |

Every acceptance criterion is met as written. No console errors, no horizontal overflow at any width, CLS 0, budgets within the caps. There are no blocking defects. One low-severity finding (D1) and some notes for the PM are listed below.

## Measured budgets

| Metric | Measured | Target / cap | Result |
|---|---|---|---|
| CSS total (6 files, `wc -c`) | **33,565 B** | target 28,672 · cap 34,816 B | Within cap (over target, as accepted by Nvard). 1,251 B headroom |
| CSS delta, wave 4a | +4,895 B (28,670 on `main` → 33,565). Commit `b952b9e` (P4-42 only): +1,874 B. Commit `f685441` (P4-42 hero motion + P4-43, mixed): +3,021 B. `7e7b0e1`/`32e7db9`: 0 B | allowances in §8.2 do not cover this unplanned work | Noted |
| JS total (`main.js` + 4 modules) | **5,680 B** (`copy-email.js`, 1,592 B, deleted) | ≤ 8 KB target, 15 KB cap | PASS |
| HTML `index.html` | 39,371 B | ≤ 45 KB, 60 KB cap | PASS |
| First-load requests | **14** in headless Chrome (HTML, 2 fonts, 6 CSS, `main.js` + 4 modules). One run at 320 px logged 15 (the favicon). A desktop browser adds the favicon: **15** | ≤ 16 target, 18 cap | PASS (one fewer than the planned 16, as expected) |
| `copy-email.js` requested | No (no 404, not imported) | — | PASS |
| CLS (load, scroll to bottom and back, all 7 widths) | **0** | 0 / ≤ 0.01 | PASS. The pinned hero uses `position: sticky` and causes no layout shift |
| Long tasks | One 63 ms task on the first cold load (320 px run). No long tasks on the other 6 loads | TBT ≤ 50 / 150 ms | Sanity check only. Not a Lighthouse TBT figure |

Note: the task log records the wave CSS total as 33,541 B. The measured total at `f685441` and at HEAD is **33,565 B** (24 B more). This is still under the 34,816 B cap. The PM may want to correct the log line.

## Test matrix

### P4-42

| # | Test | Result |
|---|---|---|
| AC1 | Hero is centred (`text-align: center`, CTAs `justify-content: center`). No monogram element (0 matches for `[class*=monogram]`; the monogram tokens are removed). Label is `Hello, I’m`. No subline. Visible hero text: "Hello, I’m / Nvard Baghdasaryan / Technical Program Manager & Applied AI Solution Builder / View my work / Email me" | PASS |
| AC1 | CTA order and targets: 1 "View my work" → `#projects` (target exists), 2 "Email me" → `mailto:` with subject | PASS |
| AC2 | Motion allowed, Chrome (`CSS.supports('animation-timeline: scroll()')` = true): hero is `230svh` and `.hero__inner` is sticky at `top: 64px`. Sampled at 1280×800: scroll 0 → title 0, CTAs 0, cue 1; 80 px → title 0.22, cue 0.5; 160 px → cue 0; 360 px → title 1, CTAs 0.1; 719 px → CTAs 1. Same progression at 320, 375, 768, 1024, 1440 and 1920 | PASS |
| AC2 | "Scroll ↓" cue shows at first (`display: block`, opacity 1 at scroll 0), fades by 20vh, and is `aria-hidden` | PASS |
| AC2 | Reduced motion (`reduce` emulated, 1280): hero 680 px, `.hero__inner` static, no animation, title and CTAs opacity 1, cue `display: none`, no element in `main` below opacity 1 | PASS |
| AC2 | No scroll-driven support (simulated by rewriting the `@supports` condition in `motion.css`): hero 680 px, not pinned, `reveal 0.6s` entrance on load (title at 0.83 opacity just after load, CTAs still 0 because of the 300 ms delay), then everything at opacity 1 | PASS |
| AC2 | Keyboard at scroll 0: Tab from page top → skip link, brand, 6 nav links, Contact, then **"View my work"** at scroll 0. It is fully visible (opacity 1 via `:focus-within { animation: none }`), has a 2 px signal focus ring, and is not under the header (top 495, header bottom 64). Same at 375 px. "Email me" next, also visible | PASS |
| AC3 | Heading `About me` (h2). Nvard's text is present, including the revised paragraphs 1–3. Wording not judged | PASS |
| AC4 | Two roles visible (Program Manager, Engineering Program Manager). Four roles inside `<details class="more">` with `<summary>` "Explore more". Closed by default: the 4 roles are not visible (`checkVisibility()` false) and the block is 44 px high | PASS |
| AC4 | Keyboard: `Enter` on the summary opens it (all 4 roles visible), `Space` closes it. Visible focus ring | PASS |
| AC4 | JS off: closed by default; a mouse click opens it (4 roles visible); `Space` toggles it | PASS |
| AC5 | Two project cards with a window preview. Both `.window` elements have `aria-hidden="true"` | PASS |
| AC5 | Tags: "Claude Code / Claude skills / Evidence IDs / Claim audit" and "HTML / CSS / JavaScript / Claude Code" | PASS |
| AC5 | Links: "View on GitHub ↗" → ACIP repo and → site repo; "How it was built" → `#how-built`. The arrow is `aria-hidden`, so the accessible name is "View on GitHub". Targets 44 px high | PASS (see N4) |

### P4-43

| # | Test | Result |
|---|---|---|
| AC1 | Section order in `main`: top, about, expertise, experience, projects, ai, services, how-built, **education**, contact. Label "08", heading "Education & Certifications". Contact label is "09" | PASS |
| AC1 | Degrees: 2 items, each with a 2 px accent inline-start rail. Certificates in a grid: 2 columns at ≥ 1024 px (244 px each at 1280), 1 column at 320/375, 2 columns at 768 | PASS |
| AC2 | Card 1 "Claude Code 101", Claude Academy, Nov 2026, link "Verify ↗". Accessible name (AX tree): **"Verify the Claude Code 101 badge"**. It starts with the visible label (2.5.3 OK). Target 63–66 × 44 px | PASS |
| AC2 | Card 2 "Agentic AI", Ardy Academy, Certificate of completion. Both emblems are inline SVG, `aria-hidden`, `focusable="false"` | PASS |
| AC3 | Contact contains only the "Email me" button (mailto with subject; 129–137 × 58–60 px) and two logo links. No address text, no copy button, no `role="status"` | PASS |
| AC3 | GitHub and LinkedIn logo links: accessible names "GitHub" and "LinkedIn" (`aria-label`; the SVGs are `aria-hidden`). Targets **44 × 44 px** at every width | PASS |
| AC4 | CSS 33,565 B ≤ 34,816 B. JS 5,680 B ≤ 15 KB. Requests 14 (15 with favicon) ≤ 18 | PASS |

### Cross-cutting (whole page, new sections in focus)

| Test | 320 | 375 | 768 | 1024 | 1280 | 1440 | 1920 |
|---|---|---|---|---|---|---|---|
| No horizontal overflow (`scrollWidth = clientWidth`, at load and after a full scroll; no element past either edge) | PASS | PASS | PASS | PASS | PASS | PASS | PASS |
| Console errors or warnings, exceptions (JS on) | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| CLS | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

- **320 px iframe cross-check:** the page in a 320 × 568 same-origin iframe. `scrollWidth` is 320 at 7 scroll positions from top to bottom. The pinned hero looks right at scroll 520 (screenshot `hero-320-iframe-s520.png`).
- **Short viewports (pinned hero):** at 640×360 (200% zoom of 1280×720), 568×320 (phone landscape) and 1280×400, the pinned block fits under the header and the CTAs end fully visible (bottom 306 / 297 / 339 px). At 320×256 see N2.
- **200% zoom (640×400 CSS viewport):** no overflow. Education, certificates and contact reflow to one column and stay readable.
- **Keyboard (1280 and 375):** the full Tab cycle is logical and follows DOM order. Every stop has a 2 px `#4FD8EB` outline with a 3 px offset. No stop is under the sticky header or below the viewport after scrolling (2.4.11). There are no traps.
- **Heading order:** h1 → h2 (About me, Expertise, Experience, Projects, AI & Automation, Work with me, How this site was built, Education & Certifications, Let’s talk) → h3 → h4. Education uses h2 → h3 (Education, Certifications) → h4 (degrees, certificates). No skipped levels.
- **JS off:** no element is left with `is-reveal-pending`. All content is readable. The hero scroll-in is CSS only and works the same with JS off (scroll 0: title and CTAs hidden; scroll 300: title 1; scroll 700: CTAs 1). `<details>` works.
- **Integrity:** no duplicate IDs. Every `href="#…"` resolves.

### Contrast (computed in the browser from the resolved token colours, WCAG 2.x formula)

| Element | Colours | Size | Ratio | Need |
|---|---|---|---|---|
| `Hello, I’m` | signal `#4FD8EB` on bg `#0B0D12` | 20 px | 11.43 | 4.5 |
| Scroll cue | subtle `#828A9C` on bg | 13 px | 5.61 | 4.5 |
| Hero accent role | accent `#9D8CFF` on bg | 27.8 px bold | 7.06 | 3 |
| Primary CTA / contact "Email me" | on-accent `#0B0D12` on accent | 17–20 px | 7.06 | 4.5 |
| About beats | accent-strong `#B7AAFF` on surface `#12151C` | 27.8 px | 8.88 | 3 |
| "Explore more" | text `#F2F4F8` on surface | 17 px | 16.59 | 4.5 |
| Window body / bar | muted on bg · subtle on surface | 13 px | 9.02 · 5.27 | 4.5 (decorative, `aria-hidden`; checked anyway) |
| Window prompt / dim / tree / verdict | signal · subtle · accent-strong · accent on bg | 13 px | 11.43 · 5.61 · 9.45 · 7.06 | 4.5 |
| Tags | accent-strong on surface-2 `#1A1E27` | 13 px | 8.11 | 4.5 |
| "View on GitHub ↗", "Verify ↗" | accent-strong on surface-2 | 17 px | 8.11 | 4.5 |
| Degree school / years | accent-strong on bg · subtle on bg | 17 / 14 px | 9.45 · 5.61 | 4.5 |
| Cert name / meta | text · muted on surface-2 | 17 / 14 px | 15.15 · 7.74 | 4.5 |
| Contact logo icons (UI) | muted `#A9B1C1` on surface | 28 px glyph | 8.48 | 3 |
| Focus ring | signal on bg / surface | 2 px | ≥ 10.6 | 3 |

All pass. Cert ribbon text inside the emblems (8 px, on-accent on accent/signal) is inside an `aria-hidden` decorative SVG and is not counted.

## Defects

| ID | Severity | Task | Summary |
|---|---|---|---|
| D1 | Low (non-blocking) | P4-42 | The CSS-generated "+"/"−" is part of the disclosure's accessible name |

**D1. "Explore more" accessible name includes the generated sign.**
Steps: open the accessibility tree (or use a screen reader) on the Experience summary. Expected: "Explore more". Actual: "Explore more +" (closed) and "Explore more −" (open), from `.more__toggle::after { content: "+" }`. The expanded state is already announced natively, so the sign is noise ("plus" / "minus"). WCAG is still met (the name contains the visible label). Fix suggestion: `content: "+" / "";` and `content: "−" / "";` (alt text for generated content), or render the sign with an `aria-hidden` span.

## Notes (no action needed for this wave, for the PM)

- **N1. Hero name is invisible at scroll 0 with motion on.** By design (Nvard's request), the h1 starts at opacity 0 and appears only when the user scrolls. When a keyboard user focuses a CTA at scroll 0, the CTAs show but the h1 above them stays hidden until scroll. Screen readers are not affected. Risk: Lighthouse LCP may choose a later element or report a later LCP. Re-check in the release Lighthouse run (P4-32 method).
- **N2. 320×256 (400% zoom equivalent):** the pinned block (253 px) is taller than the space under the header (192 px). While pinned, the CTAs sit below the fold (bottom 317 px) and come into view when the pin releases as you keep scrolling. No content is lost and there is no horizontal scroll (1.4.10 met). Informational.
- **N3. CSS comment ratios are slightly off** from the measured values. Tags/links say 8.30:1 on surface-2 (measured 8.11). Contact icons say "on bg 9.02:1" but sit on surface (8.48). About beats say "on bg 9.6:1" but sit on surface (8.88). All still pass. This is for Code Review.
- **N4. Two links are both named "View on GitHub" but go to different repos.** This meets 2.4.4 (purpose clear from the card heading). Adding the project name in a visually hidden span (as done for "Verify") would also meet 2.4.9 (AAA). Optional.
- **N5.** The primary nav has no link to the new Education section. Section label "08 Education" differs from its heading "Education & Certifications" (other labels match their headings). Both are cosmetic and outside the ACs.
- **N6.** `og:image:alt` still describes an "NB monogram". The social image is outside this wave's scope. Flag it if Nvard wants the monogram removed everywhere.
- **N7.** Edge and Safari were not tested in this run (manual only). Safari's scroll-driven animation support decides whether Safari users get the pinned hero or the load entrance. Both paths are covered above.

## Evidence

Screenshots in `docs/qa/wave-4a/`:
- `hero-1280-s0.png`: scroll 0, motion on: "Hello, I’m" and the Scroll cue only
- `hero-1280-s95.png`: scroll 0.95 × viewport height: name, role and CTAs fully in
- `hero-320-iframe-s520.png`: 320 px iframe, pinned hero fully revealed
- `exp-closed-1280.png`: "Explore more" closed, Projects window cards
- `education-1280.png`: degrees with accent rail, certificate grid, "Verify ↗"
- `contact-375.png`: Contact with only "Email me" and the GitHub/LinkedIn logos
