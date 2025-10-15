#!/bin/sh

echo "File: $1"

output=""

original_size=$(stat -c%s "$1")
bzip2 -k "$1"
compressed_size=$(stat -c%s "$1.bz2")
rm "$1.bz2"
output+="bzip2 $original_size $compressed_size\n"

original_size=$(stat -c%s "$1")
gzip -k "$1"
compressed_size=$(stat -c%s "$1.gz")
rm "$1.gz"
output+="gzip $original_size $compressed_size\n"

original_size=$(stat -c%s "$1")
zip -q "$1.zip" "$1"
compressed_size=$(stat -c%s "$1.zip")
rm "$1.zip"
output+="zip $original_size $compressed_size\n"

echo -e "$output" | column -t
