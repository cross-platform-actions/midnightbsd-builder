#!/usr/bin/env sh

set -eux

if [ $# -ne 1 ]; then
  echo "Usage: $0 <raw image>" >&2
  exit 1
fi

RAW_IMAGE="$1"
BUNDLE="${RAW_IMAGE%.img}.tar.zst"
TAR="${RAW_IMAGE%.img}.tar"
ZSTD_DEFAULT_MAX_WINDOW_LOG=27

bundle_image() {
  local gnu_tar
  gnu_tar=$(command -v gtar || echo tar)

  "$gnu_tar" --sparse --transform 's|.*|disk.img|' \
    -C "$(dirname "$RAW_IMAGE")" -cf "$TAR" "$(basename "$RAW_IMAGE")"
  zstd -19 --long="$ZSTD_DEFAULT_MAX_WINDOW_LOG" -T0 --rm -f -o "$BUNDLE" "$TAR"
}

bundle_image
rm "$RAW_IMAGE"
ls -l "$BUNDLE"
