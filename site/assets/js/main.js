// main.js: the only orchestrator (P4-20, §6.1); one try/catch per module (ADR 0007).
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
