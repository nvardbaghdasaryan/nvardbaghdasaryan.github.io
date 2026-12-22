# ADR 0006: Email exposure: a visible mailto with a pre-filled subject, no JS obfuscation

| Field | Value |
|---|---|
| Status | Accepted 2026-12-19 (G6) |
| Date | 2026-12-19 |
| Deciders | Solution Architect; Nvard approves |
| Related | Brief G1 (≥ 4 emails/month), A2 (mailto only), RAID R6 (spam), architecture.md §3.3, §6.2 |

## Context

Email is the single primary conversion (G1), measured by counting messages with a pre-filled subject. The address is approved for public display (brief §8) and already appears on Nvard's CV and LinkedIn profile, so it is already exposed to harvesters. Content must work without JS. The risk of a plain-text address is more spam (R6, probability M, impact L). The address is a Gmail account, which has strong server-side spam filtering.

## Decision

1. **The visible address is readable text inside a real `mailto:` link** in Contact, plus "Email me" CTAs in the Hero and Services sections that link to the same mailto. The address itself comes from brief §8 and is not repeated in architecture docs.
2. **Pre-filled subjects for counting:**
   - Hero, Contact and Footer: `?subject=Portfolio%20inquiry`
   - Services cards: `?subject=Portfolio%20inquiry%20(project)`. This separates G3 client inquiries while still matching a single "Portfolio inquiry" filter for G1.
   - No pre-filled `body` (it is fragile across mail clients).
3. **No obfuscation of any kind:** no JS assembly, CSS reversal, image, or entity encoding. We weighed "light obfuscation" against no-JS readability. Every option that works without JS gives no real protection, and every option that gives some protection breaks no-JS or accessibility (see Alternatives). Plain HTML is kept, so screen readers, copy/paste, no-JS visitors and search engines all see a correct address.
4. **"Copy email" button** (JS enhancement, `copy-email.js`). It helps visitors whose `mailto:` opens nothing (webmail users), which protects conversion. It is hidden without JS.
5. **Measurement:** Nvard creates a Gmail filter `subject:"Portfolio inquiry"` → label "Portfolio" and counts monthly (G1/G3). No analytics needed.
6. **Spam response:** if spam becomes a real problem after launch, first add Gmail filters. Only then consider a new ADR, for example a dedicated alias address.

## Alternatives considered

| Option | Pros | Cons | Verdict |
|---|---|---|---|
| JS-assembled address (data attributes joined at runtime) | Defeats naive scrapers | No address without JS (breaks the no-JS rule and the main CTA); modern harvesters run JS anyway | Rejected |
| HTML entity encoding of `@` and `.` | Invisible to users, works without JS | Trivially decoded by any HTML parser; adds noise for reviewers; false sense of security | Rejected (no real benefit) |
| CSS `direction: rtl` reversed text | Readable to humans | Copy/paste gives a reversed address; screen readers read it wrong (fails WCAG) | Rejected |
| Address as an image | Hard to scrape | Not copyable, inaccessible, cannot be a link | Rejected |
| Contact form with a third-party backend (Formspree etc.) | Hides the address, can add spam protection | Third party, privacy notice, CSP `form-action`/`connect-src`, needs JS or redirects; conflicts with brief A2 | Rejected for v1 |
| "name [at] gmail [dot] com" text | Some scraper resistance | Looks unprofessional; friction for the exact visitors we want | Rejected |

## Consequences

- Positive: maximum conversion and accessibility; zero JS dependency for the CTA; the subject makes measurement free and private.
- Negative: the address can be harvested. This is accepted, because it is already public elsewhere and Gmail filters well (RAID AR-5 / R6 → accepted, low impact).
- The Security Reviewer checks that only the approved address appears, that no phone number or `tel:` link exists, and that the JSON-LD carries no `telephone`.


## Amendment 2026-12-22 (wave 4a, P4-43): no visible address, no copy button

**Decision (Nvard, brief D11).** Contact shows only an "Email me" button (mailto) plus GitHub and LinkedIn logo links. The address is no longer printed as text in Contact, and the "Copy email" button and `copy-email.js` are removed. The address still appears, unobfuscated, in `mailto:` links (hero, services, contact, footer) and in the JSON-LD, so the exposure assessment above is unchanged.

**Consequence.** Visitors without a mail client cannot read the address off the page except from the link target. Accepted by Nvard.

**Update 2026-12-22 (P4-45, Nvard):** the address is shown again as plain text in Contact ("or write to …") under the Email me button, as a fallback for visitors whose computer has no mail app for mailto links. Still no copy button and no JS.
