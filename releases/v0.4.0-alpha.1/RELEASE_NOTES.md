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

# v0.4.0-alpha.1 — Permanent flash installation and vendor recovery

[العربية](RELEASE_NOTES.ar.md)

Experimental community pre-release. Physical testing: 25–26 December 2026, one Orange Egypt ZTE ZXHN H168N V3.5.

## Milestone

The project progressed from experimental RAM boot to permanent OpenWrt installation through the original firmware upgrade page. The compact SquashFS layout makes use of the former stock configuration allocation while preserving the bootloader, factory calibration and factory tag. Runtime flash mutations are deliberately blocked.

## Hardware validation

- BL363/364: firmware SHA-256 and header, kernel and rootfs CRC checks passed.
- BL373: all 8,388,608 bytes of installed flash matched the expected image; zero differing bytes.
- BL386: a later full-flash read matched BL373 byte for byte.
- BL375/378: Wi-Fi AP and WWAN, WPA2 association, DHCP, DNS and internet connectivity tested.
- BL382: local TCP receiver throughput PC → router 94.1 Mbps, router → PC 93.4 Mbps; zero reported retransmissions in 20-second tests.
- BL384: 2h20m uptime, 20,964 KiB MemAvailable, no matching OOM, panic or TX timeout messages in the reported log.
- BL390A/391/392: two identical readbacks following Orange recovery. Factory regions and all firmware bytes after the header matched the stock backup. The only differences were 32,755 configuration bytes and six header bytes; the recovery header matched its intended image. This is not a byte-identical full stock restore.

## Release identity

Tested OpenWrt artifact: `H168N-v04-RFI-RO-01-OFFLINE.bin` (6,867,796 bytes).

SHA-256: `52e2260fb02fc7446c6c93543c21d151979303e76f05e53c22fb0861cbd0f291`

The firmware is not an official OpenWrt image. Do not use ordinary sysupgrade for this image. See [installation](INSTALL.md) and [known issues](KNOWN-ISSUES.md).

Thanks to upstream OpenWrt, Linux and CJ DeLisle. See [credits](../../CREDITS.md).
