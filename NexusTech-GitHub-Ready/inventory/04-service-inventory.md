# NexusTech - Service Inventory

## Server
nexustech-rhel9

## Operating System
Red Hat Enterprise Linux 9

## Managed Services

| Service | Purpose | Expected State |
|---|---|---|
| sshd | Remote administration | Active |
| httpd | Internal HTTP service | Active |

## Apache Configuration

- Package: httpd
- Web root: /var/www/html
- Listening address: 127.0.0.1
- Port: 80
- Exposure: Localhost only

## Process Monitoring

Tools used:
- ps
- pgrep
- top

## Package Management

Tools used:
- dnf
- rpm

## Logging

- systemd journal
- /var/log/httpd/access_log
- /var/log/httpd/error_log

## Security Notes

- HTTP port was not opened in firewalld.
- Apache is configured for local testing only.
- No system-wide package update was performed.
