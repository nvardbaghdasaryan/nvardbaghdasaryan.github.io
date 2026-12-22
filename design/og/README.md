# Open Graph image generator (P4-29)

Rebuilds the share card. macOS only: it uses CoreText through `clang` (Xcode Command Line Tools), `python3` (standard library only) and a local Google Chrome. No npm, no downloads.

- **Inputs:** `site/assets/fonts/space-grotesk-latin-wght-normal.woff2`, `site/assets/fonts/inter-latin-wght-normal.woff2` (OFL)
- **Outputs:** `design/og-image.svg` (1200×630, all text as paths) and `site/assets/img/og-image.png` (1200×630, 256-colour palette)

| File | Role |
|---|---|
| `outline.c` | Lays out one line of text with CoreText (weight axis, kerning, letter-spacing) and prints the glyph outlines as SVG path data |
| `gen.py` | Compiles `outline.c` into a temporary folder and writes `design/og-image.svg` (layout, colours from architecture §4 and §10.2) |
| `png.py` | Minimal PNG reader (8-bit RGB/RGBA) |
| `quant.py` | Reduces the render to 256 colours (median cut, no dithering); the six token colours stay exact |

## Steps (run from the repository root)

```sh
python3 design/og/gen.py

TMP="$(mktemp -d)"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless --disable-gpu --no-first-run \
  --user-data-dir="$TMP/profile" --hide-scrollbars --force-device-scale-factor=1 \
  --default-background-color=0B0D12FF --window-size=1200,630 \
  --screenshot="$TMP/og-raw.png" "file://$PWD/design/og-image.svg"

python3 design/og/quant.py "$TMP/og-raw.png" site/assets/img/og-image.png 256
```

`quant.py` prints the palette size and the file size. Keep the PNG under 150 KB (P4-29 AC3); the current one is about 27 KB.

Content rule: the card shows only the name, headline A1 (E0, E33), the "Hello, I’m" greeting and the site address, left-aligned (the NB monogram was removed in P4-44, 2026-12-22). Never add an email, a phone number or new claims.
