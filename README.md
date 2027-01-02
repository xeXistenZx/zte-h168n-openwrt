# OpenWrt for ZTE ZXHN H168N V3.5

[العربية](README.ar.md) · [Download v0.5.0](https://github.com/xeXistenZx/zte-h168n-openwrt/releases/tag/v0.5.0) · [Installation](releases/v0.5.0/INSTALL.md)

An independent community project giving older routers a second life with OpenWrt and encouraging open-source development in Egypt and the Arabic-speaking community.

![ZTE ZXHN H168N V3.5, Orange Egypt edition](assets/h168n-v35-black.png)

*AI-generated illustration based on photographs of the tested model.*

## Current release — v0.5.0

Experimental pre-release, not official OpenWrt. Tested on one Orange Egypt H168N V3.5 (EcoNet EN751221, 64 MiB RAM, 8 MiB flash). Other revisions and ISP variants are unverified.

| Feature | Status |
| --- | --- |
| Linux | 6.18.52 |
| Ethernet | 1 WAN, 3 LAN (100 Mbps ports) |
| Wi-Fi | Access point and wireless client |
| Flash edition | Persistent settings and packages; 1,280 KiB overlay |
| LuCI | Web administration, guarded upgrades and package manager (feed limitations) |
| Buttons and LEDs | WLAN toggle, WLAN LED, WAN link/activity LED; Reset reboots or restores defaults |
| RAM-only edition | Temporary UART/XMODEM boot |
| Not included | DSL, USB/extroot, WPS pairing, WireGuard |

## Get started

Choose the correct image in the [installation guide](releases/v0.5.0/INSTALL.md), verify its checksum and read the [recovery requirements](releases/v0.5.0/RECOVERY.md) before installing.

> [!WARNING]
> Permanent installation requires a verified backup and working recovery method. Direct stock-to-v0.5 installation of the final image has not been tested. Never flash the RAM-only image. The withdrawn **v0.4** release cannot be upgraded using ordinary sysupgrade; see [recovery](releases/v0.5.0/RECOVERY.md). The proprietary Orange recovery image is not distributed.

- [Release notes and test results](releases/v0.5.0/RELEASE_NOTES.md)
- [Known issues](releases/v0.5.0/KNOWN-ISSUES.md)
- [Hardware, development, source and research](docs/README.md)

## Contributing

Feedback, tests, translations and patches are welcome through [Issues](https://github.com/xeXistenZx/zte-h168n-openwrt/issues) or pull requests. Include hardware revision, ISP variant, firmware version, relevant logs and steps to reproduce. Redact credentials and device identifiers; distinguish observations from hypotheses. Verify changes on authorised hardware.

## Acknowledgements

Thanks to the OpenWrt and Linux communities and CJ DeLisle for the [EcoNet Ethernet driver](https://github.com/cjdelisle/econet_eth). Research, code and documentation were AI-assisted; physical tests were performed by the maintainer. Attribution does not imply endorsement.
