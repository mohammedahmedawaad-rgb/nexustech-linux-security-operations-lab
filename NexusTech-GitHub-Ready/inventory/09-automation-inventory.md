# NexusTech - Bash Automation Inventory

## Platform
- Operating System: Red Hat Enterprise Linux 9
- Server: nexustech-rhel9
- Automation Language: Bash

## Script
scripts/server-health-check.sh

## Script Purpose
Automate routine server health inspection and
generate a timestamped system health report.

## Monitored Components

1. Server identity
2. Operating system information
3. CPU information
4. Memory utilization
5. System uptime
6. Filesystem capacity
7. Inode utilization
8. Network interfaces
9. Routing information
10. Service status
11. Failed systemd services
12. SELinux mode
13. Firewall state
14. Listening TCP ports

## Output
reports/09-health-check-TIMESTAMP.txt

## Automation Features
- Bash variables
- Functions
- Conditional statements
- Loops
- Command substitution
- Output redirection
- Process substitution
- Tee-based report generation

## Execution Model
The script is manually executed by the
labadmin administrative lab account.

## Security Model
- Script performs read-only inspections.
- No system-wide configuration changes are made.
- Report files use restrictive permissions.
- No passwords or access tokens are collected.

## Limitations
This script is a basic health reporting tool.
It is not a full monitoring or alerting platform.
It does not provide continuous performance monitoring.
