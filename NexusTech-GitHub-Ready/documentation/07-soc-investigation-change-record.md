# NEXUSTECH - SOC INVESTIGATION CHANGE RECORD

Ticket:
NX-SOC-007

Date:
Sat Dec 26 04:41:06 PM EET 2026

Server:
nexustech-rhel9

Administrator:
labadmin

Module:
SOC Operations and Log Investigation

Objective:
Review local RHEL 9 system and security log sources
and perform documented SOC investigation use cases.

Investigation Areas:

1. SSH authentication and session events.
2. Privileged sudo activity.
3. Linux Audit authentication events.
4. SELinux AVC denials.
5. System warning and service events.
6. Apache access and error logs when available.
7. Controlled local logging validation.

Controlled Test:
A clearly labeled synthetic Syslog marker was generated
to validate local log collection.

No attack simulation or unauthorized authentication
testing was performed.

Primary Report:
reports/07-soc-investigation.txt

Log Source Inventory:
inventory/07-soc-log-source-inventory.md

Use Case Inventory:
inventory/07-soc-use-cases.md

Integration Status:
Local log investigation only.
External SIEM integration remains a future project task.

Status:
Investigation results documented.
Actual findings must be reviewed before incident classification.
