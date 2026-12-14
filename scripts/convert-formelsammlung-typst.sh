#!/bin/bash

# Render a Markdown formula collection as a readable one-column A4 PDF via Pandoc + Typst.
# Fenced divs with class "grund" (::: grund ... :::) are set in a coloured box,
# spans with class "her" ([← ...]{.her}) in small grey text.
# Usage: convert-formelsammlung-typst.sh FILE.md ["Footer text"]  (default: "<H1> – David Straub")

set -euo pipefail

INPUT_FILE="$1"
FOOTER="${2:-$(grep -m1 "^# " "$INPUT_FILE" | sed "s/^# //") – David Straub}"
OUTPUT_FILE="${INPUT_FILE%.md}.pdf"
TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' EXIT

FONT_ARGS=()
for d in "/usr/share/texlive/texmf-dist/fonts/opentype/public/fira"; do
    [[ -d "$d" ]] && FONT_ARGS+=("--font-path" "$d")
done

cat > "$TEMP_DIR/grund.lua" << 'EOF'
function Div(el)
  if el.classes:includes("grund") then
    local blocks = {pandoc.RawBlock("typst",
      '#block(fill: rgb("#e6eef8"), stroke: (left: 2pt + rgb("#1a4f8b")), inset: (x: 6pt, y: 5pt), radius: 2pt, width: 100%, breakable: false)[')}
    for _, b in ipairs(el.content) do table.insert(blocks, b) end
    table.insert(blocks, pandoc.RawBlock("typst", "]"))
    return blocks
  end
end

function Span(el)
  if el.classes:includes("her") then
    local inlines = {pandoc.RawInline("typst", "#text(fill: luma(105), size: 0.9em)[")}
    for _, i in ipairs(el.content) do table.insert(inlines, i) end
    table.insert(inlines, pandoc.RawInline("typst", "]"))
    return inlines
  end
end
EOF

cat > "$TEMP_DIR/header.typ" << EOF
#set page(footer: context [
  #set text(size: 8pt, fill: luma(110))
  ${FOOTER}
  #h(1fr)
  #counter(page).display()
])
#set text(top-edge: "bounds", bottom-edge: "bounds")
#set par(justify: false, leading: 0.55em, spacing: 1.1em)
#set table(inset: (x: 4pt, y: 4pt), stroke: none, fill: (_, y) => if calc.odd(y) { luma(245) })
#show table: set align(left)
#show figure.where(kind: table): set block(breakable: true)
#show table: set block(spacing: 1em)
#show math.equation.where(block: true): set block(spacing: 0.9em)
#show math.frac: it => math.display(it)
#show heading.where(level: 1): set text(size: 17pt)
#show heading.where(level: 1): set block(above: 0pt, below: 1em)
#show heading.where(level: 2): set text(size: 12.5pt, fill: rgb("#1a4f8b"))
#show heading.where(level: 2): set block(above: 1.6em, below: 0.9em)
#show list: set block(spacing: 1em)
#set list(spacing: 0.75em)

EOF

pandoc "$INPUT_FILE" -t typst --standalone \
    --lua-filter="$TEMP_DIR/grund.lua" \
    -V columns=1 -V fontsize=10.5pt -V papersize=a4 \
    -V margin.x=2.2cm -V margin.y=2cm \
    -V mainfont="Fira Sans" \
    --include-in-header="$TEMP_DIR/header.typ" \
    -o "$TEMP_DIR/doc.typ"

sed -i -e 's/set par(justify: true)/set par(justify: false)/' \
       -e '/^    align: (/s/auto/left + horizon/g' "$TEMP_DIR/doc.typ"

typst compile "${FONT_ARGS[@]}" "$TEMP_DIR/doc.typ" "$OUTPUT_FILE"
echo "PDF created: $OUTPUT_FILE"
