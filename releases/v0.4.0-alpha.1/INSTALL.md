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

# v0.4 — Installation and recovery

[العربية](INSTALL.ar.md)

**Experimental firmware. Read the limitations first.** Configuration changes are volatile. Recovery currently requires serial access, so do not proceed without an appropriate recovery plan. Test only on hardware you own or are authorised to modify. Only the Orange Egypt H168N V3.5 variant has been physically validated. Keep a verified, private full original flash backup and a compatible recovery image.

## Install from the tested Orange firmware

1. Download the v0.4 flash-installation image from this release, and verify its SHA-256 against the release checksum file. Do not use a previous RAM-only image.
2. Connect a PC directly to an Ethernet LAN port and use the stock web interface (normally http://192.168.1.1). Keep the router powered throughout the update.
3. Sign in to the administrator account. On the tested Orange firmware:
   - Limited account: username `user`, password `orangeuser`.
   - Administrator: username `admin`, password `<DSL username>@Orange`.
   - The DSL username is commonly based on the landline number, possibly with additional letters; it can be viewed in DSL connection settings using the limited account. Credentials can vary.
4. The firmware upgrade page is available in the administrator session only. Select the matching v0.4 image. Do not force an image rejected by the updater.
5. Allow installation and reboot to complete without interrupting power. Access OpenWrt at http://192.168.1.1 over Ethernet. Log in as root and set a password for the current session; settings, including the password, are lost on reboot with this release.

All four Ethernet ports are LAN by default; logical numbering is reversed. Wi-Fi may initially be disabled. Do not expose this experimental router's management interface to untrusted networks.

## Return to Orange

Restoration was tested using the bootloader emergency web page, reached via serial (UART) on the tested unit. A compatible recovery image made from the matching stock firmware is required. Do not upload a full-chip dump through the emergency page, and do not use OpenWrt's ordinary sysupgrade page for stock restoration.

The original bootloader, factory calibration and tag remained identical. The Orange firmware payloads were restored, but configuration was regenerated and six firmware-header bytes differ from the factory-reset backup; a full original-settings restoration is not claimed.

Recovery without UART and restoration via the ordinary upgrade page are future goals. Do not assume that recovery is possible on a different hardware revision.
