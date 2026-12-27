# NexusTech - SOC Investigation Use Cases

## SOC-01: SSH Authentication Monitoring
Log sources:
- systemd journal
- /var/log/secure when available

Investigation:
- Successful authentication
- Failed authentication
- Session lifecycle
- User and source information

## SOC-02: Privileged Activity Review
Log sources:
- sudo-related journal messages
- Audit logs when available

Investigation:
- Administrative command activity
- User identity
- Recorded timestamps

## SOC-03: SELinux Denial Monitoring
Log source:
- /var/log/audit/audit.log
- Kernel journal fallback

Investigation:
- AVC denials
- Process context
- Target context
- Denied operation

## SOC-04: Web Server Activity
Log sources:
- Apache access_log
- Apache error_log

Availability:
Conditional on Apache installation and service status.

Investigation:
- HTTP request activity
- Response status
- Application errors

## SOC-05: System Service Health
Log source:
- systemd journal

Investigation:
- Failed services
- Warnings
- Service startup errors

## Integration Status
This module performs local Linux log investigation.

No external FortiSIEM or FortiAnalyzer integration is
claimed as completed in this module.

AWS log forwarding is planned for a later module.
