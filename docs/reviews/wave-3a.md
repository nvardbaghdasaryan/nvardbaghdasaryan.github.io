# Code Review: WAVE-3a

I reviewed branch `feature/wave-3a` (from `main` 4c1222b) on 2026-12-22, using the uncommitted working tree.
Tasks in the wave: P4-21, P4-22, P4-23, P4-24, P4-25, P4-26, P4-29, P4-41.

Verdict: PASS (all 8 tasks)

| Task | Verdict |
|---|---|
| P4-21 Mobile menu | **PASS** (minor m1; AC7 and AC14 PARTIAL as the PM accepted; AC9 runtime check left to QA) |
| P4-22 Active nav | **PASS** |
| P4-23 Scroll reveal | **PASS** (minor m2) |
| P4-24 Relay animation | **PASS** (minors m3, m4, m5; AC2 PARTIAL as the PM accepted) |
| P4-25 Copy email | **PASS** |
| P4-26 Scroll progress | **PASS** (the +446 B budget line was accepted by Nvard on 2026-12-22) |
| P4-29 OG image | **PASS** (minor m6; og:image:alt wording pending Nvard) |
| P4-41 AI tools | **PASS** (AC11 validator not run, not approved this wave; list wording pending Nvard) |

## Method

- I read the diff against `main` and all five JS modules in full (`site/assets/js/modules/*.js`). I checked each task's spec, including its dated amendments, against architecture §3.3, §5, §6, §8 and §10.
- I measured CSS bytes per block with a script that compares `git show main:<file>` with the working tree, block marker to block marker (output below).
- I checked rendering on frozen copies of `main` and the branch in the scratchpad. They were served on 127.0.0.1 ports 9000–9002 and viewed in headless Chrome, and the servers are now stopped. Headless Chrome on macOS will not go below a 500 px viewport. To test a true 320 px layout I loaded the page inside a 320 px iframe. For JS off I used a copy with the `main.js` tag removed. I did not use Lighthouse, axe or the W3C validator (RAID I3).

## CSS bytes per block (working tree vs `main`)

| File | Block (owner label) | main (B) | wave (B) | Delta | Task |
|---|---|---|---|---|---|
| layout.css | header-nav (P4-07) | 2,606 | 2,640 | +34 | P4-21 |
| components.css | nav-toggle (P4-07) | 3,126 | 3,130 | +4 | P4-21 |
| motion.css | nav (P4-21) | 53 | 435 | +382 | P4-21 |
| motion.css | reveal (P4-23) | 59 | 309 | +250 | P4-23 |
| components.css | relay (P4-17) | 753 | 709 | −44 | P4-24 |
| motion.css | relay (P4-24) | 57 | 976 | +919 | P4-24 |
| components.css | scroll-progress (P4-26) | 77 | 254 | +177 | P4-26 |
| motion.css | scroll (P4-26) | 59 | 328 | +269 | P4-26 |

| Task | Delta | Allowance (§8.2) | Status |
|---|---|---|---|
| P4-21 | +420 | 450 | Within |
| P4-22 | 0 | 0 | Within |
| P4-23 | +250 | 250 | Within (exact) |
| P4-24 | +875 | 900 | Within |
| P4-25 | 0 | 0 | Within |
| P4-26 | +446 | 300 | Over by 146 B: **accepted by Nvard 2026-12-22** (not a finding) |
| P4-29 | 0 | 0 | Within |
| P4-41 | 0 | 0 | Within (expertise and ai blocks unchanged) |

CSS total: `main` 26,669 B, wave **28,660 B** (+1,991 B, which equals the sum of the task deltas). That is 12 B under the 28,672 B target and below the 30,720 B cap. These figures match the PM's numbers.

Other budgets:
- Requests: the page makes 15 subresource requests plus the document, so **16** (target 16, cap 18). The 15 are 2 fonts, 6 CSS, `main.js` and 5 modules, and `favicon.svg`. `main.js` is unchanged, the head diff adds no `<link>` or `<script>`, and `og-image.png` is not requested.
- JS total: **8,389 B**, above the 8,192 B target and below the 15 KB cap (m1).

## Wave-wide checks

