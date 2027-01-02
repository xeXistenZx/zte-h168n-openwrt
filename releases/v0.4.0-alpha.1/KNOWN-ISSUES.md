# Known issues and next development milestones

> Historical v0.4 limitations and proposals. This release was withdrawn; see [current roadmap](../../docs/ROADMAP.md).

[العربية](KNOWN-ISSUES.ar.md)

## v0.4 limitations

- Internal flash is intentionally read-only at runtime; JFFS2 erase failures are expected under the audit guard. Configuration changes do not survive reboots.
- Reversed physical/logical LAN port numbering; all ports initially LAN.
- Ethernet MAC currently generated rather than retrieved from factory identity.
- Ethernet PHY calibration timeouts reported; all four links detected at 100 Mbps. Investigate CPU load and especially router transmit performance.
- Wi-Fi AP and WWAN share a single radio; further performance and stability testing required.
- DSL unsupported. WPS, LEDs and reset behaviour require review.
- USB-root startup issue from v0.3 remains an open historical issue; v0.4 USB extroot has not been validated.
- Vendor recovery currently requires serial access to reach the emergency page. Original user settings are not restored.
- One tested hardware unit; no claim of production readiness.

## v0.5 priorities and future work

1. Safe, bounded writable overlay while maintaining factory data protection; verify persistence and recovery.
2. Correct Ethernet numbering, stable factory MACs and LuCI presentation. Default physical LAN4/WAN to WAN; LAN1–3 remain LAN.
3. Profile router TX, CPU utilisation, QDMA, BQL, GRO, queue handling, PHY calibration and multi-client behaviour.
4. Investigate USB extroot edition and earlier USB startup fault; keep compact base image.
5. Improve wireless performance, WPS, Power/Internet/USB LEDs and reset behaviour.
6. Investigate ordinary web-interface recovery and UART-free emergency access.
7. Test other ISP/hardware variants separately; investigate DSL support and request vendor documentation or open-source drivers.
8. Prepare independently reproducible source builds and upstream board/driver review.

These are planned investigations, not guaranteed features or dates. Historic research remains in the repository.
