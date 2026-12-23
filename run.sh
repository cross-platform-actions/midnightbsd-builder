#!/bin/bash

set -euo pipefail

name=midnightbsd-4.0.4-x86-64
disk="output/$name.img"

unpack_disk() {
  local gnu_tar
  gnu_tar=$(command -v gtar || echo tar)

  zstd -dc "output/$name.tar.zst" | "$gnu_tar" -x -C output -f -
  mv output/disk.img "$disk"
}

[ -f "$disk" ] || unpack_disk

qemu-system-x86_64 \
  -boot strict=off \
  -machine type=pc \
  -name "$name" \
  -monitor none \
  -device virtio-net,netdev=user.0 \
  -m 4096M \
  -smp 2 \
  -cpu qemu64 \
  -accel hvf \
  -accel kvm \
  -accel tcg \
  -drive if=virtio,file="$disk",cache=writeback,discard=ignore,format=raw \
  -netdev user,id=user.0,hostfwd=tcp::2433-:22,ipv6=off \
  -vnc 127.0.0.1:42 \
  -display cocoa \
  -nographic