- **CSP safety:** `grep -E 'innerHTML|outerHTML|insertAdjacentHTML|document\.write|eval\(|new Function|passive|preventDefault|console\.'` over `modules/*.js` finds no matches. DOM writes use `hidden`, `classList`, `setAttribute`/`removeAttribute`, `dataset` and `textContent` only. There are no `style="` attributes in `index.html`. The relay stagger uses `--i` set by `:nth-child()` in `motion.css`, never inline (§5.3).
- **Module pattern (§6.1):** each module exports exactly one `init(ctx)` and returns early if its hook or a required API is missing. `main.js` still calls each `init` inside its own `try/catch`. No module adds globals or uses `fetch`.
- **Reduced motion:** every new transition, animation, `@keyframes` and `@starting-style` rule, and `scroll-behavior`, is inside `@media (prefers-reduced-motion: no-preference)` (`motion.css:18-31, 36-40, 45-60, 65-71`). `reveal.js:7` and `relay.js:5` return at once when `ctx.reducedMotion` is set.
- **Progressive enhancement:** with JS off, the content is unchanged, the nav row scrolls and Contact stays pinned (verified at 320 px). Nothing is hidden unless JS adds a class: `.is-reveal-pending` is only ever added by `reveal.js`, and `data-relay` only by `relay.js`.
- **Ownership:** each edit stays inside the block or region its spec routes it to. Block markers keep their original owner labels (`header-nav (P4-07)`, `nav-toggle (P4-07)`).
- **Comment rule (§5.1):** I measured every new or changed CSS comment. The longest is 97 bytes (`layout.css:69`). All are one line and hold only a § reference, an SC or a "why".
- **≥ 64em unchanged:** the header renders pixel-identical between `main` and the wave at 1024 and 1440 px (`cmp` of the screenshots), even though `.site-nav` is now a grid at every width.

---

## P4-21: Mobile menu

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 Enhanced closed panel | MET | `nav.js:16-21` unhides the toggle and toggles `.is-enhanced` from `matchMedia('(max-width: 63.99em)')`. The toggle has `aria-expanded="false"` and `aria-controls="site-nav-menu"` (`index.html:70`), and the list carries the matching id (`:74`). The closed list is `display:none` (`components.css:193-195`); probe at 500 px: list 0×0 |
| AC2 Toggle by click/Enter/Space | MET | Native `<button>` click handler (`nav.js:24`) |
| AC3 Escape closes, focus returns | MET | `nav.js:35-40` |
| AC4 Link click or outside click closes | MET | `nav.js:27-29` (no `preventDefault`, so links still navigate) and `:31-33` |
| AC5 No trap, no scroll lock, does not cover focus | MET | No `keydown` Tab handling and no `overflow` set on body. The `focusout` handler (`nav.js:43-45`) closes the panel once focus leaves the header |
| AC6 Resize across 64em | MET | `apply()` on `change` resets `aria-expanded` (`nav.js:17,22`) |
| AC7 Motion | PARTIAL (accepted by PM) | Opens with an opacity/transform fade using `--dur-base`/`--ease-in-out` via `@starting-style`, inside no-preference (`motion.css:18-31`). Close is instant, because the list goes to `display:none` |
| AC8 | Superseded by AC14 | |
| AC9 VoiceOver "Menu, button, collapsed/expanded" | MET by inspection; runtime not verified | Native button, visually hidden "Menu" text (`index.html:72`), `aria-expanded`. QA confirms with VoiceOver |
| AC10 Contact outside the list | MET | `index.html:74-82`: 6 `li` links, then `a.button.button--primary.site-nav__cta` as the last child of `nav`. `.site-nav a[href^="#"]` matches 7 |
| AC11 Two rows with JS | MET | The one-row `.is-enhanced` rules are removed (diff `layout.css`, former lines 158-175). `.site-header` keeps `inset-block-start: calc(-1 * var(--header-h))` below 64em (`layout.css:70-76`) |
| AC12 Toggle start, Contact end at 320 | MET | True 320 px render (iframe): toggle at the left, Contact pill at the right, both inside the viewport. Probe at 500 px: toggle 44×44, CTA 88×44, `scrollWidth` = viewport |
| AC13 Open panel | MET | `components.css:197-217`: `position:absolute; inset-inline:0; inset-block-start:100%; max-block-size: calc(100dvh - 2 * var(--header-h)); overflow-y:auto; overscroll-behavior:contain`, no z-index. `scroll-padding-block: var(--space-2)` keeps the focus ring in view. The 568×320 runtime check is QA's |
| AC14 No-JS row and edge fade | PARTIAL (accepted by PM, RAID I4) | `layout.css:104-111` grid `minmax(0, 1fr) auto`. `layout.css:163-168` applies the exact mask, `padding-inline-end` and `scroll-padding-inline-end`, scoped to `:not(.is-enhanced)` below 64em only. True 320 px render shows the fade over "Pr…" with Contact pinned. Chrome does not scroll a half-visible focused link clear of the fade (I4) |
| AC15 Regression | MET by inspection; runtime is QA's | The M-07.1 pin rules are kept (`layout.css:152-161`). The `aria-current` bar rules for links and for the pill are unchanged. No scroll offset was added. The header-focus page jump predates this wave (I4, routed to P4-30) |
| AC16 Security | MET | See wave-wide checks. No scroll or touch listeners at all |
| AC17 Budget | MET | +420 B of 450 |

