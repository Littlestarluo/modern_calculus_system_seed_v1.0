#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/build"
mkdir -p "$ROOT/output/pdf"
cd "$ROOT"

for view in N S R all; do
  mkdir -p "$ROOT/build/$view"
  latexmk -xelatex -interaction=nonstopmode -halt-on-error \
    -outdir="build/$view" "views/A1_${view}.tex"
  cp "build/$view/A1_${view}.pdf" "output/pdf/A1_v0.6.1_${view}.pdf"
  printf 'Built: %s\n' "$ROOT/output/pdf/A1_v0.6.1_${view}.pdf"
done
