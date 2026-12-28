# Templates — Brand Identity (`erikdeluca.it`)

Prototipi Quarto coordinati a palette, tipografia locale e loghi del brand (esclusi dal build del sito web tramite `_quarto.yml`).

## Struttura
- `_brand.yml`: palette colori, loghi e nomi delle famiglie tipografiche (senza blocco `fonts:` per compatibilità con Revealjs).
- `edl-report.typ` + `template-report.qmd`: template per report PDF tramite motore **Typst** (usa i `.ttf` installati in `~/.local/share/fonts/`).
- `slides.scss` + `template-slides.qmd`: template per presentazioni **Revealjs** con font `.woff2` locali (include slide chiare e divisori scuri `#2D2027`).

## Comandi di test
```bash
# Report Typst (output in templates/_templates-build/)
quarto render templates/template-report.qmd

# Slide Revealjs in anteprima
quarto preview templates/template-slides.qmd
```

## Riutilizzo in un nuovo progetto
1. Copiare `_brand.yml`, `assets/` e il template desiderato (`edl-report.typ` o `slides.scss`) nella root del nuovo progetto Quarto.
2. In Fase 2 questo passaggio verrà automatizzato tramite `erikdeluca::use_edl_brand()`.
