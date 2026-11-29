# OpenWrt for ZTE ZXHN H168N V3.5

[العربية](README.ar.md)

## Project purpose

Giving inexpensive and discarded routers a second life through
OpenWrt, while making Linux, networking and embedded development
more accessible, particularly in Egypt and the Arabic-speaking
community.

This independent community project welcomes contributions,
technical investigations, corrections and testing reports.

## Latest release: v0.3.0-alpha.1

Experimental OpenWrt for the ZTE ZXHN H168N V3.5,
tested on the Orange Egypt hardware variant.

**Do not flash these images to the router's internal flash.**

Both editions require UART and XMODEM to boot.

## What works

| Feature | Status |
| --- | --- |
| Linux kernel | 6.18.52 |
| Four Ethernet ports | Working |
| Ethernet TCP transmit | 94.1 Mbps |
| Ethernet TCP receive | 94.2 Mbps |
| Wi-Fi access point | Working |
| Wireless WAN (WWAN) | Working |
| Internet connectivity | Tested |
| LuCI web interface | Working |
| Automatic factory Wi-Fi calibration | Working |
| USB mass storage | Working |
| USB root filesystem | Working |
| Internal flash installation | NOT supported |

Ethernet measurements were obtained using the USB edition
in controlled single-client TCP tests, with zero reported
retransmissions and no additional unaligned instructions.

## Choose your edition

| | Standalone | USB root |
| --- | --- | --- |
| USB drive required | No | Yes |
| Boot method | UART | UART |
| Configuration storage | RAM | USB |
| Available RAM with Wi-Fi and WWAN | ~11 MiB | ~18.7 MiB |
| Firmware image | ~6.21 MiB | ~3.51 MiB bootstrap |

The USB edition uses a compact 60 MiB disk image.
It is intended to support even small USB drives, provided
their actual capacity is sufficient.

## Downloads and installation

- [GitHub Releases](../../releases)
- [English installation guide](releases/v0.3.0-alpha.1/INSTALL.md)
- [دليل التشغيل بالعربي](releases/v0.3.0-alpha.1/INSTALL.ar.md)
- [Release notes](releases/v0.3.0-alpha.1/RELEASE_NOTES.md)
- [Build instructions](releases/v0.3.0-alpha.1/BUILD.md)
- [Validation results](releases/v0.3.0-alpha.1/VALIDATION.md)
- [Known issues](releases/v0.3.0-alpha.1/KNOWN-ISSUES.md)

## Hardware

- SoC: EcoNet EN751221
- CPU: MIPS 34Kc
- RAM: 64 MiB
- Internal flash: 8 MiB SPI NOR
- Ethernet: Four Fast Ethernet ports
- Wi-Fi: MediaTek MT7603, 2.4 GHz
- USB mass storage support

DSL functionality is not supported by this port.

## Safety

This is experimental firmware, not an official OpenWrt release.

The images are designed for RAM boot without programming
the internal SPI NOR. A restricted read-only interface
provides access to factory Wi-Fi calibration data.

Never use factory upgrade, sysupgrade, flash or erase
commands with these images.

## Future development

The primary objective for v0.4 is to investigate reversible
internal flash installation and restoration of the original
vendor firmware. This is not yet supported.

Other improvements are tracked separately in the development
backlog.

## Source, documentation and contributions

Previous releases and historical investigations are preserved
for educational and development purposes.

- [Technical documentation](docs/README.md)
- [Previous releases](releases/)
- [Credits](CREDITS.md)
- [Contributing](CONTRIBUTING.md)

## Acknowledgements

This project builds upon the work of the OpenWrt and Linux
communities, including CJ DeLisle's EcoNet Ethernet driver:

https://github.com/cjdelisle/econet_eth

ChatGPT (OpenAI) and other AI assistants supported technical
discussion, source development, analysis and documentation.
Physical testing was performed by human contributors.

AI-generated suggestions require independent review and testing.
Attribution does not imply endorsement by upstream developers.
