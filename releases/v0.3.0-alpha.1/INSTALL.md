# H168N V3.5 — OpenWrt v0.3 installation guide

[العربية](INSTALL.ar.md)

## Important warning

These are experimental RAM-boot images.

Do NOT upload them through the original router firmware
upgrade page or use sysupgrade, flash or erase commands.

Tested hardware: ZTE ZXHN H168N V3.5, Orange Egypt variant.
Other hardware revisions may not be compatible.

## What you need

- A compatible H168N router.
- A suitable 3.3V TTL USB-to-UART adapter.
- A computer with an XMODEM-capable serial terminal.
- An Ethernet cable.
- A USB flash drive if using the USB edition.

Disconnect router power before connecting UART.

Connect GND, adapter TX to router RX, and adapter RX
to router TX. Do not connect the adapter's power pin.
Verify the board pinout and signal voltage before connecting.

Serial settings: 115200 baud, 8N1, no flow control.

## Step 1: Choose your edition

### Standalone edition

Download:

- H168N-v03-full-initramfs.bin

This edition runs entirely from RAM. Configuration changes
are lost when the router is restarted.

### USB edition (recommended for extended testing)

Download:

- H168N-v03-usb-bootstrap.bin
- H168N-v03-usb-disk.img.gz

This edition stores its root filesystem on a USB flash drive,
leaving more RAM available for applications.

The USB drive must have at least 62,914,560 bytes of capacity.
A larger USB drive is also suitable.

## Step 2: Prepare the USB drive

Skip this step for the standalone edition.

WARNING: Writing the disk image destroys existing partitions
and data on the selected USB drive.

1. Back up any important files from the USB drive.
2. Open a disk imaging application such as balenaEtcher.
3. Select H168N-v03-usb-disk.img.gz.
4. If required, decompress the file first.
5. Select the correct USB drive.
6. Write the image and allow verification to complete.
7. Safely remove the USB drive from the computer.
8. Insert it into the router.

The image already contains the required ext4 partition.
Do not format it again, even if Windows asks you to.

## Step 3: Start the router

Connect the UART adapter and open the serial terminal.
Power on the router and interrupt automatic boot to
obtain the bldr> bootloader prompt.

## Step 4: Upload OpenWrt

For the standalone edition, enter:

    xmdm 80020000 635A00

Send H168N-v03-full-initramfs.bin using XMODEM.

For the USB edition, enter:

    xmdm 80020000 383100

Send H168N-v03-usb-bootstrap.bin using XMODEM.

Wait until the transfer finishes successfully.

These commands are specific to the files in this release.
Do not reuse their sizes for different firmware versions.

## Step 5: Boot OpenWrt

At the bootloader prompt, enter:

    jump 80020000

Wait for Linux and OpenWrt to finish starting.

The USB edition automatically searches for its prepared
USB root filesystem and switches to it.

If the USB root cannot be found, the bootstrap provides
a diagnostic serial shell.

## Step 6: Open the web interface

1. Connect the computer to an Ethernet port.
2. Set the computer to obtain its IP address automatically.
3. Open http://192.168.1.1 in a web browser.
4. Log in as root.
5. Set a secure administrator password before allowing
   access from other networks.

All four Ethernet ports initially belong to the LAN bridge.

The wireless interface may initially be disabled.
Configure and enable it through LuCI.

## Step 7: Connect to the Internet

Wireless WAN connectivity has been tested.

In LuCI, open Network > Wireless, scan for an existing
wireless network and join it using the correct credentials.

Assign the resulting WWAN interface to the WAN firewall zone.
Check that the upstream and local LAN subnets do not overlap.

You may also configure a local Wi-Fi access point.

The AP and wireless uplink share the same physical radio,
so performance depends on channel congestion and shared airtime.

## Restarting and returning to the original firmware

Neither edition installs OpenWrt into the internal flash.

After a power cycle, normal vendor firmware boot is expected
if the original flash and bootloader settings remain intact.

To start OpenWrt again, repeat the UART upload procedure.

The USB edition is designed to preserve configuration changes
on USB between sessions. Shut down safely or run sync before
disconnecting power.

## Troubleshooting

- Check UART wiring and serial settings.
- Check that the downloaded files match SHA256SUMS.
- Check that you selected the correct firmware edition.
- For USB boot, ensure the prepared drive is connected.
- If LuCI cannot be reached, use the serial console.
- Do not attempt flash installation as a troubleshooting step.

See KNOWN-ISSUES.md for current limitations.
