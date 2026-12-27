# Icone PNG per Apple/Android/PWA
inkscape assets/logos/favicon-hex.svg -w 180 -h 180 -o assets/logos/apple-touch-icon.png
inkscape assets/logos/favicon-hex.svg -w 512 -h 512 -o assets/logos/icon-512.png

# favicon.ico multi-risoluzione (16x16, 32x32, 48x48)
inkscape assets/logos/favicon-hex.svg -w 16 -h 16 -o /tmp/fav16.png
inkscape assets/logos/favicon-hex.svg -w 32 -h 32 -o /tmp/fav32.png
inkscape assets/logos/favicon-hex.svg -w 48 -h 48 -o /tmp/fav48.png
magick /tmp/fav16.png /tmp/fav32.png /tmp/fav48.png assets/logos/favicon.ico
rm /tmp/fav16.png /tmp/fav32.png /tmp/fav48.png
