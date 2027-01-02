# Known issues — v0.5.0

[العربية](KNOWN-ISSUES.ar.md)

- **Unsupported:** DSL, USB/extroot, WPS pairing and WireGuard. GPIO LED definitions alone do not imply feature support.
- **Compatibility:** one Orange Egypt V3.5 unit tested; FTTH/PPPoE not revalidated in this release.
- **Packages:** official target-specific feed unavailable. Generic snapshot packages may have incompatible versions. Kernel modules need the matching kernel ABI; do not indiscriminately upgrade packages. Available flash and RAM are limited.
- **Reboot:** SPI NOR software-reset warning observed; reboot completed on the tested device.
- **Recovery:** serial-free vendor recovery has not been established; see [recovery](RECOVERY.md).
- **RAM-only:** automatically generated rootfs_data may report a writable MTD flag, but normal SPI-driver-mediated mutations are blocked. Upgrade utilities are disabled. The full flash checksum was unchanged during testing.

See the [roadmap](../../docs/ROADMAP.md) for development plans.
