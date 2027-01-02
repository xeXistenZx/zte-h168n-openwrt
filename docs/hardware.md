# Hardware reference

Tested unit: ZTE ZXHN H168N V3.5, Orange Egypt. Other revisions, board colours and ISP variants are not validated.

| Component | Tested hardware |
| --- | --- |
| SoC | EcoNet EN751221, MIPS 34Kc |
| RAM | 64 MiB |
| Flash | 8 MiB SPI NOR (Winbond W25Q64) |
| Ethernet | Four Fast Ethernet sockets; v0.5 uses one WAN and three LAN |
| Wireless | MediaTek MT7603 |
| USB | Host port present; USB/extroot not included in v0.5 |
| Serial | 3.3 V TTL UART, 115200 8N1, no flow control; verify pinout |
| DSL | Unsupported by this OpenWrt port |

## v0.5 Flash layout

| Region | Start | Size |
| --- | --- | --- |
| Bootloader | 0x000000 | 128 KiB |
| Factory calibration | 0x020000 | 64 KiB |
| Factory tag | 0x030000 | 64 KiB |
| Kernel/native header | 0x040000 | 2,688 KiB |
| SquashFS/rootfs partition | 0x2e0000 | 5,248 KiB |
| Writable overlay (within rootfs) | 0x6c0000 | 1,280 KiB |

For the final image, rootfs_data is a child of rootfs, not additional flash. Factory data is device-specific; never distribute private backups or use another device's calibration. See [build details](../releases/v0.5.0/BUILD.md) and [recovery](../releases/v0.5.0/RECOVERY.md). The older [hardware findings](research/early-development/hardware.md) are historical.
