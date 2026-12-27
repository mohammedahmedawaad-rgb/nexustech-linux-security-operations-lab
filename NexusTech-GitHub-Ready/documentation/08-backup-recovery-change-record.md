# NEXUSTECH - BACKUP AND RECOVERY CHANGE RECORD

Ticket:
NX-BACKUP-008

Date:
Sat Dec 26 09:14:11 PM EET 2026

Server:
nexustech-rhel9

Administrator:
labadmin

Module:
Storage Management and Backup Recovery

Objective:
Inspect local storage and create a verified backup
of NexusTech department data and project documentation.

Storage Activities:
1. Inspected block devices and filesystems.
2. Reviewed storage capacity.
3. Reviewed inode utilization.
4. Inspected mount points.
5. Inspected existing LVM configuration when available.

Backup Activities:
1. Defined backup scope.
2. Prepared a private backup directory.
3. Excluded private baseline data.
4. Created a compressed tar archive.
5. Preserved available ACL, extended and SELinux metadata.
6. Generated SHA-256 checksum.
7. Verified archive integrity.
8. Extracted the archive into a temporary location.
9. Compared restored files with original source files.
10. Prepared an off-host Windows backup copy.

Backup File:


Backup Checksum:


Main Report:
reports/08-storage-backup-audit.txt

Inventory:
inventory/08-storage-inventory.md

Security:
Private backup data is excluded from GitHub publication.
No original production data was overwritten during restore testing.

Status:
Refer to actual verification results in the storage audit report.

Project:
NexusTech Production Linux Operations & Security Lab
