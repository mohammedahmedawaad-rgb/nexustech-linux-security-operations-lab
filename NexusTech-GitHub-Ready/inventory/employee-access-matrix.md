# NexusTech - Employee Access Control Matrix

## Project
NexusTech Production Linux Operations & Security Lab

## Date
December 22, 2026

## Purpose
Document employee accounts, department groups,
primary groups, supplementary groups and administrative access.

| Username | Role | Primary Group | Supplementary Groups | Sudo |
|---|---|---|---|---|
| sysadmin01 | Linux System Administrator | linux-admins | wheel | Yes |
| netops01 | Network Engineer | network-team | None | No |
| soc01 | SOC Analyst | soc-analysts | auditors | No |
| dev01 | Developer | developers | None | No |
| audit01 | Auditor | auditors | None | No |

## Administrative Account
labadmin is the lab administrator and retains existing
administrative privileges.

## Security Design
- Apply role-based group membership.
- Keep administrative access restricted.
- Do not grant sudo to ordinary employee accounts.
- Use individual accounts rather than shared accounts.
- Do not store passwords in project documentation.

## Verification
Account and group membership must be checked against
the actual RHEL system before project approval.
