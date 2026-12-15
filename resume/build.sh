#!/usr/bin/env bash
# Build resume.tex and publish the PDF the site links to (assets/pdf/cv.pdf).
# Needs one LaTeX compiler on PATH: tectonic, or pdflatex (MiKTeX / TeX Live).
set -euo pipefail
cd "$(dirname "$0")"
PATH="$HOME/Tools/tectonic:$PATH"   # where tectonic.exe lives on this machine
mkdir -p build
if command -v tectonic >/dev/null; then
  tectonic --outdir build resume.tex
elif command -v pdflatex >/dev/null; then
  pdflatex -interaction=nonstopmode -halt-on-error -output-directory build resume.tex
else
  echo "No LaTeX compiler found. Install tectonic or MiKTeX, then run this again." >&2
  exit 1
fi
cp build/resume.pdf ../assets/pdf/cv.pdf
echo "Wrote assets/pdf/cv.pdf"
