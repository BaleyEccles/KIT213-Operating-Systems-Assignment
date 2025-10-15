#!/bin/sh

FILE="./teledir.txt"

while IFS= read -r line; do
    LOWER_INPUT=$(echo "$1" | awk '{print tolower($1)}')
    LOWER_LINE=$(echo "$line" | awk '{print tolower($0)}')
    LOWER_FIRST_NAME=$(echo "$LOWER_LINE" | awk '{print tolower($1)}')


done < "$FILE"
