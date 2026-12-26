<!-- V04-SAFETY-NOTICE -->
> [!WARNING]
> **Important notice — v0.4 experimental release**
>
> Internal flash write protection was deliberately enabled during this
> development stage to validate installation safety, flash integrity
> and preservation of factory data before permitting runtime flash writes.
>
> Configuration changes and installed packages are not retained after restarting.
>
> Development of v0.4.1 is underway to enable persistent configuration
> storage and package installation while maintaining protection
> of critical factory regions.
>
> Restoration to the original Orange firmware has been successfully tested
> using the emergency recovery page and serial access.
> However, the recovery image is not currently publicly available,
> pending permission to redistribute the original firmware.
>
> Users who depend on DSL connectivity or require an immediately
> available rollback option are advised to wait.

<!-- END-V04-SAFETY-NOTICE -->

# OpenWrt for ZTE ZXHN H168N V3.5

[العربية](README.ar.md) | [Downloads](https://github.com/xeXistenZx/zte-h168n-openwrt/releases) | [Contributing](CONTRIBUTING.md)

![Black Orange edition of the ZTE ZXHN H168N V3.5](assets/h168n-v35-black.png)

*AI-generated illustration based on reference photographs of the tested Orange Egypt edition.*

## Project purpose

Giving older and inexpensive routers a second life through open-source software, and encouraging Linux, networking and embedded development in Egypt and the Arabic-speaking community.

## v0.4.0-alpha.1 — Permanent flash installation and vendor recovery

For the first time in this project, OpenWrt has been installed into the router's internal flash using the original Orange firmware upgrade interface. The installed flash matched the expected 8 MiB image byte for byte. Returning to Orange firmware was also physically tested through the bootloader emergency page, with factory data and original firmware payloads preserved.

**Experimental community pre-release; not yet officially supported by OpenWrt.** The firmware boots from internal flash, but configuration changes are currently stored in RAM and lost on reboot. Recovery currently requires serial access. Tested on one Orange Egypt H168N V3.5; other ISP variants and hardware revisions are unverified.

| Feature | Status |
| --- | --- |
| Linux | 6.18.52 |
| Internal flash boot | Working |
| Web installation from tested Orange firmware | Working |
| Ethernet | Four 100 Mbps ports; local TCP ~94 Mbps |
| Wi-Fi | 2.4 GHz AP and wireless WAN tested |
| LuCI | Working |
| Bootloader, factory tag and calibration | Preserved |
| Configuration persistence | Not supported in v0.4 |
| DSL | Not supported |

Available memory was approximately 20–23 MiB during normal installed-system testing. Ethernet results are local endpoint benchmarks, not routing or internet speed guarantees.

## Downloads and documentation

- [GitHub Releases](https://github.com/xeXistenZx/zte-h168n-openwrt/releases)
- [Installation and recovery](releases/v0.4.0-alpha.1/INSTALL.md) · [العربية](releases/v0.4.0-alpha.1/INSTALL.ar.md)
- [Release notes](releases/v0.4.0-alpha.1/RELEASE_NOTES.md) · [العربية](releases/v0.4.0-alpha.1/RELEASE_NOTES.ar.md)
- [Known issues and roadmap](releases/v0.4.0-alpha.1/KNOWN-ISSUES.md) · [العربية](releases/v0.4.0-alpha.1/KNOWN-ISSUES.ar.md)

Use only the matching release image and follow its instructions. Do not upload older RAM images, raw flash dumps, or unrelated firmware through the upgrade interface.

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
