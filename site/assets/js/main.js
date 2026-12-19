// main.js: the only JS orchestrator (P4-20, architecture.md §6.1).
// Imports each enhancement module and calls its init(ctx) in its own
// try/catch, so one failing module never breaks the others.
// Content never depends on this file (ADR 0007).
import * as nav from './modules/nav.js';
import * as activeSection from './modules/active-section.js';
import * as reveal from './modules/reveal.js';
import * as relay from './modules/relay.js';
import * as copyEmail from './modules/copy-email.js';

const ctx = {
  reducedMotion: matchMedia('(prefers-reduced-motion: reduce)').matches,
};

for (const m of [nav, activeSection, reveal, relay, copyEmail]) {
  try {
    m.init(ctx);
  } catch (e) {
    console.warn(e);
  }
}
