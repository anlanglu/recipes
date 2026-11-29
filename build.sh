#!/bin/sh
# Build every recipe in recipes/ into pdf/. Run from this folder: ./build.sh
# Or one recipe: ./build.sh recipes/galbi-jjim.tex
set -e
cd "$(dirname "$0")"
mkdir -p pdf build
files="${*:-recipes/*.tex}"
for f in $files; do
  case "$(basename "$f")" in _*) continue;; esac
  xelatex -interaction=nonstopmode -halt-on-error -output-directory=build "$f" >/dev/null || { echo "Failed: $f (see build/$(basename "${f%.tex}").log)"; exit 1; }
  mv "build/$(basename "${f%.tex}").pdf" pdf/
  echo "Built pdf/$(basename "${f%.tex}").pdf"
done
