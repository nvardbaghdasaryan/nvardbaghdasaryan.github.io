"""Generate design/og-image.svg with all text outlined (P4-29). macOS only (CoreText via clang).
Usage (from the repo root): python3 design/og/gen.py
Compiles outline.c into a temporary directory, reads the fonts from site/assets/fonts."""
import os, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
F = os.path.join(ROOT, "site", "assets", "fonts") + os.sep
OUT = os.path.join(ROOT, "design", "og-image.svg")
TMP = tempfile.mkdtemp(prefix="og-outline-")
OUTLINE = os.path.join(TMP, "outline")
subprocess.run(["clang", "-O2", "-framework", "CoreText", "-framework", "CoreFoundation", "-framework", "CoreGraphics",
                os.path.join(HERE, "outline.c"), "-o", OUTLINE], check=True)
SG, IN = F + "space-grotesk-latin-wght-normal.woff2", F + "inter-latin-wght-normal.woff2"
def path(font, w, size, track, x, y, text):
    r = subprocess.run([OUTLINE, font, str(w), str(size), str(track), str(x), str(y), text], capture_output=True, text=True, check=True)
    return r.stdout.strip()
TX = 400
nb = path(SG, 700, 96, -0.04, round(216 - 120.38 / 2, 2), 345.6, "NB")
name = path(SG, 700, 64, -0.02, TX, 250, "Nvard Baghdasaryan")
h1 = path(SG, 700, 32, -0.02, TX, 314, "Technical Program Manager &")
h2 = path(SG, 700, 32, -0.02, TX, 356, "Applied AI Solution Builder")
url = path(IN, 400, 24, 0, TX, 412, "nvardbaghdasaryan.github.io")
svg = f'''<svg xmlns="http://www.w3.org/2000/svg" width="1200" height="630" viewBox="0 0 1200 630">
  <!-- P4-29 Open Graph image, architecture §10.2. Colors and sizes from §4 tokens (Option A). All text is outlined to paths
       (Space Grotesk / Inter, OFL, from site/assets/fonts, via macOS CoreText). Content: name and headline A1 only. -->
  <!-- evidence: E0, E33 -->
  <title>Nvard Baghdasaryan, Technical Program Manager &amp; Applied AI Solution Builder</title>
  <defs>
    <!-- gradient-signal token: accent to signal, 90deg -->
    <linearGradient id="signal" x1="0" y1="0" x2="1" y2="0">
      <stop offset="0" stop-color="#9D8CFF"/>
      <stop offset="1" stop-color="#4FD8EB"/>
    </linearGradient>
    <!-- §4.9 motif: 48px cells, 1px lines, white at 4% -->
    <pattern id="grid" width="48" height="48" patternUnits="userSpaceOnUse">
      <path d="M0 0H48V1H0ZM0 1H1V48H0Z" fill="#FFFFFF" fill-opacity="0.04"/>
    </pattern>
    <!-- radial fade of the motif into the color-bg token (closest-side, as in the hero) -->
    <radialGradient id="fade">
      <stop offset="0" stop-color="#0B0D12" stop-opacity="0"/>
      <stop offset="1" stop-color="#0B0D12"/>
    </radialGradient>
    <filter id="halo" x="-200%" y="-200%" width="500%" height="500%"><feGaussianBlur stdDeviation="120"/></filter>
    <filter id="glow" x="-200%" y="-200%" width="500%" height="500%"><feGaussianBlur stdDeviation="9"/></filter>
  </defs>
  <rect width="1200" height="630" fill="#0B0D12"/>
  <rect width="1200" height="630" fill="url(#grid)"/>
  <rect width="1200" height="630" fill="url(#fade)"/>
  <!-- monogram tile (§4.8 at 1.5x: 240px, radius 24, 3px gradient border, 15px node) -->
  <rect x="96" y="192" width="240" height="240" rx="24" fill="#9D8CFF" fill-opacity="0.18" filter="url(#halo)"/>
  <rect x="96" y="192" width="240" height="240" rx="24" fill="url(#signal)"/>
  <rect x="99" y="195" width="234" height="234" rx="21" fill="#1A1E27"/>
  <path fill="#F2F4F8" d="{nb}"/>
  <circle cx="310.5" cy="217.5" r="7.5" fill="#4FD8EB" fill-opacity="0.6" filter="url(#glow)"/>
  <circle cx="310.5" cy="217.5" r="7.5" fill="#4FD8EB"/>
  <!-- name: Space Grotesk Bold 64, the color-text token (17.65:1 on bg) -->
  <path fill="#F2F4F8" d="{name}"/>
  <!-- headline A1: Space Grotesk Bold 32; text 17.65:1, accent 7.06:1 on bg -->
  <path fill="#F2F4F8" d="{h1}"/>
  <path fill="#9D8CFF" d="{h2}"/>
  <!-- site address: Inter 24, the color-text-muted token (9.02:1 on bg) -->
  <path fill="#A9B1C1" d="{url}"/>
  <!-- 6px gradient-signal token bar along the bottom edge -->
  <rect y="624" width="1200" height="6" fill="url(#signal)"/>
</svg>
'''
with open(OUT, "w") as fh:
    fh.write(svg)
print("wrote", OUT)
