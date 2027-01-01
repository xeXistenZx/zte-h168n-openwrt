# Recovery and return to stock

Returning to the original Orange firmware was physically
demonstrated earlier in the project using UART access
and the bootloader emergency web page.

The tested recovery workflow requires a compatible stock
recovery image and appropriate recovery equipment.

The proprietary Orange recovery image is not distributed.
Permission to redistribute it is pending.

Do not assume that pressing Reset or WPS will activate
the vendor bootloader emergency web page.

The OpenWrt factory reset deletes configuration and
installed packages. It does not restore vendor firmware.

The RAM-only edition does not provide a firmware installer.
It normally returns to the previously installed flash
firmware after reboot.

Do not upload raw full-chip flash dumps to a web upgrade
page. Preserve your own bootloader, calibration and
factory provisioning data.

If you installed the withdrawn v0.4 release and cannot
upgrade or return to stock, open a GitHub issue before
attempting any unverified flash-write procedures.

No universal serial-free recovery procedure is claimed.
