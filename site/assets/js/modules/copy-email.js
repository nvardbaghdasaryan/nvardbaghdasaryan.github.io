// copy-email.js: owned by P4-25 (architecture.md §6.2, ADR 0006).
// Shows the "Copy email" button only when the Clipboard API exists,
// copies the fixed address from the static mailto link and reports the
// result once, politely, in the existing role="status" element.
// Status text is set with textContent only (S-2b-2).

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

  // Fixed address from the static markup: the link's visible text,
  // accepted only if it matches the address in its href.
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
