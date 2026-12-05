#!/bin/sh
# Zip each skill under skills/ into dist/<name>.zip for upload to claude.ai.
# claude.ai expects the skill folder itself at the top level of the archive.
set -eu

root=$(cd "$(dirname "$0")/.." && pwd)
mkdir -p "$root/dist"

for dir in "$root"/skills/*/; do
    name=$(basename "$dir")
    rm -f "$root/dist/$name.zip"
    (cd "$root/skills" && zip -qr "$root/dist/$name.zip" "$name")
    echo "dist/$name.zip"
done
