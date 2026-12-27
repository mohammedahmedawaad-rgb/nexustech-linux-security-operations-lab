# NEXUSTECH - SECURITY CHANGE RECORD

Ticket:
NX-SEC-006

Date:
Fri Dec 25 11:53:21 PM EET 2026

Server:
nexustech-rhel9

Administrator:
labadmin

Module:
Linux Security Hardening and Assessment

Objective:
Assess the RHEL 9 server security configuration and
verify the existing protection mechanisms.

Areas Reviewed:

1. User and privileged account configuration.
2. UID 0 and wheel group membership.
3. Sudo policy syntax and employee privileges.
4. Sensitive system file permissions.
5. Department directory access restrictions.
6. SSH server effective configuration.
7. Firewall active zones and services.
8. SELinux mode and security contexts.
9. Audit daemon and security event records.
10. Listening network services.
11. Security update availability.

Controlled Changes:

- Restricted local baseline directory permissions.
- Restricted local baseline file permissions.
- Verified private project data is excluded from Git.
- No global SSH, Firewall or SELinux policies were modified.

Security Assessment:
reports/06-security-assessment.txt

Security Inventory:
inventory/06-security-baseline.md

Verification:
Refer to the recorded command outputs.

Status:
Assessment completed; remediation actions requiring
operational configuration changes remain subject to review.

Project:
NexusTech Production Linux Operations & Security Lab
