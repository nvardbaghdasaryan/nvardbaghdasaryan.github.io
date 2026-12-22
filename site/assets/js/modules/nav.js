// nav.js: owned by P4-21 (architecture.md §6.2, §6.2.1).
// Below 64em the 6 section links become a non-modal disclosure panel.
// Contact stays outside the panel. No focus trap, no scroll lock.
// DOM changes only via hidden, classList and setAttribute (§6.1).
export function init(ctx) {
  const header = document.querySelector('.site-header');
  const toggle = document.querySelector('[data-js="nav-toggle"]');
  const menu = document.querySelector('[data-js="nav-menu"]');
  if (!header || !toggle || !menu) return;

  // Same breakpoint as the CSS below-64em rules (§7).
  const mq = matchMedia('(max-width: 63.99em)');
  const isOpen = () => toggle.getAttribute('aria-expanded') === 'true';
  const setOpen = (open) => toggle.setAttribute('aria-expanded', String(open));

  const apply = () => {
    setOpen(false); // no stale open state across the breakpoint (AC6)
    toggle.hidden = !mq.matches;
    header.classList.toggle('is-enhanced', mq.matches);
  };
  apply();
  mq.addEventListener('change', apply);

  toggle.addEventListener('click', () => setOpen(!isOpen()));

  // A link click closes the panel; the link still navigates.
  toggle.parentElement.addEventListener('click', (e) => {
    if (e.target.closest('a')) setOpen(false);
  });

  document.addEventListener('click', (e) => {
    if (isOpen() && !header.contains(e.target)) setOpen(false);
  });

  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && isOpen()) {
      setOpen(false);
      toggle.focus();
    }
  });

  // Focus moving past the header closes the panel, so it never covers the focused element.
  header.addEventListener('focusout', (e) => {
    if (isOpen() && e.relatedTarget && !header.contains(e.relatedTarget)) setOpen(false);
  });
}
