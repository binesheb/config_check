# Config Check — Surface Book 3

Non-destructive Windows PowerShell 5.1 diagnostic for evaluating the used Surface Book 3.

## Run

**Security and reliability notice:** The legacy filename `irm.ps1` now refers to a local-only launcher. Remote or pasted execution, mutable-main downloads, automatic elevation and policy bypass are disabled. Obtain the diagnostic from an exact reviewed revision and obtain its expected SHA-256 from an independently authenticated source. With both scripts in the same trusted local checkout, run in normal Windows PowerShell 5.1:

```powershell
.\irm.ps1 -ExpectedSha256 '<independently authenticated 64-hex digest>' -Quick
```

Do not use a digest computed solely from an untrusted download as proof of provenance. No qualified signed release or authenticated digest distribution channel is currently documented. The launcher uses current privileges only; elevated checks are skipped by the diagnostic unless the operator independently authorizes an elevated, isolated test session. Do not run on production or sensitive machines. The remaining release/signing and hardware gates are tracked in [CC-F001, CC-F002 and CC-F006](docs/IMPLEMENTATION-ROADMAP.md#canonical-prioritized-issueremediation-tracker).

The automated verdict is advisory and does not incorporate completed manual checks. Do not use it as a sole purchase decision; an incomplete diagnostic or unresolved physical defect requires further inspection. See [CC-F003 and CC-F004](docs/IMPLEMENTATION-ROADMAP.md#canonical-prioritized-issueremediation-tracker). Reports may contain device identifiers and event details; keep them private and redact before sharing (CC-F005).

The tool checks Surface Book 3 identity, CPU, RAM, NVIDIA GPU, display, SSD, battery health/cycles, battery report, Device Manager/PnP errors, NTFS, DISM, SFC and recent critical/error events. It generates reports on the Desktop and calculates a health score, price ceiling and purchase verdict.

Physical checks remain mandatory for swelling, display lifting, touch, pixels, ports, hinge and detach/reattach.