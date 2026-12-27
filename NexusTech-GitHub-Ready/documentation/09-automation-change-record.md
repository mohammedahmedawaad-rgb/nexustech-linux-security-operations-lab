# NEXUSTECH - AUTOMATION CHANGE RECORD

Ticket:
NX-AUTO-009

Date:
Sun Dec 27 01:00:44 AM EET 2026

Server:
nexustech-rhel9

Administrator:
labadmin

Module:
Bash Automation and System Health Reporting

Objective:
Create a reusable Bash script to automate routine
RHEL 9 server health inspections.

Implementation:

- Created server-health-check.sh.
- Implemented timestamped report generation.
- Added CPU and memory inspection.
- Added disk and inode monitoring.
- Added network interface and routing inspection.
- Added systemd service status checks.
- Added failed-service inspection.
- Added SELinux and Firewall status checks.
- Added listening TCP port inspection.

Validation:
Bash syntax checked before execution.
Script executed using the normal administrative lab account.
Repeated execution tested for separate report generation.

Automation Script:
scripts/server-health-check.sh

Inventory:
inventory/09-automation-inventory.md

Reports:
reports/09-health-check-*.txt

Security:
The script does not intentionally modify system settings.
Generated reports are protected through restrictive file permissions.

Status:
Refer to generated reports and validation evidence.

Project:
NexusTech Production Linux Operations & Security Lab
