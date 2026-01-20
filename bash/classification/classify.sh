#!/bin/bash
INDIR="inbox"
OUTDIR=${2:-"classified"}

mkdir -p "$OUTDIR"

for file in "#INDIR"/*; do
        [ -f "$file" ] && mv "$file" "$OUTDIR"/
done
