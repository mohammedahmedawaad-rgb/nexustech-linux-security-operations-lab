#!/usr/bin/env bash
# NexusTech - Final Validation (publication-safe edition)
set -u
umask 077
PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"
TIMESTAMP="$(date +%F_%H-%M-%S)"
REPORT_FILE="$REPORT_DIR/10-final-validation-$TIMESTAMP.txt"
mkdir -p "$REPORT_DIR"
exec > >(tee "$REPORT_FILE") 2>&1
PASS=0
WARN=0
section() { printf '\n==================================================\n%s\n==================================================\n' "$1"; }
check_file() {
  local f="$1"
  if [[ -f "$PROJECT_DIR/$f" ]]; then echo "[PASS] $f"; PASS=$((PASS+1));
  else echo "[WARN] Missing: $f"; WARN=$((WARN+1)); fi
}

section "NEXUSTECH FINAL VALIDATION"
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Execution UID: $(id -u)"

section "PROJECT DOCUMENTATION"
for f in   baseline/01-system-inventory.txt   inventory/employee-access-matrix.md   reports/02-employee-access-audit.txt   inventory/03-department-directory-map.md   reports/03-filesystem-permissions-audit.txt   inventory/04-service-inventory.md   reports/05-network-audit.txt   reports/06-security-assessment.txt   reports/07-soc-investigation.txt   inventory/08-storage-inventory.md   reports/08-storage-backup-audit.txt   scripts/server-health-check.sh   inventory/10-integration-readiness.md; do check_file "$f"; done

section "OPERATING SYSTEM"
cat /etc/redhat-release 2>/dev/null || true
uname -r
hostname

section "PRIVILEGE CONTEXT"
echo "UID: $(id -u)"
echo "Supplementary group IDs: $(id -G)"
if id -nG | tr ' ' '\n' | grep -qx wheel; then echo "[PASS] Current account is in wheel"; PASS=$((PASS+1));
else echo "[WARN] Current account is not in wheel"; WARN=$((WARN+1)); fi

section "SSH SERVICE"
if systemctl is-active --quiet sshd; then echo "[PASS] sshd active"; PASS=$((PASS+1));
else echo "[WARN] sshd not active"; WARN=$((WARN+1)); fi

section "SERVICE STATUS"
for service in sshd rsyslog auditd firewalld NetworkManager httpd; do
  if systemctl cat "$service" >/dev/null 2>&1; then printf '%-18s' "$service"; systemctl is-active "$service" || true;
  else printf '%-18s NOT INSTALLED\n' "$service"; fi
done

section "SECURITY BASELINE"
getenforce 2>/dev/null || true
if [[ "$EUID" -eq 0 ]] && command -v firewall-cmd >/dev/null 2>&1; then
  firewall-cmd --state 2>&1 || true
else
  echo "Firewall state not queried: this run is not privileged."
fi
systemctl --failed --no-pager 2>&1 || true

section "STORAGE"
df -hT
df -ih

section "NETWORK"
# Do not include private IP addresses, gateways, DNS servers, or MAC addresses.
ip -br link 2>/dev/null || true

section "LISTENING TCP PORTS"
ss -lntH 2>/dev/null | awk '{ n=split($4,a,":"); print $1, "local-port=" a[n] }'

section "AUTOMATION VALIDATION"
HEALTH_SCRIPT="$PROJECT_DIR/scripts/server-health-check.sh"
if [[ -f "$HEALTH_SCRIPT" ]] && bash -n "$HEALTH_SCRIPT"; then
  echo "[PASS] Health-check script syntax is valid"; PASS=$((PASS+1));
else echo "[WARN] Health-check script missing or syntax invalid"; WARN=$((WARN+1)); fi

section "BACKUP ARTIFACT DISCOVERY"
find "$PROJECT_DIR" -maxdepth 3 -type f   \( -name '*.tar.gz' -o -name '*.tgz' -o -name '*.sha256' \) -printf '%f\n' 2>/dev/null

section "FINAL SUMMARY"
echo "PASS checks: $PASS"
echo "WARN checks: $WARN"
echo "Report file: reports/$(basename "$REPORT_FILE")"
echo "Validation completed."
