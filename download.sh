#!/bin/bash

BASE_URL="https://iiif.manuscripta.se/iiif/ms-101070"
PREFIX="ms-101070_"
START=5

i=$START
while true; do
  NUM=$(printf "%04d" "$i")
  URL="$BASE_URL/$PREFIX$NUM.tif/full/1299,/0/default.jpg"
  OUT="$PREFIX$NUM.jpg"

  echo "Downloading $OUT ..."
  curl -f -s -o "$OUT" "$URL" || break

  i=$((i + 1))
done

echo "Done."

