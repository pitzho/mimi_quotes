#!/bin/sh

VERSION_FILE="/mnt/SDCARD/.tmp_update/onionVersion/version.txt"
QUOTES_FILE="/mnt/SDCARD/quotes.txt"
DEFAULT="4.3.1-1"

if [ ! -f "$QUOTES_FILE" ]; then
    printf "%s" "$DEFAULT" > "$VERSION_FILE"
    exit 0
fi

TOTAL_LINES=$(grep -c '[^[:space:]]' "$QUOTES_FILE")
if [ "$TOTAL_LINES" -eq 0 ]; then
    printf "%s" "$DEFAULT" > "$VERSION_FILE"
    exit 0
fi

RANDOM_LINE=$(awk -v n="$TOTAL_LINES" 'BEGIN{srand(); print int(rand()*n)+1}')
RANDOM_QUOTE=$(sed -n "${RANDOM_LINE}p" "$QUOTES_FILE" | tr -d '\r' | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')

if [ -z "$RANDOM_QUOTE" ]; then
    RANDOM_QUOTE="$DEFAULT"
fi

printf "%s" "$RANDOM_QUOTE" > "$VERSION_FILE"