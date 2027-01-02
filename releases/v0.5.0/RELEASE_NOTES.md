# v0.5.0 — Persistent Flash and RAM-only Edition

[العربية](RELEASE_NOTES.ar.md) · [Download](https://github.com/xeXistenZx/zte-h168n-openwrt/releases/tag/v0.5.0)

Released 1 January 2027 as an experimental community pre-release. Tested on one Orange Egypt H168N V3.5; Linux 6.18.52.

## What's new since v0.4

- Persistent configuration and package installation (1,280 KiB overlay; about 1 MiB free after reset).
- Guarded firmware upgrades through LuCI on compatible Flash builds, with factory regions protected.
- Factory-derived MAC, corrected WAN/LAN mapping, GPIO LEDs and WLAN LED polarity.
- WAN link/activity LED, WLAN button and standard physical reset (short press reboots; hold at least five seconds to reset).
- Protected temporary RAM-only image.

## Hardware validation

| Test | Result |
| --- | --- |
| RC2A runtime | 100 h 47 min; no matching kernel error messages in reported audit |
| RC2A internet speed test | 76.36 Mbps down / 69.51 Mbps up |
| Network | WAN reconnect, WLAN switch and LED tested; DDNS survived reboot |
| RC2B upgrade/reset | Installed rootfs and factory region checksums verified; physical factory reset removed test marker and preserved packaged reset handler |
| RAM-only | Ethernet internet connectivity; 8 MiB flash checksum unchanged during test; persistent Flash edition booted again afterward |

Tests are version-specific, not certification of other devices or production stability. The exact final native image was tested via compatible OpenWrt upgrade, not a new installation from stock.

## Files and documentation

- [Installation and image selection](INSTALL.md)
- [Recovery](RECOVERY.md) — required before permanent installation; ordinary sysupgrade from withdrawn v0.4 is unsupported.
- [Known issues](KNOWN-ISSUES.md)
- [Build and source provenance](BUILD.md)
- [Firmware checksums](SHA256SUMS) · [Source checksum](SOURCE-SHA256SUMS)

Never flash the RAM-only image. Verify checksums before use.
