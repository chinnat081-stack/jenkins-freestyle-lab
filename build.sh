#!/bin/sh
set -eu
test -f index.html
grep -q "Welcome to FAMM" index.html
mkdir -p dist
rm -f dist/site.tar.gz
cp index.html dist/index.html
tar -czf dist/site.tar.gz -C dist index.html
echo "Build and validation completed"
