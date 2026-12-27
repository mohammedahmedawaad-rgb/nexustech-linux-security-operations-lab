#!/usr/bin/env bash
# NexusTech - RHEL 9 Server Health Check (publication-safe edition)
set -u
umask 077
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"
mkdir -p "$REPORT_DIR"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
REPORT_FILE="$REPORT_DIR/09-health-check-$TIMESTAMP.txt"
exec > >(tee "$REPORT_FILE") 2>&1

section() { printf '\n========== %s ==========\n' "$1"; }
check_service() {
  local service="$1" active enabled
  if systemctl cat "$service.service" >/dev/null 2>&1; then
    active="$(systemctl is-active "$service" 2>/dev/null || true)"
    enabled="$(systemctl is-enabled "$service" 2>/dev/null || true)"
    printf '%-18s Active: %-12s Enabled: %s\n' "$service" "$active" "$enabled"
  else
    echo "$service: Unit not found or unavailable"
  fi
}

section "NEXUSTECH SERVER HEALTH REPORT"
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Execution UID: $(id -u)"
echo "Operating System:"
if [[ -f /etc/redhat-release ]]; then cat /etc/redhat-release; else echo "Unavailable"; fi

section "CPU AND MEMORY"
if command -v lscpu >/dev/null 2>&1; then
  lscpu | grep -E '^(Architecture|CPU\(s\)):' || true
fi
free -h 2>/dev/null || true

section "UPTIME AND STORAGE"
uptime
df -hT / /srv/nexustech "$PROJECT_DIR" 2>/dev/null || df -hT /
df -ih / 2>/dev/null || true

section "TOP PROCESSES"
ps -eo comm,%cpu,%mem --sort=-%cpu | head -n 8

section "NETWORK INTERFACE STATE"
# Deliberately show link state only; do not record local IP/MAC addresses.
ip -br link 2>/dev/null || true

section "SERVICE HEALTH"
for service in sshd httpd rsyslog auditd firewalld NetworkManager; do check_service "$service"; done

section "FAILED SERVICES"
systemctl --failed --no-pager 2>&1 || true

section "SELINUX"
getenforce 2>/dev/null || echo "SELinux status unavailable"

section "FIREWALL"
if [[ "$EUID" -eq 0 ]] && command -v firewall-cmd >/dev/null 2>&1; then
  firewall-cmd --state 2>&1 || true
else
  echo "Not queried: run as root if an authorized firewall-state check is required."
fi

section "LISTENING TCP PORTS"
if command -v ss >/dev/null 2>&1; then
  ss -lntH | awk '{ n=split($4,a,":"); print $1, "local-port=" a[n] }'
fi

echo
echo "Health check completed. No configuration changes were made."
echo "Report file: reports/$(basename "$REPORT_FILE")"
