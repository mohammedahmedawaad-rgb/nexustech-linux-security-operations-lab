# NexusTech - Network Configuration Inventory

## Environment
- OS: Red Hat Enterprise Linux 9
- Virtualization: VMware Workstation
- Host: Windows 10
- Remote Access: OpenSSH
- Network Management: NetworkManager

## Network Components

- Virtual Network Interface
- IPv4 Configuration
- Default Gateway
- Routing Table
- DNS Resolver
- SSH TCP Service
- firewalld Firewall Zones

## Management Tools

- ip
- nmcli
- ping
- getent
- ss
- firewall-cmd
- systemctl
- PowerShell Test-NetConnection

## Security Scope

- SSH connectivity verified from Windows.
- Listening sockets inspected.
- Firewall configuration reviewed.
- No unauthorized external ports intentionally opened.
- Existing network configuration preserved.

## Important

Actual IP addresses, interface names, routing details,
DNS settings and Firewall results are documented in:

reports/05-network-audit.txt
