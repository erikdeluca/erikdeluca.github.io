# Codoce per convertire le immagini jpg superiori a 300KB in un formato webp più snello e leggibile

from pathlib import Path

from PIL import Image

for path in Path(".").rglob("*"):
    if any(p in path.parts for p in ("docs", "_freeze", ".git", "renv", ".venv")):
        continue
    if path.suffix.lower() in {".png", ".jpg", ".jpeg"} and path.stat().st_size > 300_000:
        img = Image.open(path)
        if img.width > 1200:
            ratio = 1200 / img.width
            img = img.resize((1200, int(img.height * ratio)), Image.Resampling.LANCZOS)
        out = path.with_suffix(".webp")
        img.save(out, "WEBP", quality=82, method=6)
        print(f"{path} ({path.stat().st_size // 1024} KB) -> {out} ({out.stat().st_size // 1024} KB)")
