# config_check — Implementation Roadmap

**Canonical implementation roadmap** · Baseline: 2026-12-14 · **NOT ASSESSED**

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
