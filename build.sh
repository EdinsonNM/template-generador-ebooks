#!/bin/bash

echo "📘 Generando EPUB..."

pandoc \
  frontmatter/*.md \
  storyline/*.md \
  --metadata-file=metadata.yaml \
  --css=styles.css \
  --toc \
  --resource-path=.:assets/images \
  -o dist/developer-aumentado.epub

#echo "📗 Generando PDF..."
#
#pandoc \
#  frontmatter/*.md \
#  frontmatter/*.md \
#  storyline/*.md \
#  chapters/*.md \
#  --metadata-file=metadata.yaml \
#  --pdf-engine=xelatex \
#  -o dist/developer-aumentado.pdf

#echo "✅ Build completo"