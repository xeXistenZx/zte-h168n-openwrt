# v0.3.0-alpha.1 — Hardware enablement and USB root

Release date: 2026-11-29
Status: Experimental alpha

## Major improvements since v0.2

### Ethernet

- Near-line-rate Fast Ethernet TCP performance.
- Hardware-assisted RX packet alignment.
- Batched Byte Queue Limits completion accounting.
- CPU-port flow control improvements.
- Reduced software transmit queue count.
- RX interrupt watchdog and NAPI improvements.
- Additional diagnostic and profiling counters.
- Automatic Ethernet startup and late GRO configuration.

Single-client TCP measurements on the USB edition reached
94.1 Mbps from the router and 94.2 Mbps towards the router,
with zero reported retransmissions.

No additional unaligned instructions were recorded during
the final Ethernet regression tests.

### Wireless

- MediaTek MT7603 wireless support.
- Automatic retrieval of original factory calibration data.
- WPA2 access point functionality.
- Wireless WAN connectivity.
- Functional WLAN button.

### Flash protection

The internal SPI NOR is accessed through a restricted
read-only implementation.

Only the factory calibration partition is exposed through MTD.
The calibration retrieved by Linux matched the reference data
from the tested router.

This is software-enforced protection, not a hardware
write-protection guarantee.

### USB edition

A small RAM-loaded bootstrap starts Linux and switches
to an ext4 root filesystem on USB.

Benefits include:

- More available RAM.
- Persistent filesystem storage.
- Additional space for compatible packages.
- A compact 60 MiB installation image.

Configuration and file persistence across reboot were
successfully verified on the USB edition.

### Management interface

LuCI is included and has been used successfully to configure
Ethernet, Wi-Fi and wireless WAN connectivity.

## Release files

- H168N-v03-full-initramfs.bin
- H168N-v03-usb-bootstrap.bin
- H168N-v03-usb-disk.img.gz
- SHA256SUMS

## Source

This release preserves the modified Ethernet source,
OpenWrt integration patch, kernel configuration, package
configuration, feed revisions and bootstrap scripts.

Patch reconstruction has been checked locally.
An independent clean build has not yet been performed.

## Important limitations

This is not official OpenWrt firmware.

No factory or sysupgrade image is provided.
DSL is unsupported.

- A known nonfatal block utility segmentation fault occurs
  during USB-root startup. The root filesystem is already
  mounted successfully, and normal startup continues.
- The power LED remains red during UART-loaded OpenWrt.
- Return to the original ZTE firmware was successfully tested.
- Testing was performed on one physical router.
- Set a root password after initial startup.

See KNOWN-ISSUES.md and VALIDATION.md.

## Acknowledgements

Thanks to the OpenWrt and Linux communities, CJ DeLisle
and contributors to the EcoNet platform and Ethernet driver.

Hardware testing was performed by human contributors,
with technical and documentation assistance from AI tools.
