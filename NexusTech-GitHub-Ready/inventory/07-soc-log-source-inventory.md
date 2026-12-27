# NexusTech - SOC Log Source Inventory

## Platform
Red Hat Enterprise Linux 9

## Log Sources

| Source | Purpose | Collection Method |
|---|---|---|
| SSH | Authentication and sessions | journalctl |
| sudo | Administrative activity | journalctl / syslog |
| systemd | Service and system events | journalctl |
| auditd | Security audit events | ausearch |
| SELinux | Access denials | AVC audit events |
| Apache | HTTP activity | access_log / error_log |

## Investigation Tools

- journalctl
- grep
- tail
- less
- ausearch
- aureport
- logger
- systemctl

## Investigation Use Cases

- SSH Authentication Monitoring
- Privileged Activity Review
- SELinux Denial Monitoring
- Web Server Log Investigation
- System Service Health

## Integration Status

Local log analysis was performed on the RHEL server.

FortiSIEM, FortiAnalyzer and AWS CloudWatch are not
claimed as integrated by this module.

## Security Note

Raw logs may contain usernames, IP addresses and
internal infrastructure details. Review and sanitize
evidence before public repository publication.
