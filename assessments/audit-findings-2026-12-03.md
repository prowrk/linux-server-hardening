# Automated System Audit Findings

**Date:** 3 December 2026
**Tool:** scripts/system-audit.sh
**Execution:** Standard user privileges
**System changes:** None

## 1. Audit Result

The automated Bash audit completed successfully and generated
a timestamped report.

The report included operating system information, CPU and memory
details, disk usage, systemd services, listening ports and firewall
inspection attempts.

## 2. Failed Systemd Units

Four failed systemd units were reported:

- certbot.service
- motd-news.service
- NetworkManager-wait-online.service
- snap.tailscale.tailscaled.service

These are observations only. Their causes and operational impact
have not yet been investigated.

The failed Snap Tailscale unit does not, by itself, establish
that the active Tailscale networking and Funnel functionality
are unavailable.

## 3. Network Exposure Observations

The audit identified services listening on wildcard network
addresses, including web services and remote desktop.

These listeners require an access-control review.

Existing BeEF, Nginx, Python HTTP server, Apache and Tailscale
Funnel functionality must remain operational unless explicit
authorization is provided for a change.

## 4. Firewall Inspection Limitations

The audit ran without administrator privileges.

UFW was not installed. The nftables and iptables inspection
commands could not read privileged firewall information.

Therefore, this audit does not establish the complete firewall
configuration.

## 5. Security and Operational Recommendations

1. Investigate failed systemd units in a separately approved task.
2. Review access controls for services listening on wildcard addresses.
3. Obtain a complete firewall assessment before proposing changes.
4. Preserve all existing remote access and Funnel functionality.
5. Keep raw audit reports private.
6. Publish only sanitized findings in the public portfolio.

## 6. Change Control

No services were stopped, restarted, disabled or reconfigured.

No firewall rules were changed.

The audit was observational only.
