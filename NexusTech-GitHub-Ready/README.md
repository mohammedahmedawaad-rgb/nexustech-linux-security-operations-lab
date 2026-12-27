# NexusTech — Hybrid Linux Security & SOC Operations Lab

A hands-on Red Hat Enterprise Linux 9 administration and security lab built in VMware Workstation. The project documents a small-company server scenario covering Linux operations, access control, security assessment, local SOC investigation, backup and Bash automation.

> **Scope:** This is a single-VM learning lab, not a production deployment. Fortinet and AWS integration are documented as planned extensions; no external SIEM or CloudWatch connection is claimed as completed.

## Lab Architecture

| Component | Implementation |
|---|---|
| Server OS | Red Hat Enterprise Linux 9.9 |
| Virtualization | VMware Workstation |
| Management workstation | Windows 10 |
| Administration | SSH from Windows PowerShell |
| Server role | Linux administration and security monitoring lab |
| Web service | Apache HTTP Server, bound to loopback for local testing |
| Security controls | Linux groups/permissions, SELinux, firewalld, auditd |

## Project Modules

1. **Provisioning & Baseline** — RHEL installation, system inventory, SSH administration.
2. **Identity & Access Management** — department groups, user roles, sudo review.
3. **Filesystem Permissions** — department directory structure, ownership, SGID and access checks.
4. **Services & Packages** — systemd, Apache local service, processes and RPM/DNF review.
5. **Network Administration** — interfaces, routes, DNS, connectivity, firewall and listening sockets.
6. **Security Assessment** — privileged accounts, sensitive file permissions, SSH, SELinux and firewalld review.
7. **SOC Log Investigation** — SSH authentication, sudo activity, audit events, SELinux searches and synthetic log marker.
8. **Storage & Backup** — storage inventory, archive creation, checksum validation and restore comparison.
9. **Bash Automation** — timestamped server health reporting.
10. **Final Validation & Handover** — project inventory, integration readiness and handover documentation.

## Repository Layout

- `baseline/` — sanitized initial host inventory.
- `inventory/` — configuration maps, access matrices and integration readiness.
- `reports/` — sanitized audit and validation outputs.
- `documentation/` — change records and final handover.
- `scripts/` — publication-safe Bash health and validation scripts.
- `evidence/` — screenshot guidance; screenshots were not included in the exported archive.

## Selected Outcomes

- Department directories were configured with group ownership and SGID mode `2770`.
- SSH and Apache were active in the recorded service assessment; Apache listened on loopback only.
- SELinux was recorded as `Enforcing`.
- `auditd` and `firewalld` were active in the security assessment snapshot.
- Backup integrity was checked using SHA-256, followed by a restore comparison.
- The final validation script recorded 16 PASS checks and 0 WARN checks. **Qualification:** the non-root run could not query firewalld state due an authorization error; a separate security assessment recorded firewalld as active.

## Security Findings & Limitations

- The security snapshot recorded `PermitRootLogin` and `PasswordAuthentication` as enabled, with X11 and TCP forwarding also enabled. These were inspected, not changed. The lab therefore demonstrates **security assessment**, not a fully hardened SSH baseline. Review and harden these settings before any production deployment.
- The SOC investigation is local to the RHEL journal and audit logs. It is not an external SIEM integration.
- FortiSIEM, FortiAnalyzer, and AWS CloudWatch are documented as integration targets, but no external connections were configured.
- One RHEL VM was used; no separate SIEM or log collector VM was deployed.

## Privacy & Sanitization

This public copy replaces the personal Linux account with `labadmin` and removes private LAN addresses, MAC addresses, machine/boot identifiers, connection UUIDs, raw authentication/audit records, and absolute personal home paths. Backup archives and private account databases are excluded. The raw SOC and security logs were replaced with summaries.

## Evidence

The uploaded review archive did not contain screenshots. Add only screenshots that have been checked for personal usernames, IP/MAC addresses, machine IDs, open terminal history, and credentials. See `evidence/README.md`.

## Authoring Note

The reports describe observations captured during the lab sessions. Optional services and external integrations should only be marked implemented after they have actually been configured and verified.
