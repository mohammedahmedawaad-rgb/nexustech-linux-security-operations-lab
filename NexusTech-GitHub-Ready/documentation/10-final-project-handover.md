# NexusTech - Final Project Handover

## 1. Project Overview

NexusTech is a practical Red Hat Enterprise Linux 9
administration and security operations lab.

The project simulates the responsibilities of a Linux
System Administrator working in an environment with
security monitoring and cloud integration requirements.

## 2. Lab Architecture

- Host workstation: Windows 10
- Virtualization platform: VMware Workstation
- Server operating system: Red Hat Enterprise Linux 9
- Server access: SSH
- Administration account: awa​ad
- Server role: Linux administration and security lab

The Windows workstation is used to manage the RHEL server.
The RHEL server is operated through a command-line environment.

## 3. Implemented Project Areas

### Server Provisioning
- RHEL installation and initial configuration.
- Hostname and system inventory.
- SSH-based remote administration.

### Identity and Access Management
- Department-based Linux groups.
- User account provisioning.
- Group membership and administrative access review.

### Filesystem Security
- Department directory structure.
- Ownership and permissions.
- SGID-based group inheritance.
- Access verification.

### Services and Processes
- Service inventory.
- Process inspection.
- Package management review.
- Web service checks where installed.

### Network Administration
- Interface and IP inspection.
- Routing and connectivity checks.
- DNS and network service review.
- Listening-port inspection.

### Security Hardening Assessment
- Privileged user review.
- Sensitive file permission inspection.
- SSH configuration review.
- SELinux status and security checks.
- Firewall status review.

### SOC Operations
- SSH and authentication log investigation.
- Privileged activity review.
- Audit log inspection.
- SELinux event investigation.
- Documented local SOC use cases.

### Storage and Backup
- Filesystem and storage inventory.
- Backup archive preparation.
- Checksum verification.
- Restore testing and comparison.

### Bash Automation
- Automated server health-check script.
- System and service monitoring.
- Disk and inode checks.
- Timestamped monitoring reports.

### Final Validation
- Project file inventory.
- System service and security status review.
- Automation script validation.
- Integration readiness assessment.
- Final handover report.

## 4. Security Controls Demonstrated

- Role-based account and group organization.
- Least-privilege filesystem access.
- SSH remote administration.
- SELinux status assessment.
- Firewall status inspection.
- Audit and authentication log review.
- Restricted access to private baseline data.
- Backup integrity checks.
- Read-only health monitoring.

## 5. Integration Roadmap

### Fortinet
Future integration can use an approved log collection
destination for Linux authentication, audit, and system events.

FortiAnalyzer Syslog collection and FortiSIEM integration
must be validated against the receiving product and configuration.

### AWS
Future integration can use the Amazon CloudWatch Agent
to collect supported Linux metrics and log files.

Actual deployment requires AWS permissions, region,
network connectivity, and secure credentials.

These external integrations are documented as future work;
they are not claimed as implemented in this local lab.

## 6. Current Lab Limitations

- The environment uses one RHEL virtual machine.
- No separate SIEM or Syslog receiver is hosted locally.
- No actual external Fortinet integration is configured.
- No AWS CloudWatch agent connection is configured.
- Optional services may not be installed if repository access
  or lab requirements were unavailable.

## 7. Operational Recommendations

- Review authentication and privileged activity logs regularly.
- Monitor disk and inode usage.
- Review failed systemd services.
- Keep private data out of public repositories.
- Verify backup checksums and restoration results.
- Review account access and group memberships.
- Reassess SSH, SELinux, and firewall configurations
  before production deployment.

## 8. Final Assessment

The project demonstrates practical Linux server administration,
access management, filesystem permissions, service inspection,
network troubleshooting, security assessment, log investigation,
backup and recovery, and Bash-based health monitoring.

The lab is suitable as a documented practical portfolio project.
External integrations remain planned extensions until they are
implemented and independently verified.
