// reveal.js: owned by P4-23 (architecture.md §6.2).
// Scroll reveal for [data-reveal] elements below the fold.
// Content is never hidden unless this module runs: only JS adds
// .is-reveal-pending, and only to elements entirely below the viewport
// at init, so nothing already on screen disappears (AC1, AC4).
export function init(ctx) {
  if (ctx.reducedMotion || !('IntersectionObserver' in window)) return;

  const items = document.querySelectorAll('[data-reveal]');
  if (!items.length) return;

  // Show an element. animate = false shows it at once (focus, print).
  const show = (el, animate) => {
    if (!el.classList.contains('is-reveal-pending')) return;
    observer.unobserve(el);
    el.classList.remove('is-reveal-pending');
    if (animate) el.classList.add('is-revealed');
  };

  const observer = new IntersectionObserver(
    (entries) => {
      for (const entry of entries) {
        if (entry.isIntersecting) show(entry.target, true);
      }
    },
    { threshold: 0.15 },
  );

  const fold = window.innerHeight;
  for (const el of items) {
    if (el.getBoundingClientRect().top >= fold) {
      el.classList.add('is-reveal-pending');
      observer.observe(el);
    }
  }

  // Keyboard focus must never land on a still-hidden element (AC6).
  document.addEventListener('focusin', (event) => {
    const el = event.target.closest('.is-reveal-pending');
    if (el) show(el, false);
  });

  // Printed pages show everything.
  window.addEventListener('beforeprint', () => {
    for (const el of document.querySelectorAll('.is-reveal-pending')) show(el, false);
  });
}
