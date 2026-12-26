# Building H168N OpenWrt v0.4

## Source provenance

The released firmware was constructed from the verified
BL182 persistent read-only build reference.

This directory includes:

- OpenWrt upstream and development base revisions.
- Package feed revisions.
- OpenWrt and kernel configurations.
- Source integration patch.
- Ethernet and SPI flash protection modifications.
- Device tree source.
- Modified hostapd driver source files.
- Tested firmware SHA-256 checksum.

The integration patch has passed an application check
against the recorded OpenWrt upstream baseline.

An independent clean rebuild and bit-for-bit reproduction
have not yet been completed.

## Build overview

1. Obtain OpenWrt source at the revision recorded in
   openwrt-upstream-commit.txt.
2. Apply patches/openwrt-integration.patch.
3. Prepare package feeds using feed-revisions.txt.
4. Use configs/openwrt.config as the OpenWrt build configuration.
5. Prepare the matching hostapd package source.
6. Incorporate the two archived driver source files under
   source/hostapd/src/drivers/ before compiling hostapd.
7. Build the kernel, device tree and SquashFS filesystem.

The integration patch already includes the Ethernet,
SPI protection and filesystem overlay changes.
Do not apply the individual SPI patches again.

The supplied kernel.config records the tested kernel
configuration for reference.

The tested hostapd source revision was 831364bf.

The released installation container was assembled separately
from these kernel, device tree and filesystem components.
Container assembly and independent reproduction remain
to be documented in a public build workflow.

## Safety and privacy

Only source code and generic release material are published.
Original device-specific flash dumps, factory provisioning
data and calibration backups must not be distributed.

The experimental guarded-write patch 305 is not part
of this release.

No ordinary OpenWrt sysupgrade support is claimed.
