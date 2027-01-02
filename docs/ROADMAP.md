# Roadmap

[العربية](ROADMAP.ar.md)

Current reference: [v0.5.0](../releases/v0.5.0/RELEASE_NOTES.md). No feature or release date is guaranteed.

- **Validation and recovery:** FTTH/PPPoE regression tests, longer uptime and additional authorised hardware/ISP variants; investigate recovery without serial access.
- **Packages:** publish a matching package feed and investigate optional WireGuard packages with the correct kernel ABI.
- **Storage:** assess USB/extroot, flash and RAM usage without weakening the compact Flash edition.
- **Networking:** review Ethernet/GRO, CPU load, wireless performance and WPS.
- **Upstream:** minimise board-specific patches, document independent clean builds and work toward upstream OpenWrt integration.

Keep tested builds and exact checksums; compare like-for-like test conditions, record failures, and protect factory data. The [research archive](research/README.md) preserves earlier proposals and evidence.
