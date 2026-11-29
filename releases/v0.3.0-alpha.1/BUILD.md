# Building H168N OpenWrt v0.3

## Reproducibility status

The source integration patch was applied successfully
against the recorded OpenWrt baseline using a temporary
Git index.

The reconstructed tracked source matched the development
working tree.

An independent clean build has not yet been completed.
Bit-for-bit reproducibility is not claimed.

## Requirements

An Ubuntu or compatible Linux build host with the usual
OpenWrt build dependencies, Git, Python, cpio, gzip,
util-linux and e2fsprogs.

## 1. Obtain source

Clone the project repository:

    git clone https://github.com/xeXistenZx/zte-h168n-openwrt.git

Set the release source directory:

    V="$(realpath zte-h168n-openwrt/releases/v0.3.0-alpha.1)"

Clone OpenWrt:

    git clone https://github.com/openwrt/openwrt.git
    cd openwrt

Check out the recorded baseline:

    git checkout "$(cat "$V/openwrt-upstream-commit.txt")"

## 2. Apply the integration patch

    git apply --check "$V/patches/openwrt-integration.patch"
    git apply "$V/patches/openwrt-integration.patch"

The integration patch already includes the Ethernet driver
patch and SPI read-only protection patch.

Do not apply the separately supplied individual patches
a second time.

The standalone driver source copies are provided for
inspection, attribution and further development.

## 3. Install the complete filesystem overlay

    mkdir -p files
    cp -a "$V/files/." files/

This includes the Ethernet startup configuration, late
GRO configuration and restricted RESET handler.

## 4. Prepare and pin package feeds

    ./scripts/feeds update -a

    while read -r feed revision; do
        git -C "feeds/$feed" checkout "$revision" || exit 1
    done < "$V/feed-revisions.txt"

    ./scripts/feeds update -i
    ./scripts/feeds install -a

## 5. Build the standalone edition

    cp "$V/configs/standalone.config" .config
    make defconfig
    make -j2 V=s

Expected firmware:

    bin/targets/econet/en751221/openwrt-econet-en751221-zte_h168n-v3.5-initramfs-kernel.bin

Preserve this file before building another edition.

## 6. Build the USB-enabled root filesystem

    cp "$V/configs/usb-rootfs.config" .config
    make defconfig
    make -j2 V=s

Expected root filesystem:

    build_dir/target-mips_24kc_musl/root-econet

Preserve this filesystem before changing the configuration.

The USB root must contain the marker expected by the
bootstrap initialization script.

The USB-specific fstab overlay must also be included.

## 7. Construct the USB bootstrap

The supplied build-bootstrap.sh script reconstructs the
minimal bootstrap from the compiled USB-enabled rootfs.

    ROOT="$PWD/build_dir/target-mips_24kc_musl/root-econet"
    BOOT="$PWD/h168n-bootstrap.cpio"

    sudo bash "$V/scripts/build-bootstrap.sh" "$ROOT" "$BOOT"

Restore the bootstrap configuration:

    cp "$V/configs/usb-bootstrap.config" .config

Set CONFIG_EXTERNAL_CPIO to the absolute path of the
newly generated bootstrap archive.

Then run:

    make defconfig
    make -j2 V=s

Preserve the resulting H168N initramfs kernel binary.

The original tested release reused previously validated
bootstrap userspace binaries with newly compiled matching
kernel modules.

Reconstruction with freshly compiled userspace requires
independent hardware validation.

## 8. Construct the USB disk image

The USB distribution image uses:

- Total size: 60 MiB.
- MBR partition table.
- Partition start: sector 2048.
- One ext4 partition.
- Filesystem label: H168N_ROOT.
- Correct root ownership and filesystem permissions.
- USB-root identification marker.
- USB-specific fstab.

Use the supplied USB image construction script.

## Important notes

Do not mix kernel modules from different kernel builds.

Verify module compatibility, file ownership, root marker,
startup scripts and filesystem integrity before testing.

Only the ZTE H168N V3.5 image is intended for this project.
The restricted SPI controller changes can also affect
other devices built from the modified EcoNet target.

Do not distribute or use the other target device images.

All H168N v0.3 firmware images are RAM-boot images.

Never flash these files to the router's internal storage.

## USB image construction command

From the OpenWrt source directory, after building the
USB-enabled root filesystem:

    ROOT="$PWD/build_dir/target-mips_24kc_musl/root-econet"

    sudo bash "$V/scripts/build-usb-image.sh" \
        "$ROOT" "$PWD/H168N-v03-usb-disk.img"

    gzip -1 -k H168N-v03-usb-disk.img

The script creates an image file only and refuses to
overwrite an existing destination.

The root identification marker is automatically included.

The reconstruction scripts have been prepared from the
development procedure but have not yet undergone an
independent end-to-end build and hardware validation.

Filesystem UUIDs, timestamps and archive metadata can
differ between builds.
