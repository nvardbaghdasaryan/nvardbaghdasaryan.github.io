// active-section.js: owned by P4-22 (architecture.md §6.2).
// Marks the nav link of the section crossing the middle of the viewport
// with aria-current="true". Sections without a nav link (hero, Expertise)
// clear the mark. Attribute changes only, no motion (AC5).
export function init(ctx) {
  if (!('IntersectionObserver' in window)) return; // AC3: silent no-op

  const links = new Map();
  for (const a of document.querySelectorAll('.site-nav a[href^="#"]')) {
    links.set(a.getAttribute('href').slice(1), a);
  }
  const sections = document.querySelectorAll('main section[id]');
  if (!links.size || !sections.length) return;

  const setCurrent = (id) => {
    for (const [key, a] of links) {
      if (key === id) a.setAttribute('aria-current', 'true');
      else a.removeAttribute('aria-current');
    }
  };

  const io = new IntersectionObserver(
    (entries) => {
      const hit = entries.filter((e) => e.isIntersecting).pop();
      if (hit) setCurrent(hit.target.id);
    },
    { rootMargin: '-45% 0px -50% 0px' }
  );
  sections.forEach((s) => io.observe(s));
}
