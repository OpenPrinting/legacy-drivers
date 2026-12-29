#!/bin/sh
# Prepare the original HPLIP source for building.
#
# Usage: prepare-source.sh <hplip-source-directory>
#
# Removes the proprietary and prebuilt binaries which HP ships in the source
# tarball and applies the patches in the order given in patches/series.
set -eu

if [ $# -ne 1 ] || [ ! -f "$1/hplip.conf.in" ]; then
    echo "Usage: $0 <hplip-source-directory>" >&2
    exit 1
fi

patches=$(cd "$(dirname "$0")/patches" && pwd)
cd "$1"

# Parts of HP's proprietary plugin and the closed-source image processor
rm -f prnt/plugins/*.so prnt/hpcups/libImageProcessor-*.so
# Prebuilt x86_64 program, its source is FindPPD.cpp
rm -f locatedriver

# Fail if a new HPLIP version comes with other compiled files
binaries=$(find . -type f -exec sh -c '
    for file; do
        [ "$(head -c 4 "$file" | od -An -tx1 | tr -d " \n")" = 7f454c46 ] && echo "$file"
    done; true' sh {} +)
if [ -n "$binaries" ]; then
    echo "Unknown binaries in the source, please check them:" >&2
    echo "$binaries" >&2
    exit 1
fi

# The patches expect uncompressed PPD files
find . -name '*.ppd.gz' -exec gunzip -f {} +

grep -v '^#' "$patches/series" | while read -r name; do
    echo "Applying $name"
    patch -p1 -f -s --no-backup-if-mismatch < "$patches/$name"
done
