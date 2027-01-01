# ZTE ZXHN H168N V3.5 — OpenWrt v0.5.0

Released: 1 January 2027

Experimental community firmware.
Not an official OpenWrt release.

## Supported hardware

- ZTE ZXHN H168N V3.5
- Tested on one Orange Egypt hardware unit
- EcoNet EN751221 SoC
- MIPS processor
- 64 MiB RAM
- 8 MiB SPI NOR flash
- Linux 6.18.52

Other hardware revisions and ISP variants have not been
validated for this release.

## Major improvements

- Permanent OpenWrt installation
- Writable persistent configuration storage
- Guarded firmware upgrade implementation
- LuCI firmware upgrades
- LuCI package manager
- Ethernet WAN and three LAN ports
- Wi-Fi access point and wireless client functionality
- Corrected WLAN LED polarity
- WAN link and activity LED
- GPIO LED definitions
- Functional WLAN button
- Short reset-button press for reboot
- Long reset-button press for factory reset
- Preservation of bootloader and factory regions during
  the tested upgrade and reset operations

## Available images

### Flash native

H168N-V35-v0.5-Flash-native.bin

Native-format persistent firmware for the supported
installation workflow.

The exact final RC2B image was validated through an
OpenWrt upgrade. Direct installation of this exact image
from every vendor firmware has not been validated.

### Flash sysupgrade

H168N-V35-v0.5-Flash-sysupgrade.bin

Contains the native firmware with OpenWrt upgrade metadata.

For compatible existing OpenWrt installations using
the supported H168N upgrade implementation.

Do not use this to upgrade the withdrawn read-only v0.4
release through ordinary sysupgrade.

### RAM-only initramfs

H168N-V35-v0.5-initramfs-RAM-ONLY.bin

For temporary UART/XMODEM RAM boot only.

DO NOT FLASH THIS IMAGE.

Normal SPI-driver-mediated flash mutations are blocked.
Firmware upgrade utilities are disabled.

The automatically generated rootfs_data MTD partition
may report a writable flag, but the SPI driver retains
its read-only enforcement.

## Hardware validation

- RC2A continuous uptime: 100 hours and 47 minutes.
- RC2A internet speed test: 76.36 Mbps download,
  69.51 Mbps upload.
- WAN cable disconnection and reconnection tested.
- WLAN button and LED tested.
- DDNS packages installed and retained after reboot.
- Factory reset tested through the shell and physical button.
- RC2B factory reset handler retained after reset.
- Bootloader, calibration and factory tag checksums verified.
- RAM-only boot and Ethernet internet connectivity tested.
- Entire 8 MiB flash checksum unchanged during RAM testing.
- Return from RAM boot to persistent Flash edition verified.

Flash overlay capacity: 1,280 KiB.
Approximately 1 MiB was available after factory reset
on the tested device.

## Known limitations

- DSL modem functionality is unsupported.
- USB and extroot are deferred.
- WPS pairing is deferred.
- WireGuard is not included.
- DSL, USB and WPS LED definitions do not imply that
  the corresponding functionality is available.
- FTTH/PPPoE regression testing was deferred for this release.
- The unofficial target-specific package repository is
  unavailable from the official OpenWrt snapshot servers.
- Generic snapshot packages may have version incompatibilities.
- Kernel modules must match the firmware's kernel ABI.
- Do not perform indiscriminate package upgrades.
- Limited RAM and flash constrain additional applications.
- A SPI NOR software-reset warning has been observed
  during reboot, although reboot completed successfully
  on the tested device.
- Serial-free emergency recovery is not established.

## Installation warning

Firmware installation carries a risk of rendering the
router unusable.

Before attempting permanent installation, verify the
hardware revision, obtain a suitable recovery image,
make a verified backup and establish a working recovery
procedure with the necessary equipment.

Do not assume that the reset or WPS button can activate
the vendor bootloader emergency web interface.

Proprietary vendor recovery firmware and device-specific
factory backups are not included.

Always verify SHA256SUMS before using any release artifact.

## Development status

This release remains an independent community project.
Official OpenWrt inclusion is a future objective.

## Acknowledgements

Thanks to the OpenWrt and Linux communities and
CJ DeLisle for their foundational EcoNet development.
