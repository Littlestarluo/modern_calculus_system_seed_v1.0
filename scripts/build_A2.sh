#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/build/A2"
mkdir -p "$ROOT/output/pdf"
cd "$ROOT"

for view in N S R all; do
  mkdir -p "$ROOT/build/A2/$view"
  latexmk -xelatex -interaction=nonstopmode -halt-on-error \
    -outdir="build/A2/$view" "views/A2_${view}.tex"
  cp "build/A2/$view/A2_${view}.pdf" "output/pdf/A2_${view}.pdf"
  printf 'Built: %s\n' "$ROOT/output/pdf/A2_${view}.pdf"
done
