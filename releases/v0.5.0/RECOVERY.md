# Recovery and return to stock

[العربية](RECOVERY.ar.md)

> [!WARNING]
> Before permanent installation, have a verified private backup, a compatible recovery image and working recovery equipment. If you cannot establish recovery, stay on stock or use the temporary RAM-only edition.

Returning to Orange stock firmware was demonstrated earlier using UART and the bootloader emergency web page. The compatible proprietary Orange recovery image is not distributed; permission is pending. No serial-free method has been established. Reset/WPS cannot be assumed to open the vendor emergency page.

- **Factory reset:** deletes OpenWrt configuration and installed packages, not the firmware itself.
- **RAM-only:** reboot normally returns to the existing flash firmware.
- **Withdrawn v0.4:** ordinary sysupgrade is unsupported. If you already installed it, [open an issue](https://github.com/xeXistenZx/zte-h168n-openwrt/issues) before trying unverified flash writes.
- **Stock restoration:** never upload a raw full-chip dump through a web upgrade page or use ordinary sysupgrade for stock restoration. Keep device-specific bootloader, calibration and provisioning data private. The earlier Orange recovery restored the firmware payloads but regenerated settings; a byte-identical stock restore was not demonstrated.

[Installation guide](INSTALL.md)
