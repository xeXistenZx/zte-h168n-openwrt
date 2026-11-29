# Known issues and development backlog

## Unsupported functionality

- Internal flash installation.
- Factory and sysupgrade images.
- DSL modem functionality.
- Validated vendor firmware restoration procedure.
- Automatic OpenWrt boot without UART intervention.

## Current limitations

### USB startup

A nonfatal block-mount segmentation fault occurred during
the initial USB-root startup.

The final image includes a minimal fstab configuration.
Repeated boot testing confirmed that this does not resolve
the underlying segmentation fault.

The fault occurs after successful USB root mounting and
switch_root. Normal system startup continues.

The exact source-code cause remains unresolved.
Additional storage-management functionality has not been
fully validated.

### Wireless performance

Wireless throughput is lower than wired Ethernet throughput.
Further controlled RF and driver testing is required.

AP and WWAN interfaces share the same physical radio.

### WPS

Physical WPS button events are detected.

The selected lightweight wpad package does not expose
the required WPS pairing method.

WPS pairing and LED integration remain unsupported.

### LEDs

- Internet LED does not illuminate during working WWAN access.
- USB LED control requires further investigation.
- The power LED remains red during UART-loaded OpenWrt.
- The red state is suspected to be inherited from the bootloader.
- Explicit red/green power LED GPIO control remains unimplemented.
- Other LED behaviour requires further validation.

### Ethernet port presentation

Logical DSA port numbering may not match the physical
labels printed on the router.

Exact port mapping and LuCI port presentation require review.

### MAC addresses

Factory Ethernet MAC address retrieval requires further work.

### RESET button

A restricted RAM-only reboot handler is included.

Physical-button reboot operation was successfully validated.
It is not intended to erase configuration or flash storage.

### Memory and performance

The device has only 64 MiB RAM.

The USB-root edition provides more available memory,
but demanding workloads may still exceed available resources.

## Future optimisation backlog

- Controlled GRO enabled versus disabled testing after RX alignment.
- RX multi-client fairness.
- CPU utilisation and packet-processing profiling.
- Hardware packet acceleration feasibility.
- Wireless throughput, retransmissions and channel testing.
- Ethernet physical port mapping.
- Factory MAC address retrieval.
- WPS pairing and LED integration.
- Power, Internet and USB LED behaviour.
- Long-duration stability testing.
- Additional hardware revision compatibility.

## Primary v0.4 development objective

Investigate a reversible internal flash installation method
using the original vendor firmware upgrade interface.

A validated method of restoring the original firmware
must be established before public flash-installation support.

Required prerequisites include:

- Owner authorization for hardware testing.
- Verified complete original flash backups.
- Confirmed bootloader and calibration partition boundaries.
- Proven external programmer recovery.
- Validation of the proposed installation and restoration images.

Other feature improvements are secondary to this objective.

No internal flash installation procedure is supported in v0.3.
