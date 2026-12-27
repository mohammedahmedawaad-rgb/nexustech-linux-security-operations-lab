# NexusTech - Storage Inventory

## Platform
- Operating System: Red Hat Enterprise Linux 9
- Server: nexustech-rhel9
- Virtualization: VMware Workstation

## Storage Inspection Tools
- lsblk
- lsblk -f
- df -hT
- df -ih
- findmnt
- du -sh

## Storage Design
Existing system storage was inspected without repartitioning
or formatting the operating system disk.

## Backup Scope
- /srv/nexustech/departments
- Project inventory directory
- Project documentation directory
- Project reports directory

## Backup Method
- GNU tar
- Gzip compression
- ACL and Extended Attribute preservation
- SELinux metadata preservation
- SHA-256 integrity verification

## Recovery Validation
Files were extracted into a temporary directory
and compared with their original source directories.

## Off-host Copy
A separate copy was transferred to the Windows host
and its SHA-256 checksum was checked.

## Security Notes
- Backup archive is private.
- backups/ is excluded from Git.
- Private baseline account files are excluded.
- No passwords or private keys are intentionally included.
- Backup archives must not be published publicly.

## Limitations
The RHEL backup copy is stored on the same VM disk.
The Windows copy provides a separate-host copy, but this
lab is not a complete enterprise disaster recovery system.
