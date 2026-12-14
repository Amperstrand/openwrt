#!/bin/sh
# Merge the tracked text overlay (overlay-nr7102-dev/) and the vendor
# files (overlay-nr7102-bin/, gitignored) into overlay-nr7102-root/ and
# point the build tree's "files" symlink at it. Run from the top of the
# build tree.
set -e

dev=overlay-nr7102-dev
bin=overlay-nr7102-bin
root=overlay-nr7102-root

[ -d "$bin" ] || { echo "$bin is missing, see $dev/README.md" >&2; exit 1; }

rm -rf "$root"
mkdir -p "$root"
cp -a "$dev/etc" "$root/"
cp -a "$bin/." "$root/"
rm -f files
ln -s "$root" files
echo "files -> $root"
