#!/bin/sh

# Baley Eccles - 652137
# This bash script compresses a specified file using three different compression methods: bzip2, gzip, and zip. It then prints the sizes of the files allowing the user to compare the performance of the algorithms

# Print input file
echo "File: $1"

# Empty string for output
output=""

# Do bzip2
original_size=$(stat -c%s "$1")
bzip2 -k "$1"
compressed_size=$(stat -c%s "$1.bz2")
rm "$1.bz2"
output+="bzip2 $original_size $compressed_size\n"

# Do gzip
original_size=$(stat -c%s "$1")
cp "$1" "$1.tmp"
gzip "$1"
cp "$1.tmp" "$1"
rm "$1.tmp"
compressed_size=$(stat -c%s "$1.gz")
rm "$1.gz"
output+="gzip $original_size $compressed_size\n"

# Do zip
original_size=$(stat -c%s "$1")
zip -q "$1.zip" "$1"
compressed_size=$(stat -c%s "$1.zip")
rm "$1.zip"
output+="zip $original_size $compressed_size\n"

# Print each file and size
echo -e "$output" | column -t
