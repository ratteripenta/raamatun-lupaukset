#!/usr/bin/env bash
# Build a PDF from each chapter Markdown file into pdf/.
set -euo pipefail

cd "$(dirname "$0")"

ENGINE="${PDF_ENGINE:-xelatex}"
OUT_DIR="pdf"

if ! command -v "$ENGINE" >/dev/null 2>&1; then
    echo "Error: PDF engine '$ENGINE' not found (install texlive-xetex)." >&2
    exit 1
fi

mkdir -p "$OUT_DIR"

shopt -s nullglob
files=([0-9][0-9]-*.md)
if [ ${#files[@]} -eq 0 ]; then
    echo "No chapter files found." >&2
    exit 1
fi

for md in "${files[@]}"; do
    pdf="$OUT_DIR/${md%.md}.pdf"
    echo "Building $pdf"
    pandoc "$md" -o "$pdf" --pdf-engine="$ENGINE"
done

echo "Done: ${#files[@]} PDF(s) in $OUT_DIR/"
