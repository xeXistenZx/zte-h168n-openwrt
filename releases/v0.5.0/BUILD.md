# Building H168N OpenWrt v0.5.0

## Source baseline

OpenWrt development revision:
a19275e33151e21a3155c440918272cce29017ed

Kernel: Linux 6.18.52

Compiler: OpenWrt GCC 14.4.0

Ethernet driver revision: df20a054 with local modifications.

## Source archive

The separately distributed source snapshot contains:

- Committed OpenWrt source baseline.
- Local tracked source modifications.
- Additional kernel patches numbered 302 through 318.
- Ethernet driver source and final integration patch.
- Effective SPI driver and flash-management source.
- Archived hostapd driver source candidates.
- Flash and RAM-only configurations.
- Exact final device tree sources and binaries.
- Root filesystem integration files.
- Firmware upgrade utility sources.
- Host-side validation tools.
- Build provenance and checksums.

The source snapshot is an engineering reference.
A complete independent clean rebuild has not yet
been demonstrated.

## Flash edition build sequence

The tested firmware was constructed through the
following development checkpoints:

1. BL698: compact kernel and standard package compilation.
2. BL700: persistent root filesystem integration.
3. BL701: kernel and device tree artifact preservation.
4. BL702: native container construction.
5. BL707: restoration of the verified RC1 hardware layout
   with LED corrections only.
6. BL708: corrected RC2A native container.
7. BL732: permanent standard factory-reset handler.
8. BL733: final RC2B native and sysupgrade images.

The final Flash device tree is device-tree/flash.dtb,
not the earlier experimental device tree in the
OpenWrt working tree.

Use the recorded Flash configuration and matching
package feed revisions.

The local source modifications and individual kernel
patches need to be integrated into the recorded source
baseline. Do not apply overlapping patches twice.

The original OpenWrt build used:

    make target/linux/compile
    make package/compile
    make package/install

The integrated root filesystem used SquashFS with:

    -nopad -noappend -root-owned
    -comp xz -b 524288
    -Xpreset 9 -Xe
    -Xlc 0 -Xlp 2 -Xpb 2
    -no-xattrs

## Native image format

Flash size: 0x800000 bytes.

Reserved factory region: 0x000000 to 0x03ffff.

Native firmware base: 0x040000.

Kernel partition size: 0x2a0000 bytes.

Root filesystem start: 0x2e0000.

Final overlay start: 0x6c0000.

The native container uses a 256-byte header, an outer
LZMA-compressed boot payload, padding and SquashFS.

The inner compressed kernel uses XZ/LZMA2.

The sysupgrade image adds OpenWrt fwtool metadata
to the native container.

Image reconstruction must preserve the established
partition boundaries and header checksums.

## RAM-only build sequence

1. BL744: construct the protected RAM root filesystem
   and read-only device tree.
2. BL745: compile the initramfs kernel with the
   matching CPIO archive.
3. BL746C: verify the compressed kernel and append
   the protected device tree.

The RAM-only image is a compressed bootable kernel
with an embedded root filesystem and appended DTB.

It is not a native flash installation container.

## Upgrade utility reproduction

The following exact binary reproductions were verified
using GCC 14.4.0 and compiler flags -Os -s:

- h168n-commit, source BL449.
- h168n-preflight, source BL432.

The archived h168n-check-image executable from BL653
also matches the executable in the released filesystem.

## Reproducibility status

Individual firmware components, final container contents,
hardware operation and upgrade utility identity were verified.

Complete automated source-to-firmware reproduction is
still a future objective.

Do not publish private SPI flash backups, device-specific
calibration, factory provisioning or proprietary stock
firmware as part of a source distribution.

## Container reproduction verified

BL754F reproduced the final RC2B native container
and the RAM-only image byte for byte using the
archived build components.

The public source archive includes the reusable
offline native container assembly tool under
tools/assemble-native.py.

Full independent clean-build reproducibility is
not yet claimed.
