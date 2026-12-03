# Linux Security Findings and Remediation Guide

**Assessment date:** 3 December 2026
**Platform:** Ubuntu 26.04.1 LTS
**Assessment type:** Read-only inspection

## 1. Purpose

This guide documents security observations and establishes a controlled approach to investigation, remediation and verification.

Observations are distinguished from confirmed vulnerabilities. No remediation is authorization to change the system.

## 2. Findings Summary

| ID | Finding | Priority | Status |
|---|---|---|---|
| LSH-001 | External application access controls | High | Review required |
| LSH-002 | Wildcard network listeners | High | Review required |
| LSH-003 | Incomplete firewall visibility | Medium | Assessment required |
| LSH-004 | Failed systemd units | Medium | Investigation required |
| LSH-005 | Backup and recovery practices | Medium | Improvement recommended |

## 3. LSH-001: External Application Access

**Observation:** Tailscale Funnel makes selected services externally accessible. A browser security-testing application requires careful access-control review.

**Potential risk:** An externally reachable application may be accessible outside its intended audience if authentication and access controls are insufficient.

**Recommended actions:**
1. Identify intentionally exposed applications.
2. Confirm their operational purpose.
3. Review authentication and authorization.
4. Review application-level access restrictions.
5. Document approved exposure.
6. Restrict unnecessary exposure only after explicit approval.

## 4. LSH-002: Wildcard Network Listeners

**Observation:** The audit identified wildcard listeners, including web services and remote desktop.

**Potential risk:** A wildcard listener may accept connections through multiple network interfaces. Actual exposure depends on routing, firewall rules and application configuration.

**Recommended actions:**
1. Inventory listening services.
2. Identify each service's purpose and owner.
3. Review authentication and permitted client networks.
4. Determine whether network access is necessary.
5. Propose restrictions only after approval.

**Read-only inspection:**

```bash
ss -tulpen
```

## 5. LSH-003: Firewall Visibility

**Observation:** UFW was not installed. The unprivileged audit could not retrieve complete nftables and iptables information.

**Potential risk:** The complete firewall policy has not yet been established.

**Recommended actions:**
1. Identify the active firewall management system.
2. Obtain approval for privileged read-only inspection.
3. Document existing rules.
4. Review inbound and outbound access requirements.
5. Prepare a backup and rollback plan before approved changes.

Read-only inspection:

```bash
sudo nft list ruleset
sudo iptables -S
```

Do not flush rules, change policies or remove firewall packages.

## 6. LSH-004: Failed systemd Units

**Observation:** The audit reported:

- certbot.service
- motd-news.service
- NetworkManager-wait-online.service
- snap.tailscale.tailscaled.service

The causes and operational impact have not been established. A failed unit does not necessarily mean its functionality is unavailable.

Investigation commands:

```bash
systemctl status certbot.service --no-pager
systemctl status motd-news.service --no-pager
systemctl status NetworkManager-wait-online.service --no-pager
systemctl status snap.tailscale.tailscaled.service --no-pager
```

**Recommended actions:**
1. Determine why each unit failed.
2. Establish whether its functionality is required.
3. Review dependencies and operational impact.
4. Propose targeted corrections.
5. Obtain approval before restarting, disabling or changing services.

Do not restart services merely to clear failed status.

## 7. LSH-005: Backup and Recovery

**Observation:** Timestamped backups are used before project changes.

**Recommended actions:**
1. Maintain timestamped backups.
2. Keep sensitive reports and configuration files private.
3. Document backup locations and retention.
4. Test recovery in an isolated environment.
5. Record recovery test results.

## 8. Standard Remediation Workflow

1. Identify the finding and supporting evidence.
2. Assess likelihood, impact and dependencies.
3. Plan the proposed change.
4. Create and verify a backup.
5. Obtain explicit approval.
6. Implement only the approved change.
7. Verify service health and functionality.
8. Document results and remaining risks.

If verification fails, follow the approved rollback plan.

## 9. Operational Safeguards

BeEF, Tailscale, Tailscale Funnel, Nginx, Apache and other operating services must be preserved unless a specific change is explicitly authorized.

No firewall, network or service changes are authorized by this guide.

## 10. Assessment Limitations

This guide is based on a standard-user, read-only assessment. It does not establish:

- The complete firewall configuration.
- Whether every listening service is externally reachable.
- Whether application authentication is sufficient.
- The root causes of failed systemd units.
- Whether any suspected weakness is exploitable.

Further investigation is required before declaring a vulnerability confirmed or remediation complete.

## 11. Conclusion

The assessment establishes a baseline for controlled Linux security and administration work.

Future work should prioritize external application access controls, network listener reviews, firewall visibility and investigation of failed systemd units.

All changes must follow approval, backup, verification and rollback procedures.
