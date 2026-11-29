#!/usr/bin/env bash

# H168N v0.3 USB root filesystem image builder.
# Creates a disk image, not a physical USB installation.
# Requires root privileges.

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: sudo $0 ROOTFS OUTPUT.img"
    exit 1
fi

if [ "$(id -u)" -ne 0 ]; then
    echo "Run this script with sudo."
    exit 1
fi

ROOT=$(realpath "$1")
OUT=$(realpath -m "$2")
HERE=$(cd "$(dirname "$0")" && pwd)

if [ -e "$OUT" ] || [ -L "$OUT" ]; then
    echo "Refusing to overwrite an existing destination."
    exit 1
fi

if [ ! -x "$ROOT/bin/sh" ] ||
   [ ! -x "$ROOT/sbin/init" ]; then
    echo "Invalid OpenWrt root filesystem."
    exit 1
fi

WORK=$(mktemp -d)
STAGE="$WORK/rootfs"
MNT="$WORK/mnt"
LOOP=""

cleanup() {
    if mountpoint -q "$MNT"; then
        umount "$MNT" || return 1
    fi

    if [ -n "$LOOP" ]; then
        losetup -d "$LOOP" || return 1
    fi

    rm -rf "$WORK"
}

trap cleanup EXIT

mkdir -p "$STAGE" "$MNT"

echo "Preparing root filesystem..."

cp -a "$ROOT/." "$STAGE/"

cp -a "$HERE/../usb-rootfs-overlay/." "$STAGE/"

printf '%s\n' \
'H168N_USBROOT_cc46032f-4334-4979-8d4c-7882d2865df8' \
> "$STAGE/etc/h168n-usbroot-id"

# Correct build-host ownership inherited from OpenWrt.
BUILD_UID=$(stat -c %u "$ROOT")
BUILD_GID=$(stat -c %g "$ROOT")

if [ "$BUILD_UID" -ne 0 ]; then
    find "$STAGE" -xdev -uid "$BUILD_UID" \
        -exec chown -h 0 {} +
fi

if [ "$BUILD_GID" -ne 0 ]; then
    find "$STAGE" -xdev -gid "$BUILD_GID" \
        -exec chgrp -h 0 {} +
fi

chmod 755 "$STAGE/bin" "$STAGE/etc"
chmod 644 "$STAGE/etc/passwd"
chmod 600 "$STAGE/etc/shadow"
chmod 700 "$STAGE/root"
chmod 644 "$STAGE/etc/config/fstab"
chmod 644 "$STAGE/etc/h168n-usbroot-id"

chown 0:0 \
    "$STAGE/etc/config/fstab" \
    "$STAGE/etc/h168n-usbroot-id"

find "$STAGE" -xdev -type f -gid 0 -perm /020 \
    -exec chmod g-w {} +

find "$STAGE" -xdev -type d -gid 0 -perm /020 \
    ! -perm -1000 -exec chmod g-w {} +

echo "Creating 60 MiB disk image..."

IMAGE="$WORK/h168n.img"

truncate -s 60M "$IMAGE"

printf 'label: dos\nunit: sectors\n\nstart=2048, type=83\n' |
    sfdisk "$IMAGE"

LOOP=$(losetup --find --show --partscan "$IMAGE")

PART="${LOOP}p1"

for i in $(seq 1 10); do
    [ -b "$PART" ] && break
    sleep 1
done

[ -b "$PART" ] || {
    echo "Loop partition not found."
    exit 1
}

mkfs.ext4 -F -b 4096 -m 0 \
    -L H168N_ROOT -d "$STAGE" "$PART"

e2fsck -fn "$PART"

mount -t ext4 -o ro,noload "$PART" "$MNT"

echo "=== Root marker ==="
cat "$MNT/etc/h168n-usbroot-id"

echo "=== Filesystem configuration ==="
cat "$MNT/etc/config/fstab"

echo "=== Filesystem usage ==="
df -h "$MNT"

umount "$MNT"
losetup -d "$LOOP"
LOOP=""

cp --no-clobber "$IMAGE" "$OUT"

echo "=== Completed image ==="
ls -lh "$OUT"
sha256sum "$OUT"

echo "Compress with:"
echo "gzip -1 -k \"$OUT\""
