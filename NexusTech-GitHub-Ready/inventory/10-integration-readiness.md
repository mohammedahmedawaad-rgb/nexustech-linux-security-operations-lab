# NexusTech - Integration Readiness Assessment

## 1. Environment Overview

Project: NexusTech - Hybrid Linux Security & SOC Operations Lab
Operating System: Red Hat Enterprise Linux 9
Virtualization: VMware Workstation
Management Workstation: Windows 10
Administration Method: SSH
Server Role: Linux Server Administration and Security Monitoring Lab

## 2. Available Local Log Sources

| Log Source | Purpose | Collection Method |
|---|---|---|
| systemd journal | System and service events | journalctl |
| SSH logs | Authentication and remote access events | journalctl / secure log |
| sudo activity | Privileged command auditing | journalctl / secure log |
| auditd | Linux audit events | ausearch / aureport |
| SELinux | Access-control denials | ausearch / journal |
| Apache | Web access and error events | Conditional on httpd installation |

## 3. Fortinet Integration Readiness

Potential destination:
- FortiSIEM for centralized security monitoring and event investigation.
- FortiAnalyzer as a possible Syslog destination for supported log collection.

Potential log sources:
- SSH authentication events.
- Privileged activity.
- System service events.
- Audit events.
- SELinux events.

Current status:
- Local log investigation has been performed within the Linux lab.
- No external FortiSIEM collector has been configured.
- No external FortiAnalyzer destination has been configured.
- No remote Syslog forwarding has been enabled.

Integration prerequisites:
- Approved collector address and port.
- Supported transport and Syslog format.
- Network reachability.
- Receiving-side configuration.
- Log scope and retention requirements.
- Verification that events arrive at the destination.

## 4. AWS CloudWatch Integration Readiness

Potential destination:
- Amazon CloudWatch Logs.
- Amazon CloudWatch Metrics.

Potential monitoring data:
- CPU utilization.
- Memory utilization.
- Disk usage.
- Network activity.
- Selected Linux system and application logs.

Current status:
- Local system health monitoring is implemented using a Bash script.
- CloudWatch Agent has not been installed or configured.
- No AWS credentials or external AWS connection are configured.

Integration prerequisites:
- An authorized AWS account.
- An AWS Region.
- Appropriate least-privilege IAM permissions.
- Network connectivity to AWS endpoints.
- Approved log collection scope.
- Secure credential management.

## 5. Security Requirements

- Never store passwords, tokens, private keys, or AWS credentials in Git.
- Do not expose /etc/shadow or raw account databases.
- Keep private baseline files outside public repositories.
- Use least-privilege access.
- Review firewall and SELinux policies before any integration.
- Validate the receiver and transport settings before enabling log forwarding.

## 6. Integration Status Summary

| Integration | Status |
|---|---|
| Local Linux logging | Implemented / locally reviewed |
| Local SOC investigation | Implemented as a lab exercise |
| FortiSIEM | Architecture documented; connection pending |
| FortiAnalyzer Syslog | Architecture documented; connection pending |
| AWS CloudWatch | Architecture documented; connection pending |
| External log forwarding | Not configured |

## 7. Assessment Conclusion

The NexusTech lab provides a local Linux administration,
security assessment, log investigation, and automation baseline.

External SIEM and cloud integrations are documented as future
implementation stages and must not be reported as completed
until actual connectivity and successful data ingestion are verified.
