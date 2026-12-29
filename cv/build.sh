#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

mkdir -p assets/cv

# 1. Versione pubblica web-safe (per erikdeluca.it)
quarto typst compile --root . \
  cv/cv.typ \
  assets/cv/Erik_De_Luca_CV.pdf
echo "OK: generato assets/cv/Erik_De_Luca_CV.pdf (versione pubblica)"

# 2. Versione privata locale (solo se esiste cv/private.env, ignorato da Git)
if [[ -f cv/private.env ]]; then
  # shellcheck disable=SC1091
  source cv/private.env
  ARGS=()
  [[ -n "${CV_EMAIL:-}" ]]   && ARGS+=(--input "email=${CV_EMAIL}")
  [[ -n "${CV_PHONE:-}" ]]   && ARGS+=(--input "phone=${CV_PHONE}")
  [[ -n "${CV_ADDRESS:-}" ]] && ARGS+=(--input "address=${CV_ADDRESS}")

  quarto typst compile --root . \
    "${ARGS[@]}" \
    cv/cv.typ \
    cv/Erik_De_Luca_CV_private.pdf
  echo "OK: generato cv/Erik_De_Luca_CV_private.pdf (versione privata)"
fi
