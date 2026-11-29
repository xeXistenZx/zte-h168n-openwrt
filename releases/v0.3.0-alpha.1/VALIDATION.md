# v0.3.0-alpha.1 — Technical validation

## Test environment

Date: 29 November 2026
Device: ZTE ZXHN H168N V3.5, Orange Egypt
SoC: EcoNet EN751221
RAM: 64 MiB
Kernel: Linux 6.18.52

Testing was performed on one physical router.
Results are not a guarantee of compatibility with other revisions.

## Ethernet regression testing

USB-root edition, single-client wired TCP, iperf3.

| Direction | Duration | Receiver throughput | Retransmissions |
| --- | --- | --- | --- |
| Router to PC | 20 seconds | 94.1 Mbps | 0 |
| Router to PC | 20 seconds | 94.1 Mbps | 0 |
| PC to router | 20 seconds | 94.2 Mbps | 0 |

Approximately 675 MiB of TCP data transferred.

The unaligned-instruction counter did not increase during
these tests.

These are local endpoint TCP measurements, not NAT or
Internet routing benchmarks.

## Ethernet configuration

- 32 software TX queues.
- mq with pfifo_fast.
- BQL minimum limit of 32768 bytes.
- CPU-port transmit and receive PAUSE enabled.
- GRO disabled on the four DSA user ports.
- Hardware-assisted two-byte RX alignment.
- Batched BQL completion accounting.

The late GRO startup script was verified on both editions.

## Memory

| Operating condition | MemAvailable |
| --- | --- |
| Standalone, initial operation | Approximately 13.3 MiB |
| Standalone, wireless operation | Approximately 11 MiB |
| USB root, initial operation | 21.84 MiB |
| USB root, after Ethernet testing | 20.92 MiB |
| USB root, Wi-Fi and WWAN active | 18.68 MiB |

USB-root memory snapshot after 35 minutes:

    MemTotal:       55808 kB
    MemAvailable:   19124 kB
    SwapTotal:          0 kB

Load averages: 0.57, 0.54, 0.32.

Memory comparisons are observational rather than controlled
identical-workload benchmarks.

## Wireless

Confirmed:

- MT7603 radio initialization.
- WPA2 access point association.
- Client DHCP connectivity.
- Wireless WAN connectivity.
- Internet access through WWAN.
- Configuration through LuCI.
- WLAN button operation.

Observed USB-edition Internet throughput:
approximately 17 Mbps download and 22 Mbps upload.

Wireless performance was not tested under controlled RF
conditions. Congestion and shared airtime are possible
contributors to the observed throughput limitation.

## Factory calibration and SPI NOR protection

Both editions successfully retrieved factory wireless
calibration from the tested device.

The retrieved EEPROM data matched the reference extracted
from the original flash.

Linux exposed a 4 KiB factory-calibration MTD partition
at offset 0x21000.

Observed MTD flags: 0x800.
The MTD_WRITEABLE flag was absent.

The SPI controller implementation rejects transactions
outside its restricted read-command allowlist.

No intentional internal flash programming or erasure
was performed.

This does not establish hardware write protection or
prove byte-for-byte integrity of the entire flash.

## USB root filesystem

Confirmed:

- UART loading of the minimal bootstrap.
- USB mass-storage detection.
- ext4 filesystem mounting.
- Root marker verification.
- Successful switch_root.
- Working Ethernet, Wi-Fi, WWAN and LuCI.

The installation image is 60 MiB, containing an MBR
partition table and an ext4 root partition.

## Final release verification

| Check | Status |
| --- | --- |
| USB bootstrap boot | Passed |
| Initial USB disk image boot | Passed |
| Final standalone compilation | Passed |
| Final standalone binary boot | Passed |
| Corrected USB distribution image boot | Passed |
| USB configuration persistence across reboot | Passed |
| RESET button functional test | Passed |
| Return to original firmware after testing | Passed |
| Integration patch application | Passed |
| Independent clean firmware build | Not performed |

## Known boot issue

The initial USB image produced a nonfatal block-mount
segmentation fault during startup.

A minimal fstab configuration was added to the final
distribution image. Its filesystem integrity check passed.
Subsequent boot testing confirmed that the configuration
is read successfully, but the segmentation fault persists.

The custom USB bootstrap successfully mounts the root
filesystem before the fault occurs. OpenWrt startup and
configuration persistence remain functional.

See KNOWN-ISSUES.md for additional limitations.

## Extended runtime observation

At 98 minutes of USB-root operation:

- MemTotal: 55808 KiB.
- MemAvailable: 19012 KiB.
- Available root filesystem storage: 34.2 MiB.
- Load averages: 0.65, 0.49, 0.42.
- No additional matching OOM, page-fault or panic messages.
- Only the previously documented block-mount fault remained.
- Persistence test file remained present during the session.

Available memory decreased by only 112 KiB between the
35-minute and 98-minute observations.

No progressive memory exhaustion was evident during
this observation period. This is not a long-term
stability certification.

## USB reboot and persistence validation

29 November 2026, approximately 21:13 UTC.

- Physical RESET button successfully triggered a reboot.
- Repeat UART/XMODEM bootstrap loading succeeded.
- USB root was detected, verified and mounted read-write.
- Persistence test file survived reboot.
- Saved wireless AP configuration was restored.
- WWAN automatically reassociated with the upstream AP.
- Late GRO startup script reported success on all four ports.
- MemAvailable after reboot: 20540 KiB.

The minimal fstab configuration was successfully read,
but the block-mount segmentation fault remained.

Fault details:
    Invalid read address: 00000010
    EPC: 00407088
    RA: 004030f0

The fault did not prevent successful OpenWrt startup.

The proposed fstab correction does not resolve the
underlying block-mount fault.


## Final hardware validation

29 November 2026.

### Standalone edition

- Final release binary booted successfully.
- Root filesystem: tmpfs, read-write.
- MemAvailable: 14776 KiB after 17 minutes.
- All four DSA LAN interfaces present.
- Three connected Ethernet ports established links.
- 32 software TX queues confirmed.
- Default qdisc: pfifo_fast.
- GRO automatically disabled on all four LAN ports.
- Factory EEPROM checksum matched the original reference.
- Factory calibration MTD flags: 0x800.
- Unaligned-instruction counter: zero.
- No matching OOM, segmentation fault or panic messages.
- No USB block-storage dependency.

### USB-root edition

- Final distribution image tested successfully.
- Repeat bootstrap loading and switch_root successful.
- Root filesystem: /dev/sda1, ext4, rw,noatime.
- MemAvailable: 20660 KiB.
- Available root storage: 34.2 MiB.
- Saved wireless AP and WWAN settings restored.
- WWAN reassociation successful.
- Factory EEPROM checksum matched the original reference.
- Factory calibration MTD flags: 0x800.
- GRO automatically disabled on all four LAN ports.
- Known nonfatal block segmentation fault remains.

### Return to stock firmware

The original ZTE firmware successfully booted and reached
its login prompt after OpenWrt testing.

This demonstrates practical return to stock firmware.
It does not prove byte-for-byte integrity of the entire
internal SPI NOR.

### Distribution integrity and privacy

SHA256 verification passed for all three release artifacts.

Read-only inspection of the clean USB distribution image
confirmed:

- No preconfigured wireless configuration.
- Default LAN configuration only.
- Empty root home directory.
- No pre-generated Dropbear SSH keys in /etc/dropbear.
- Minimal fstab configuration present.

The inspected distribution image is separate from the
physical USB drive used for configuration testing.
