<!-- V04-SAFETY-NOTICE -->
> [!WARNING]
> The experimental v0.4 release has been withdrawn.
> Its runtime flash-write restrictions prevent ordinary
> firmware upgrades.
>
> v0.5.0 introduces persistent storage and guarded upgrades.
> Do not attempt ordinary sysupgrade from v0.4.
>
> Vendor recovery requires appropriate equipment and a
> compatible recovery image. The proprietary Orange
> recovery image is not currently distributed.
<!-- END-V04-SAFETY-NOTICE -->

# OpenWrt for ZTE ZXHN H168N V3.5

[العربية](README.ar.md) | [Downloads](https://github.com/xeXistenZx/zte-h168n-openwrt/releases) | [Contributing](CONTRIBUTING.md)

![Black Orange edition of the ZTE ZXHN H168N V3.5](assets/h168n-v35-black.png)

*AI-generated illustration based on reference photographs of the tested Orange Egypt edition.*

## Project purpose

Giving older and inexpensive routers a second life through open-source software, and encouraging Linux, networking and embedded development in Egypt and the Arabic-speaking community.

## v0.5.0 — Persistent Flash and RAM-only editions

Experimental community pre-release, not official OpenWrt.

The New Year release introduces persistent configuration,
package installation, guarded firmware upgrades, working
status LEDs and physical factory reset.

| Feature | Status |
| --- | --- |
| Linux | 6.18.52 |
| Persistent flash installation | Working |
| Writable overlay | 1,280 KiB |
| LuCI sysupgrade | Tested on compatible development builds |
| Ethernet | WAN and three LAN ports |
| Wi-Fi | AP and wireless WAN |
| WLAN button and LED | Working |
| Factory reset | Working |
| LuCI package manager | Working, with feed limitations |
| RAM-only edition | Available |
| DSL | Unsupported |
| USB, extroot and WPS | Deferred |

RC2A was tested for 100 hours and 47 minutes of continuous
operation. RC2B includes the permanently integrated
factory reset handler.

Tested on one Orange Egypt H168N V3.5.
Other variants remain unverified.

## Downloads and documentation

- [GitHub Releases](https://github.com/xeXistenZx/zte-h168n-openwrt/releases)
- [Installation](releases/v0.5.0/INSTALL.md) · [العربية](releases/v0.5.0/INSTALL.ar.md)
- [Release notes](releases/v0.5.0/RELEASE_NOTES.md) · [العربية](releases/v0.5.0/RELEASE_NOTES.ar.md)
- [Recovery](releases/v0.5.0/RECOVERY.md)
- [Known issues](releases/v0.5.0/KNOWN-ISSUES.md)

Verify the image and read the recovery requirements before
attempting permanent installation. Never flash a RAM-only image.

## Hardware

EcoNet EN751221 (MIPS 34Kc), 64 MiB RAM, 8 MiB SPI NOR, four Fast Ethernet ports, MediaTek MT7603 Wi-Fi and USB host. Black and white cases and several ISP-branded editions exist; colour alone does not establish compatibility.

## Development history

![Ethernet development across releases](assets/h168n-ethernet-development.png)

- [v0.1a](https://github.com/xeXistenZx/zte-h168n-openwrt/releases/tag/v0.1a): early RAM boot and Ethernet investigation (approximately 3.85 Mbps in early tests).
- [v0.2.0-alpha.1](releases/v0.2.0-alpha.1/RELEASE_NOTES.md): integrated Ethernet and USB detection; approximately 68 Mbps local TCP.
- [v0.3.0-alpha.1](releases/v0.3.0-alpha.1/RELEASE_NOTES.md): near-line-rate Ethernet, Wi-Fi, LuCI, calibration retrieval and USB-root edition.
- v0.4: internal flash installation and audited return to stock.

Earlier RAM-only releases remain available and retain their original safety instructions. See the [historical documentation](docs/README.md).

## Acknowledgements

Thanks to the OpenWrt and Linux communities and CJ DeLisle for the [EcoNet Ethernet driver](https://github.com/cjdelisle/econet_eth). Physical testing is performed by human contributors, with AI assistance in research, code and documentation. Attribution does not imply endorsement. See [credits](CREDITS.md).
