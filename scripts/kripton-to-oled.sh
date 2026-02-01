#!/usr/bin/env bash
set -e

SRC="Kripton"
DST="Kripton-Black-OLED"

cp -r "$SRC" "$DST"

find "$DST" -type f \( -name "*.css" -o -name "gtkrc" \) -exec sed -i \
  -e 's/#2b2b2b/#000000/g' \
  -e 's/#303030/#0b0d0f/g' \
  -e 's/#3a3a3a/#121417/g' {} +

sed -i 's/Kripton/Kripton Black OLED/g' "$DST/index.theme"

echo "Kripton Black OLED created successfully."