Findings: m1 (wave-level JS budget, see below). No other findings.

## P4-22: Active section highlight

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 rootMargin, single `aria-current` | MET | `active-section.js:22-28` uses `rootMargin '-45% 0px -50% 0px'`. `setCurrent` sets the attribute on one link and removes it from all the others (`:15-20`) |
| AC2 Hero has no current link | MET | The hero is `section#top` (`index.html:93`). `top` is not a key in the link map, so `setCurrent('top')` clears every link |
| AC3 No IO, nothing happens | MET | `:6`, silent return |
| AC4 Expertise has no mark, no error | MET | Same path as AC2 |
| AC5 Reduced motion | MET | Attribute changes only |
| AC6 More than colour | MET | Existing bar `::after` rules (`components.css`, nav-toggle block, P4-07 AC8) |

Only `active-section.js` changed. 0 B CSS. No findings.

## P4-23: Scroll reveal

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 Pending only for elements entirely below the fold | MET | `reveal.js:29-35`: `getBoundingClientRect().top >= innerHeight` |
| AC2 Reveal at 15%, unobserve; `--dur-slow`, `--ease-out`, `--reveal-distance` | MET (keyframe on `.is-revealed`, accepted by PM) | `reveal.js:13-27`. `motion.css:37-39` |
| AC3 Reduced motion returns | MET | `reveal.js:7` |
| AC4 JS off or no IO, all visible | MET | The class is added only by JS. `reveal.js:7` |
| AC5 Inside no-preference, opacity/transform only, no inline stagger | MET | `motion.css:36-40` (no stagger) |
| AC6 Deep link and focus | MET | `focusin` reveals immediately (`reveal.js:38-41`). Deep-link targets that start pending reveal within one transition when the browser scrolls to them. `beforeprint` also reveals everything (`:44-46`) |
| AC7 CLS 0 (manual) | MET by inspection; QA measures | Animates only opacity and transform |
| AC8 `data-reveal` on the `#how-built` header | MET | `index.html:439`, the only markup change in that region. The relay list was not touched |

Findings: m2.

