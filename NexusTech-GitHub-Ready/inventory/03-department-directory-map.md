# NexusTech - Department Directory & Permission Design

## Project
NexusTech Production Linux Operations & Security Lab

## Date
December 23, 2026

## Purpose
Create isolated department directories on the RHEL 9 server
and control access through Linux group ownership and permissions.

## Production Data Root
/srv/nexustech/departments/

## Directory Design

| Department | Directory | Group | Mode |
|---|---|---|---|
| Linux | linux | linux-admins | 2770 |
| Network | network | network-team | 2770 |
| SOC | soc | soc-analysts | 2770 |
| Development | development | developers | 2770 |
| Audit | audit | auditors | 2770 |

## Ownership Model
- Directory owner: root
- Directory group: department group
- Department members receive group access.
- Other users receive no directory permissions.

## Permission Model
- Owner: Read, Write, Execute
- Group: Read, Write, Execute
- Others: No access

## Special Permission
SGID is enabled on department directories.
New files and directories inherit the parent directory group.

## File Creation Policy
The validation files were created using a temporary
umask of 0007 to allow owner and group access only.

## Security Design
- Department isolation through Linux groups.
- Least Privilege for ordinary users.
- Administrative control retained by root and sudo.
- Cross-department access limited to defined group membership.

## Verification
Access tests are documented in:
reports/03-filesystem-permissions-audit.txt
