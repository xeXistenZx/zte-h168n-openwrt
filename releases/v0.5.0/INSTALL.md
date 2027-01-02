# H168N V3.5 — v0.5.0 installation

[العربية](INSTALL.ar.md)

> [!WARNING]
> Experimental community firmware for the tested Orange
> Egypt ZTE ZXHN H168N V3.5. Not an official OpenWrt release. Use only hardware you own or are authorised to modify.
>
> Read the [recovery requirements](RECOVERY.md) first. Do not install permanent firmware without a verified
> backup and a working recovery procedure.
> DSL functionality is unsupported.

## Choose the correct image

| Image | Purpose |
| --- | --- |
| `H168N-V35-v0.5-Flash-native.bin` | Native-format persistent firmware |
| `H168N-V35-v0.5-Flash-sysupgrade.bin` | Upgrading compatible H168N OpenWrt builds |
| `H168N-V35-v0.5-initramfs-RAM-ONLY.bin` | Temporary UART RAM boot |

[Download firmware](https://github.com/xeXistenZx/zte-h168n-openwrt/releases/tag/v0.5.0) and verify it against [SHA256SUMS](SHA256SUMS).

On Linux, with all three binaries and the checksum file in the same directory, run:

    sha256sum -c SHA256SUMS

## RAM-only edition

Use a verified 3.3V TTL UART adapter and an XMODEM-capable
serial terminal.

Disconnect router power before connecting UART.
Connect GND, TX and RX correctly. Do not connect VCC.
Verify board pinout and signal voltage.

Serial settings: 115200 baud, 8N1, no flow control.

Interrupt automatic boot to obtain the bldr> prompt.

For the exact v0.5 RAM-only image:

    xmdm 80020000 6395A5

Send H168N-V35-v0.5-initramfs-RAM-ONLY.bin
using XMODEM.

After successful transfer:

    jump 80020000

The image size is 6,526,373 bytes (0x6395A5).
Never reuse this size for a different image.

Connect your computer to a LAN port and access:

    http://192.168.1.1

Set a root password before connecting to other networks.

Settings are temporary and lost on reboot.
Normal boot from the previously installed flash firmware
resumes after a restart.

Never flash the RAM-only image.

## Upgrade an existing compatible Flash edition

Use the Flash-sysupgrade image through LuCI:

System > Backup / Flash Firmware.

Back up your settings and upload the matching image.
A clean installation with Keep settings unchecked is
recommended for the development release transition.

Proceed only if the compatibility check succeeds.
Never force a rejected image.

Do not interrupt power during installation.

Ordinary sysupgrade from the withdrawn v0.4 read-only
release is not supported.

## Installation from stock firmware

The native image uses the established native container
format. Earlier project versions were installed through
the tested Orange firmware upgrade interface.

The exact final RC2B image was tested through OpenWrt
sysupgrade, not through a fresh stock installation.

Stock-to-v0.5 installation is therefore experimental.
Do not attempt it without a verified recovery method.
Never force an image rejected by the vendor updater.

If you do not have the equipment or recovery image,
use the RAM-only edition or remain on stock firmware.

## After installation

- Connect through a LAN port.
- Open http://192.168.1.1.
- Set a secure root password immediately.
- Configure WAN and Wi-Fi as required.

One Ethernet port is configured as WAN.
The remaining three are LAN.

See [recovery](RECOVERY.md) and [known issues](KNOWN-ISSUES.md).
