#!/usr/bin/env bash

# Reconstruct the H168N v0.3 USB bootstrap.
# Requires a freshly compiled USB-enabled OpenWrt rootfs.
# Run with sudo to create device nodes and root-owned files.

set -euo pipefail

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 ROOTFS OUTPUT_CPIO"
    exit 1
fi

ROOT=$(realpath "$1")
OUT=$(realpath -m "$2")
HERE=$(cd "$(dirname "$0")" && pwd)

KVER=6.18.52

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT

mkdir -p "$WORK"/{bin,sbin,lib,dev,proc,sys,newroot}
mkdir -p "$WORK/lib/modules/$KVER"

install -m 755 "$HERE/usb-bootstrap-init" "$WORK/init"

cp -a "$ROOT/bin/busybox" "$WORK/bin/"

for applet in cat grep ls mkdir mknod mount sh sleep umount; do
    ln -s busybox "$WORK/bin/$applet"
done

cp -a "$ROOT/sbin/kmodloader" "$WORK/sbin/"

ln -s kmodloader "$WORK/sbin/insmod"
ln -s ../bin/busybox "$WORK/sbin/switch_root"

cp -a "$ROOT/lib/libc.so" "$WORK/lib/"
cp -a "$ROOT/lib/libgcc_s.so.1" "$WORK/lib/"
cp -a "$ROOT/lib/ld-musl-mips-sf.so.1" "$WORK/lib/"
cp -a "$ROOT"/lib/libubox.so* "$WORK/lib/"

for module in \
    usb-common nls_base usbcore \
    xhci-hcd xhci-plat-hcd xhci-mtk-hcd \
    scsi_common scsi_mod sd_mod usb-storage \
    mbcache jbd2 ext4
do
    cp -a "$ROOT/lib/modules/$KVER/$module.ko" \
        "$WORK/lib/modules/$KVER/"
done

mknod -m 600 "$WORK/dev/console" c 5 1
mknod -m 666 "$WORK/dev/null" c 1 3

chown -hR 0:0 "$WORK"

(
    cd "$WORK"
    find . -print0 | cpio --null -o -H newc
) > "$OUT"

echo "Bootstrap created:"
ls -lh "$OUT"
sha256sum "$OUT"
