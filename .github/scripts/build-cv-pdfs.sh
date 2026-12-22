#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$repo_root"
mkdir -p assets/pdf

common_args=(
  --standalone
  --from=markdown
  --to=latex
  --pdf-engine=xelatex
  --template=.github/pdf/cv-template.tex
  --lua-filter=.github/pdf/table-layout.lua
  --shift-heading-level-by=-1
)

pandoc index.md \
  "${common_args[@]}" \
  --include-before-body=.github/pdf/cv-header-ca.tex \
  --output=assets/pdf/joan-villalonga-ca.pdf

pandoc index_en.md \
  "${common_args[@]}" \
  --include-before-body=.github/pdf/cv-header-en.tex \
  --output=assets/pdf/joan-villalonga-en.pdf
