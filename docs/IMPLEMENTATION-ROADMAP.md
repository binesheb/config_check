# config_check — Implementation Roadmap

**Canonical implementation roadmap** · Baseline: 2026-12-14 · **IN PROGRESS** (static review; runtime NOT ASSESSED)

Repository: `binesheb/config_check`. Verify actual scope, users, supported systems, data classification, interfaces, integrations and lifecycle from repository evidence. Unknowns remain NOT ASSESSED.

## Standards baseline

Apply proportionately: [NIST SSDF SP 800-218 v1.1](https://csrc.nist.gov/pubs/sp/800/218/final) for secure SDLC; [OWASP ASVS 5.0.0](https://asvs.owasp.org/), [OWASP Top 10](https://owasp.org/www-project-top-ten/) and [Cheat Sheets](https://cheatsheetseries.owasp.org/) for web/API; [CWE](https://cwe.mitre.org/) for weakness classification; [SLSA v1.2](https://slsa.dev/spec/v1.2/) and [OpenSSF Scorecard](https://scorecard.dev/) for supply chain; relevant [CIS Benchmarks](https://www.cisecurity.org/cis-benchmarks) and vendor hardening. Tailor controls to infrastructure, desktop, mobile, embedded, data or documentation projects. This is not a certification claim.

## Requirements and architecture

- [ ] Identify PRD/product brief or record PRD NOT PRESENT and whether needed.
- [ ] Trace requirements to code/configuration, tests and acceptance evidence.
- [ ] Reconcile stale/conflicting documents and keep one authoritative source per topic.
- [ ] Document architecture, interfaces, data flows, trust boundaries, threat model and ADRs.
- [ ] Link project, security, release and operations documentation.

## Phased implementation

| Phase | Deliverable / exit gate | Status |
|---|---|---|
| P0 Discovery | Inventory PRD, source, tests, dependencies, CI, deployment and docs | NOT ASSESSED |
| P1 Design | Architecture, threat model, data flows, ADRs and acceptance criteria | NOT ASSESSED |
| P2 Foundation | Reproducible build, config/secrets, CI and test harness | NOT ASSESSED |
| P3 Delivery | Traceable implementation and acceptance tests | NOT ASSESSED |
| P4 Assurance | Security, dependency, static, integration and recovery tests | NOT ASSESSED |
| P5 Release | Version, notes, SBOM, provenance/signing where feasible, deploy/rollback | NOT ASSESSED |
| P6 Operations | Monitoring, backups/restore, support and vulnerability response | NOT ASSESSED |

## Security and privacy workstream

- [ ] Threat model assets, attack surface, trust boundaries and abuse cases.
- [ ] Review identity, authentication, authorization, least privilege and isolation as applicable.
- [ ] Validate input/output, injection, file handling and rate/abuse controls.
- [ ] Scan secrets and protect credentials across source, logs, images, CI and artifacts.
- [ ] Review encryption, key lifecycle, data minimization, retention, deletion and auditability.
- [ ] Review dependencies, provenance, licenses, patching, CI permissions, branch protection and pinned workflows.
- [ ] Review host/container/network exposure, service accounts, filesystem permissions and backups.
- [ ] For firmware/device/infrastructure, assess secure management paths, signed updates, rollback and recovery.
- [ ] Record each finding with stable ID, severity, confidence, exact path/line, evidence, impact, control mapping, remediation, verification and residual risk.

## Quality and release gates

- [ ] Automated unit, integration, end-to-end and negative/authorization tests.
- [ ] Static analysis, lint/type checks, dependency/SCA, license and secret scans.
- [ ] IaC/container/device/configuration checks as relevant.
- [ ] SBOM, artifact integrity/provenance and signing where supported.
- [ ] Compatibility, performance and resilience tests as appropriate.
- [ ] Migration, backup/restore, rollback and DR rehearsal for stateful systems.
- [ ] CI evidence and no unresolved release-blocking findings before production.

## Operations and documentation

Document prerequisites, configuration, network/ports, secrets, persistence, migrations, health checks, monitoring, backup/restore, updates, rollback, support and EOL. Maintain authoritative PRD, architecture/ADR, SECURITY, test, install, operations/recovery and troubleshooting docs where justified; cross-link and avoid conflicting copies.

## Task register

Statuses: **NOT ASSESSED, OPEN, PLANNED, IN PROGRESS, BLOCKED, FIXED—UNVERIFIED, VERIFIED, ACCEPTED RISK**. VERIFIED requires implementation plus test/evidence, reviewer and date. Accepted risk requires rationale, approver and review date.

| ID | Task | Priority | Status | Acceptance evidence |
|---|---|---|---|---|
| ENG-001 | Repository and requirements baseline | High | NOT ASSESSED | Inventory and traceability |
| SEC-001 | Threat model and applicable security review | High | NOT ASSESSED | Threat model and mapped tests |
| QA-001 | Automated quality/security gates | High | NOT ASSESSED | Passing CI evidence |
| OPS-001 | Deployment, rollback and recovery validation | High | NOT ASSESSED | Rehearsal or justified N/A |

Findings must record confidence, path/line, evidence, impact, control mapping, remediation, verification, dependency, known owner and residual risk.

## Change control

Documentation-only changes may proceed. Production, credentials, personal data, network exposure, firmware, destructive migrations and persistent storage changes require explicit approval, backup, change plan and rollback. Never claim a fix without implementation and verification. Reassess each audit cycle and preserve history.

## Review log

| Date | Result |
|---|---|
| 2026-12-14 | Baseline created; project-specific status NOT ASSESSED pending evidence-based review |


## Project-specific engineering and security review — 2026-12-23

**Evidence scope:** all five files on the inspected main tree `a49685b7ce40503e67d2fc755db6c000e4a0b25a` (README, manual checklist, both PowerShell scripts and this roadmap). This is static source review only; Windows PowerShell 5.1, actual Surface hardware, release/branch settings, historical Git objects, and live vendor/OS behavior remain NOT ASSESSED. No test execution or installation is claimed. Reviewer: ChatGPT (static review), 2026-12-23.

### Scope, lifecycle and requirement traceability

Local Windows PowerShell 5.1 utility for a prospective used Surface Book 3 purchase, with hardware/OS diagnostics, manual inspection, local report files, heuristic score and indicative INR price ceiling. README and MANUAL-CHECKLIST.md are the lightweight product brief; no separate PRD is necessary for this scope until features expand. The price heuristic is not an appraisal or safety guarantee. Architecture/trust boundary: GitHub distribution → local launcher → optional elevated Windows PowerShell → Windows CIM/PnP/event/native tools → local report directory → human decision. No web service or API; ASVS/OWASP web controls N/A for this implementation. Windows vendor guidance and applicable CIS Windows benchmark controls inform least privilege and local report handling; do not modify the inspected machine's security policy.

| Requirement | Source / intended behavior | Acceptance task |
|---|---|---|
| CC-R01 | README: explicit non-destructive diagnostics; scripts must not execute untrusted or unreviewed code | CC-F001, CC-F002 |
| CC-R02 | README lines 13–15: hardware/OS report with truthful test outcomes | CC-F003, CC-F004 |
| CC-R03 | MANUAL-CHECKLIST.md lines 2–4: critical manual defects block favorable recommendation | CC-F004 |
| CC-R04 | README line 13: local desktop reports, safe treatment of machine identifiers and personal data | CC-F005 |
| CC-R05 | Versioned, reviewable Windows utility with reliable release and rollback | CC-F006 |

ADR decisions proposed for approval: no automatic execution of mutable branch contents as admin; separate ordinary-user acquisition/verification from least-privilege diagnostics; treat missing evidence as unknown; human checks mandatory before any favorable recommendation. These are proposed requirements, not claims of implemented controls.

### Canonical prioritized issue/remediation tracker

Each ID is a single implementation task linked to the generic SEC-001/QA-001/OPS-001 workstreams above. Owners are unassigned; no person is inferred. All findings below have high confidence from the cited source; status OPEN means no fix verified. Evidence is anchored to the tree above and corresponding file/line ranges; all acceptance tests are proposed, not run.

| ID / severity / controls | Evidence, impact and affected assets | Concrete solution / dependency | Status / testable acceptance criteria | Verification, reviewer/date, residual risk |
|---|---|---|---|---|
| CC-F001 / High / CWE-494; SSDF PS.2, PW.7 | README L7–11 recommends piping mutable remote script into execution as administrator. irm.ps1 L8, L14–26, L29 downloads mutable main to a predictable working path and executes it, including elevation with Bypass, with an existence check only. A compromised source or substituted local copy could execute with elevated rights; affects host, diagnostic integrity and local data. | P1: replace raw remote execution with reviewable immutable release assets, verified Authenticode/trusted signature or independently authenticated digest, fail closed on missing/mismatch; use a uniquely created access-restricted staging path; elevate only the verified diagnostic and avoid forcing policy bypass. Document manual reviewed-release workflow. Dependency: release/signing trust model and CC-F006. | OPEN; altered/missing/untrusted artifact, changed mutable branch and failed verification must never execute or request elevation; verified approved artifact runs on target Windows with no policy weakening, temporary files are securely cleaned. | Static evidence only; ChatGPT 2026-12-23; residual compromise of trusted signing identity or elevated host remains possible. |
| CC-F002 / Medium / SSDF PW.5, PW.8 | irm.ps1 L23–26 constructs Start-Process ArgumentList from raw script/output path strings; Windows argument joining can misparse paths containing spaces, and output directory is passed across elevation. Affects invocation and report destination. | P1: validate normalized output directory, use correctly quoted/structured Windows PowerShell 5.1 process arguments; reject invalid arguments, avoid elevation of arbitrary path operations and propagate explicit child status. Dependency: CC-F001. | OPEN; test username/output paths with spaces, Unicode, invalid paths, denied elevation, Quick and decimal price; correct destination, exact args and nonzero failure status, no unintended command. | Static only; ChatGPT 2026-12-23; filesystem permissions and Windows compatibility still require runtime checks. |
| CC-F003 / High / CWE-391; SSDF PW.5, PW.8 | SurfaceBook3Check.ps1 L7 suppresses errors; L37–48, L79–88, L95–98 can interpret missing or failed collectors as healthy (empty PnP/error list; CHKDSK absence of selected strings); L74–78 conflates missing battery data with 0% and checks report existence rather than successful generation. English text matching is locale-sensitive. Affects report accuracy and potentially purchase decision. | P2: explicit per-collector success/failed/unavailable/skipped outcomes, validate nonempty required data, inspect native exit codes and locale-aware supported results, use unique per-run report directory, and prevent unknown required diagnostics from contributing passing scores. Dependency: CC-F006 test harness. | OPEN; mock exception, access-denied, missing WMI, missing native command, non-English output, stale report and zero events on successful query; distinguish all, no false PASS on failed collector, summary flags incomplete result; verify on Windows 5.1 target. | Static only; ChatGPT 2026-12-23; vendor firmware and localized diagnostics vary. |
| CC-F004 / High / SSDF PO.1, PW.1, PW.8 | SurfaceBook3Check.ps1 L101–110 computes price thresholds and BUY without reading manual checklist results; L113–134 produces checklist only after verdict. MANUAL-CHECKLIST.md L2–4 and README L15 require physical checks. Affects buyer decision and safety. | P2: separate automated health from purchase recommendation, require explicit manual checklist completion and no critical failures; report unknown/incomplete without recommending purchase; label price thresholds as configurable unvalidated heuristics and document scoring rationale. Dependency: CC-F003. | OPEN; failed/unknown physical critical checks or incomplete required diagnostics always suppress BUY; full successful test yields only an advisory recommendation; boundary/invalid price cases tested; manual battery swelling checks must be non-invasive. | Static only; ChatGPT 2026-12-23; hidden hardware defects and price fluctuations remain. |
| CC-F005 / Medium / CWE-532 (potential sensitive report disclosure); SSDF PW.1, PW.9 | SurfaceBook3Check.ps1 L25, L75–88, L110–112 stores serial, hardware instance IDs and unrestricted event messages locally alongside battery report. No redaction/retention policy or private-folder verification in source. Reports may include user/device information if later shared or synced. | P2: minimize report fields, exclude serial/event message bodies by default or require opt-in; provide sanitized shareable export, run-specific access-controlled local output, explicit retention/deletion guidance and avoid automatic upload. Dependency: CC-F002 path handling. | OPEN; synthetic serial, personal paths and secret-like event strings absent in shareable export; private diagnostic path permissions tested; report deletion described and verified by user without touching originals. | Static only; ChatGPT 2026-12-23; OS-generated native diagnostic files can still contain identifying details. |
| CC-F006 / Medium / SSDF PO.3, PO.4, PS.2, PW.7, PW.8; Scorecard and SLSA practices | Entire five-file tree contains no tests, workflow, license, dependency/platform manifest or release verification material; README asserts 5.1 and diagnostic coverage without recorded acceptance tests. Cannot reproduce a qualified release. | P1: establish supported OS/PowerShell versions and required built-ins; add Pester mocked collectors/CLI tests and PSScriptAnalyzer with pinned versions, lightweight Windows CI with read-only permissions and immutable action pins, secret/license review, manifest for external/test dependencies, signed release checksums/provenance where feasible. Decide license explicitly; do not assume reuse rights. | OPEN; clean Windows environment runs syntax/parser, lint and regression tests, records tool versions/commit, produces validated signed package and known-good release/rollback instructions; hardware-specific manual test evidence required before release recommendation. | Static only; ChatGPT 2026-12-23; actual device tests, branch protection, historic secrets and installed OS integrity remain NOT ASSESSED. |

Reference guidance: [NIST SSDF](https://csrc.nist.gov/pubs/sp/800/218/final), [CWE-494](https://cwe.mitre.org/data/definitions/494.html), [CWE-391](https://cwe.mitre.org/data/definitions/391.html), [Microsoft: avoid Invoke-Expression](https://learn.microsoft.com/en-us/powershell/scripting/learn/deep-dives/avoid-using-invoke-expression), [Start-Process argument handling](https://learn.microsoft.com/powershell/module/Microsoft.PowerShell.Management/Start-Process).

### Milestones, operations and release gates

| Milestone | Tasks/dependencies | Status | Gate |
|---|---|---|---|
| P0 | Review source and requirements; remaining live settings/hardware scope pending | IN PROGRESS | All current five tracked files inspected; required runtime evidence identified |
| P1 | CC-F001, CC-F002, CC-F006; verified release mechanism first | OPEN | Integrity/argument failure tests and reproducible Windows CI pass |
| P2 | CC-F003, CC-F004, CC-F005; depends P1 | OPEN | Error/unknown/manual safety and privacy tests pass |
| P3 | P1–P2 completed; hardware test target and owner review | BLOCKED | No unresolved High blockers; real compatible device tests and recovery instructions approved |

Owner: not known for each task. Release procedure: use a clean checkout of the exact reviewed revision, qualify on Windows PowerShell 5.1, record script hashes/signatures, test logs and tool versions, retain previous signed release, and roll back by selecting that version without editing machine data. No persistent service or database, so database backup/restore and network/container scans are N/A; report overwrite prevention and safe report retention/recovery apply. Operational observability: per-run status and error summaries, exit code, timestamp/version and sanitized diagnostics; no remote telemetry by default. Any host configuration changes are outside scope. Branch protection, review settings and historical secrets remain NOT ASSESSED; do not certify compliance. Recheck these six IDs on each cycle, updating the same rows when implementation/test evidence changes.



### 2026-12-28 — local diagnostic launcher (CC-F001/002/006 partial)

- Replaced mutable main download, predictable temporary-file execution, automatic elevation and forced execution-policy bypass in the legacy `irm.ps1` launcher. Require local adjacent diagnostic and independently authenticated 64-hex SHA-256; reject missing/mismatched digest, missing script and direct reparse-point file. Invoke locally with structured PowerShell splatting, no child process/elevation. This is **not** an authenticated release/distribution mechanism; the trusted digest still must be obtained independently, and local substitution between verification and invocation remains a residual risk. Operator must use an access-controlled reviewed checkout.
- Windows PowerShell 5.1 CI parses both scripts and exercises the launcher with a synthetic fixture in a unique temporary directory, testing blank/wrong digest, preserved output path with spaces and arguments, tampering and missing file. Actual Surface hardware, privilege-specific checks, OS generated output accuracy, signed releases, private report storage and manual purchase decision gates remain OPEN. No real diagnostic execution or elevated command is part of this maintenance pass.

### CC-F006A — Windows PowerShell 5.1 source decoding (2027-01-01)

Existing CC-F001/002/006 and documented Windows PowerShell 5.1 support. Prior [CI 52308618559](https://github.com/binesheb/config_check/actions/runs/52308618559) failed the parser at the INR rupee regex/literals and subsequent checklist lines. The diagnostic was UTF-8 without BOM. Add UTF-8 BOM only; exact unchanged textual preimage/readback and EF BB BF bytes verified. No diagnostic logic, launcher integrity checks, elevation, scoring, report content or permission changes.

Source `5496a32430266259f70d0cdfb8cf3171bf7d57bf` (base `949fc6fc5e728556abee4f4cd570df673600a3a2`): [Windows CI 53072555787](https://github.com/binesheb/config_check/actions/runs/53072555787) passed both script parses and the hash-verified synthetic launcher fixture (missing/wrong digest, exact price/Quick/output path with spaces, tamper, missing diagnostic denied). No actual diagnostic executed; hardware, runtime collector results, report privacy and qualified signed distribution remain open. Not an installable signed release or purchase recommendation.
