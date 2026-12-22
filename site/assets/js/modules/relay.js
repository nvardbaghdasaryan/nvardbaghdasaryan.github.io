// relay.js: owned by P4-24 (architecture.md §6.2, §6.4).
// Sets data-relay idle → run → done; motion.css animates. No attribute = lit.
export function init(ctx) {
  const ol = document.querySelector('[data-js="relay"]');
  if (!ol || ctx.reducedMotion || !('IntersectionObserver' in window)) return;
  // In view, passed, or under a deep link that is not scrolled yet: stay lit (AC4).
  const h = location.hash && document.getElementById(location.hash.slice(1));
  const top = ol.getBoundingClientRect().top - (h ? h.getBoundingClientRect().top : 0);
  if (top < innerHeight) return;
  const last = ol.lastElementChild;
  // 40% of the relay, or of the viewport if the relay is taller.
  const t = Math.min(0.4, (0.4 * innerHeight) / ol.offsetHeight);
  const end = (e) => {
    if (e.target !== last || e.pseudoElement) return;
    ol.dataset.relay = 'done';
    last.removeEventListener('animationend', end);
    last.removeEventListener('animationcancel', end);
  };
  const io = new IntersectionObserver(([e]) => {
    if (e.intersectionRatio < t) return;
    io.disconnect(); // plays once, never replays
    last.addEventListener('animationend', end);
    last.addEventListener('animationcancel', end);
    ol.dataset.relay = 'run';
  }, { threshold: t });
  ol.dataset.relay = 'idle';
  io.observe(ol);
}
