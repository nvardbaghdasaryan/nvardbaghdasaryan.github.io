// copy-email.js: P4-25 (§6.2, ADR 0006). Status text via textContent only (S-2b-2).

const CLEAR_AFTER_MS = 3000;
const MSG_OK = 'Email copied';
const MSG_FAIL = 'Copy failed';

export function init(ctx) {
  const btn = document.querySelector('[data-js="copy-email"]');
  if (!btn) return;

  const clip = window.isSecureContext && navigator.clipboard;
  if (!clip || typeof clip.writeText !== 'function') return; // stays hidden

  const scope = btn.closest('section') || document;
  const link = scope.querySelector('a[href^="mailto:"]');
  const status = scope.querySelector('[role="status"]');
  if (!link || !status) return;

  // The link's visible text, accepted only if it matches its href.
  const fromHref = link.getAttribute('href').slice(7).split('?')[0];
  const address = link.textContent.trim();
  if (!address || address !== fromHref) return;

  let clearTimer = 0;
  let showTimer = 0;

  function say(msg) {
    clearTimeout(clearTimer);
    clearTimeout(showTimer);
    if (status.textContent) {
      // Empty first, so a repeated identical message is announced again.
      status.textContent = '';
      showTimer = setTimeout(() => say(msg), 100);
      return;
    }
    status.textContent = msg;
    clearTimer = setTimeout(() => {
      status.textContent = '';
    }, CLEAR_AFTER_MS);
  }

  btn.addEventListener('click', () => {
    let p;
    try {
      p = clip.writeText(address);
    } catch (e) {
      say(MSG_FAIL);
      return;
    }
    Promise.resolve(p).then(
      () => say(MSG_OK),
      () => say(MSG_FAIL)
    );
  });

  btn.hidden = false;
}