## P4-24: Agent Relay animation

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 Idle when below the viewport | MET | `relay.js:9,26`. Idle look = paused first keyframe (`motion.css:56-59`, accepted by PM) |
| AC2 Run at 40%, step per node | PARTIAL (accepted by PM: the gate lights within its node's step, not after it) | `relay.js:12,19-25`. The threshold is capped at 40% of the viewport when the relay is taller than the viewport, so it can still trigger. Delay is `--i × --dur-relay-step` with `--i` set by `:nth-child` (`motion.css:47-58`), lit look = glow plus gradient connector (`:54-55`) |
| AC3 Done on the last `animationend`, disconnect, no replay | MET | `relay.js:13-18,21`. Ignores pseudo-element events and events bubbling from the gate (`e.target !== last`). `animationcancel` is also handled |
| AC4 In view at init or deep link, no dim flash | MET | `relay.js:7-9` measures the position relative to the hash target, so a deep link to or past `#how-built` stays lit |
| AC5 Reduced motion, no JS or no IO, lit | MET | `relay.js:5`. With no `data-relay` attribute, no animation applies |
| AC6 Motion rules | MET (border-color in the keyframe, accepted by PM) | `motion.css:45-60`, all inside no-preference. It plays once and nothing flashes |
| AC7 Direction follows layout | MET | The sequence follows DOM order. The connector geometry switches per layout in `components.css` |
| AC8 Nothing announced | MET | No live region, no content change |
| AC9 Budget | MET (`relay.js` 1,320 B, accepted by PM vs about 1 KB) | CSS +875 B of 900 |
| AC10 Class selectors | MET | `components.css` relay block uses `.relay__node + .relay__node::before`. There is no `li` selector and no unscoped `[data-relay]` selector anywhere |
| AC11 Run starts from idle | MET by inspection | `both` fill plus a `from` keyframe equal to the idle look. Each node is in backwards fill until its delay elapses. The 10% slow-motion check is QA's |

Findings: m3, m4, m5.

## P4-25: Copy email

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 Unhide only with clipboard | MET | `copy-email.js:15-16,61` uses `btn.hidden = false` only. No change to the reserved-space CSS |
| AC2 Fixed address from the static link | MET | `:18-27` reads the first `mailto:` link in the contact section (`index.html:541`). Its visible text is used only if it equals the address in the `href`. Nothing comes from runtime input |
| AC3 Clears after 3 s | MET | `:7,42-44` |
| AC4 "Copy failed", no throw | MET | `:9,49-58` (sync and async failures caught) |
| AC5 No shift, ≥ 44 px, focus visible | MET by inspection | Existing `.button` and reserved space. The strings are the short amended ones. QA measures |
| AC6 Announced once, politely | MET | Existing `role="status"`. The 100 ms clear-then-set re-announces a repeated identical message |
| AC7 JS off, hidden | MET | `hidden` in HTML (`index.html:543`) |
| AC8 `textContent` only | MET | `:37,41,43` |

0 B CSS. No findings.

## P4-26: Scroll progress and smooth scroll

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 Slot markup | MET | `index.html:85-86` |
| AC2 CSS only, gradient, `@supports` | MET | `motion.css:67-70`. `animation-timeline` is set after the shorthand, in the correct order |
| AC3 Unsupported, not shown | MET | Static `scale: 0 1` (`components.css:417-424`) |
| AC4 Reduced motion: no bar, no smooth scroll | MET | Both inside no-preference (`motion.css:65-71`) |
| AC5 Lands at 80 px; no scroll-padding or scroll-margin added | MET | The diff adds neither |
| AC6 Inside the header, absolute, no z-index, token thickness | MET | `components.css:417-424`: `position:absolute; inset:auto 0 0; block-size: calc(var(--space-1) / 2)`. No z-index |
| Budget | +446 B vs 300 B: accepted by Nvard 2026-12-22 | Not a finding |

No findings.

## P4-29: Open Graph image

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 SVG layout | MET (site address in Inter, accepted by PM) | `design/og-image.svg`: 1200×630, `#0B0D12`, 48 px grid pattern, monogram tile with gradient border and signal dot, name, headline with the accent span, address, bottom gradient bar. Colours are token hex values only (`#0B0D12 #1A1E27 #4FD8EB #9D8CFF #A9B1C1 #F2F4F8`, plus white at 4% for the motif) |
| AC2 Text outlined | MET | No `<text>` elements. Glyphs are `<path>` data, made by `design/og/outline.c` |
| AC3 PNG 1200×630, < 150 KB | MET | `file`: 1200×630, 8-bit colormap. 36,237 B |
| AC4 Contrast, 60 px safe area, no phone or email | MET | Text colours are §4.2 pairs on bg (17.65 / 7.06 / 9.02). In the image all text and the tile sit well inside 60 px of every edge (only the decorative bar touches the bottom edge). No phone, email or `tel:` in the SVG or PNG |
| AC5 Share debugger after release | N/A (P4-36) | |
| AC6 Five tags | MET | `index.html:36-42`: `og:image`, `og:image:width` 1200, `og:image:height` 630, `og:image:alt`, `twitter:image`, all with absolute final URLs. Placeholder comment removed. No other head tag changed. The added `<!-- evidence: E0, E33 -->` follows §3.3. **og:image:alt wording pending Nvard** |

Content integrity: the card and the alt text contain only the name, headline A1 (E0, E33) and the site address. No new claim.

The generator (`design/og/`) uses only `clang`/CoreText, the Python standard library and local Chrome. It needs no npm and no downloads. It is not deployed. Findings: m6.

## P4-41: AI tools

Verdict: PASS

| AC | Status | Evidence |
|---|---|---|
| AC1 8 chips in order | MET | `index.html:184-191`. The first four are unchanged |
| AC2 Evidence comment cites E34 | MET | `index.html:194` `<!-- evidence: E27,E5,E30,E34 -->` |
| AC3 Four `li` after Claude Code, each followed by an E34 comment | MET | `index.html:367-374`. The four existing items are unchanged |
| AC4 Exact spelling | MET | A case-insensitive grep for `n8n|lovable|converge|opencode` finds only the exact forms (plus the unchanged E29 chip at `:381`) |
| AC5 Tool names only | MET | No descriptions, links, logos or metrics. No other wording changed |
| AC6 "Skills I've gained" unchanged | MET | `:381` untouched |
| AC7 0 B CSS | MET | The `expertise` and `ai` blocks are byte-identical to `main` |
| AC8, AC9 Wrapping and card heights | Not verified by code review (QA) | Markup reuses `.chip` and the existing `ul` |
| AC10 Visible with JS off or reduced motion | MET | Static HTML. No new `data-reveal` |
| AC11 Validator and screen reader | PARTIAL (validator not approved this wave, RAID I3) | Valid `ul > li` markup by inspection. Reading order follows source order |
| AC12 Wording approval | Pending Nvard (Sprint 3 review) | |

Content integrity: `private/cv-evidence.md` E34 lists exactly n8n, Lovable, converge.ai and OpenCode, approved for these two places, "tool use only: no projects, clients or metrics implied". The wording stays within that boundary. **List wording pending Nvard.**

No findings.

---

## Findings

All findings are minor. None blocks the merge.

- [minor] **m1** (wave-level, P4-21/23/24/25): the JS total is 8,389 B, 197 B over the 8,192 B target (§8, cap 15 KB). The biggest contributors are `copy-email.js` (1,892 B) and `nav.js` (1,762 B). Most of the excess is header comments. Required fix: PM records it for P4-32 (trim comments, or accept). No change needed in this wave.
- [minor] **m2** P4-23, `motion.css:37-39` (and P4-24 `motion.css:47-59`, P4-26 `:68-69`): rules are compressed onto one line each, and `motion.css:58` is about 190 characters long. Every other CSS file uses one declaration per line. This saves bytes but hurts readability and diffs. Suggestion: reformat at P4-32 if bytes allow. No change required now.
- [minor] **m3** P4-24, `motion.css:47-58`: the block-local custom properties `--i` and `--p` are generic names. This repeats wave-2c m2 (`--n`), where block-prefixed names were recommended. Suggestion: `--relay-i` / `--relay-state` at the next touch.
- [minor] **m4** P4-24, `motion.css:54-55`: the lit look (`box-shadow: var(--shadow-glow)` and the gradient connector) is static styling placed in `motion.css` inside no-preference. So under reduced motion the "final lit state" has no glow and no gradient. This deviates from §5.1 ("motion.css must not contain static styling") and from §6.4's definition of lit. The PM has accepted the reduced-motion look. Required fix: none in code. The Architect should record the accepted deviation in §6.4 or §4.7 at the next amendment, so P4-30 does not flag it again.
- [minor] **m5** P4-24, `relay.js:7-8`: the deep-link projection ignores the 80 px `scroll-padding-top`. A relay that would land within 80 px below the viewport bottom after the fragment scroll could start idle and then run immediately, instead of staying lit. The effect is a normal run, not a flash of dimmed content. No change required.
- [minor] **m6** P4-29, `design/og/` (5 files: `gen.py`, `outline.c`, `png.py`, `quant.py`, `README.md`): architecture §2 lists only `design/og-image.svg`. The generator is reasonable, documented and not deployed. Required fix: the Architect adds `design/og/` to the §2 tree at the next amendment. The CI/CD agent records the method in the merge commit, as the spec's "Record the method in the PR" asks.

## Notes (not findings)

- Wording pending Nvard at the Sprint 3 review: the P4-41 Expertise chips and "What I use" list, and the P4-29 `og:image:alt` text.
- RAID I4 (Chrome focus scroll under the edge fade, and the header-focus page jump) is routed to P4-30. It is not a P4-21 failure.
- Runtime checks left to QA: AC9 VoiceOver (P4-21), the 568×320 panel (P4-21 AC13), the 10% slow-motion relay check (P4-24 AC11), CLS (P4-23 AC7) and P4-41 wrapping and heights (AC8, AC9).
