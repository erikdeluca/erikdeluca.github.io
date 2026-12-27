# per fissare i font nei file SVG (per evitare problemi di visualizzazione su browser diversi)
mkdir -p assets/logos/_src assets/wordmark/_src

for f in assets/logos/hex-edl-*.svg; do
  cp "$f" "assets/logos/_src/$(basename "$f")"
  inkscape "assets/logos/_src/$(basename "$f")" \
    --export-text-to-path --export-plain-svg \
    --export-filename="$f"
done

for f in assets/wordmark/wordmark-*.svg; do
  cp "$f" "assets/wordmark/_src/$(basename "$f")"
  inkscape "assets/wordmark/_src/$(basename "$f")" \
    --export-text-to-path --export-plain-svg \
    --export-filename="$f"
done

inkscape assets/logos/_src/og-image.svg -w 1200 -h 630 -o assets/logos/og-image.png
