# Config Check — Surface Book 3

Non-destructive Windows PowerShell 5.1 diagnostic for evaluating the used Surface Book 3.

## Run

**Security and reliability notice:** The existing convenience launcher (`irm.ps1`) downloads and executes the current `main` script without independently verifying its integrity and may request administrator privileges. Do not pipe the remote launcher directly into execution or use it on a production or sensitive machine. The secure release workflow is tracked as [CC-F001 and CC-F002](docs/IMPLEMENTATION-ROADMAP.md#canonical-prioritized-issueremediation-tracker). Until those gates are verified, only inspect the scripts at an exact reviewed commit; any diagnostic execution should be restricted to an authorized, isolated test machine with the minimum required privileges and an independently verified script. No qualified signed release is currently documented.

The automated verdict is advisory and does not incorporate completed manual checks. Do not use it as a sole purchase decision; an incomplete diagnostic or unresolved physical defect requires further inspection. See [CC-F003 and CC-F004](docs/IMPLEMENTATION-ROADMAP.md#canonical-prioritized-issueremediation-tracker). Reports may contain device identifiers and event details; keep them private and redact before sharing (CC-F005).

The tool checks Surface Book 3 identity, CPU, RAM, NVIDIA GPU, display, SSD, battery health/cycles, battery report, Device Manager/PnP errors, NTFS, DISM, SFC and recent critical/error events. It generates reports on the Desktop and calculates a health score, price ceiling and purchase verdict.

Physical checks remain mandatory for swelling, display lifting, touch, pixels, ports, hinge and detach/reattach.