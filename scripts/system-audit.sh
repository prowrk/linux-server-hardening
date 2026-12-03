#!/usr/bin/env bash

set -u
umask 077

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$PROJECT_DIR/reports"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
REPORT="$REPORT_DIR/system_audit_$TIMESTAMP.txt"

mkdir -p "$REPORT_DIR"

if [ -e "$REPORT" ]; then
    echo "Report already exists. Refusing to overwrite: $REPORT"
    exit 1
fi

section() {
    printf '\n========== %s ==========\n' "$1"
}

run_check() {
    echo ""
    "$@" 2>&1 || echo "[Information unavailable or command returned an error.]"
}

{
    echo "LINUX SYSTEM AUDIT"
    echo "Generated: $(date)"
    echo "Assessment type: Read-only"
    echo "No system configuration changes performed."

    section "OPERATING SYSTEM"
    run_check hostnamectl
    run_check uname -a
    run_check uptime

    section "CPU INFORMATION"
    run_check lscpu

    section "MEMORY"
    run_check free -h

    section "DISK SPACE"
    run_check df -h

    section "RUNNING SYSTEMD SERVICES"
    if command -v systemctl >/dev/null 2>&1; then
        run_check systemctl --type=service --state=running --no-pager
    else
        echo "systemctl unavailable."
    fi

    section "FAILED SYSTEMD SERVICES"
    if command -v systemctl >/dev/null 2>&1; then
        run_check systemctl --failed --no-pager
    else
        echo "systemctl unavailable."
    fi

    section "LISTENING NETWORK PORTS"
    if command -v ss >/dev/null 2>&1; then
        run_check ss -tuln
    else
        echo "ss command unavailable."
    fi

    section "FIREWALL STATUS"
    if command -v ufw >/dev/null 2>&1; then
        run_check ufw status verbose
    else
        echo "UFW command not installed."
    fi

    if command -v nft >/dev/null 2>&1; then
        echo ""
        echo "nftables ruleset:"
        run_check nft list ruleset
    fi

    if command -v iptables >/dev/null 2>&1; then
        echo ""
        echo "iptables policies and rules:"
        run_check iptables -S
    fi

    section "AUDIT COMPLETE"
    echo "Report: $REPORT"
    echo "System configuration was not modified."

} > "$REPORT" 2>&1

echo "Audit completed."
echo "Report saved to: $REPORT"
echo "Permissions: restricted to the report owner."
