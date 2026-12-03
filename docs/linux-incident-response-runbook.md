# Linux Incident Response and Recovery Runbook

## 1. Purpose

This runbook defines a structured and controlled approach to identifying,
investigating, documenting, and recovering from potential security incidents
on Linux systems.

It is intended to demonstrate practical Linux system administration,
security monitoring, incident investigation, and operational recovery
procedures.

The procedures prioritize system stability, evidence preservation,
controlled access, and documented authorization before making changes.

## 2. Scope

This runbook covers potential incidents involving:

- Unexpected processes or resource consumption.
- Suspicious system services or scheduled tasks.
- Unusual authentication activity.
- Unexpected network listeners or connections.
- System log errors and service failures.
- Suspected unauthorized configuration changes.
- Backup integrity and system recovery concerns.

This document is a general operational guide. Actual response actions must
be adapted to the affected system, organizational policies, and applicable
legal or regulatory requirements.

## 3. Incident Classification

Incidents should be classified according to their potential impact and
urgency.

| Severity | Description | Initial response |
|---|---|---|
| Critical | Confirmed compromise, major data exposure, or severe service disruption | Escalate immediately and follow the approved emergency response plan |
| High | Strong indicators of unauthorized access or significant security weakness | Prioritize investigation and notify the responsible administrator |
| Medium | Suspicious activity requiring investigation, without confirmed compromise | Collect evidence and investigate |
| Low | Minor anomalies, isolated warnings, or routine operational issues | Document, monitor, and review |

Severity is provisional until sufficient evidence is collected. Do not
declare a system compromised based solely on an isolated warning or failed
service status.

## 4. Initial Incident Response

When a potential incident is identified:

1. Record the date, time, timezone, and person reporting the issue.
2. Identify the affected host, system, application, and business function.
3. Record the symptoms and how they were discovered.
4. Assign an initial severity level.
5. Notify the responsible system administrator or security contact.
6. Avoid unnecessary interaction with the affected system.
7. Preserve relevant logs and available evidence.
8. Obtain authorization before containment, service interruption, or recovery.

Do not assume that restarting a service, terminating a process, deleting a
file, or rebooting a host is a safe first response. Such actions may destroy
volatile evidence or interrupt important services.

## 5. Evidence Preservation

Evidence should be collected in a controlled and documented manner.

Recommended information includes:

- System date, time, and timezone.
- Hostname and operating system version.
- Running processes and their ownership.
- Active systemd services and failed units.
- Listening network sockets.
- Relevant authentication and system logs.
- Recent administrative or configuration changes.
- Available backup status and recovery information.

### 5.1 Read-Only Initial Checks

The following commands provide basic system information without
intentionally changing service or network configuration.

Run the following read-only checks:

```bash
hostnamectl
uname -a
date --iso-8601=seconds
timedatectl
ps auxww
systemctl --failed
systemctl list-units --type=service --state=running
ss -tuln
journalctl -p warning -n 100 --no-pager
last
```
### 5.2 Evidence Handling

- Preserve original logs whenever possible.
- Record the command, execution time, and administrator collecting evidence.
- Store collected evidence in an access-controlled location.
- Restrict access to sensitive logs and configuration data.
- Do not publish raw logs, credentials, tokens, private IP addresses, or
  other sensitive system information in public repositories.
- Maintain checksums when evidence integrity requirements call for them.

Evidence collection must comply with organizational policies and applicable
privacy and legal requirements.


## 6. Containment Planning and Authorization

Containment aims to limit potential damage while preserving evidence and
maintaining essential business operations.

Before taking containment action:

1. Confirm the available evidence and suspected impact.
2. Identify affected systems, applications, accounts, and dependencies.
3. Determine whether isolation or access restrictions are necessary.
4. Assess the operational impact of the proposed action.
5. Identify services and users that could be affected.
6. Document the proposed action, expected result, and rollback plan.
7. Obtain approval from the authorized system owner or incident lead.
8. Record the approval and planned execution time.

Possible containment measures, when authorized and appropriate, include:

- Restricting access to an affected account.
- Isolating an affected host using an approved procedure.
- Applying temporary access restrictions.
- Disabling a confirmed compromised credential.
- Blocking confirmed malicious activity through an approved security control.

Do not automatically terminate processes, stop services, disable accounts,
change firewall rules, disconnect network interfaces, or reboot systems.

Existing production services and remote access arrangements must be protected
unless a specific containment action has been approved.

## 7. Recovery Procedures

Recovery should restore systems to a known-good and appropriately secured
state.

Before recovery:

1. Confirm that the incident has been sufficiently investigated.
2. Identify the likely cause and affected components.
3. Confirm that the threat has been contained.
4. Identify a suitable known-good backup or recovery source.
5. Verify backup availability and integrity.
6. Confirm that the recovery plan has been approved.
7. Document the expected downtime and rollback procedure.

During authorized recovery:

- Restore only from trusted and verified sources.
- Apply approved security updates and configuration corrections.
- Replace compromised credentials through an authorized process.
- Validate file permissions and ownership.
- Review relevant service and application configurations.
- Preserve required evidence and recovery records.
- Record every change and the person responsible.

Do not overwrite existing data or restore a backup until its suitability,
integrity, and potential security implications have been assessed.


## 8. Post-Incident Review

After recovery, conduct a review to understand what happened and identify
opportunities to improve system security and operational resilience.

The review should document:

- Incident identification date and time.
- Affected systems and services.
- Initial symptoms and detection method.
- Confirmed findings and supporting evidence.
- Actions taken and their authorization.
- Root cause, if established.
- Recovery steps and verification results.
- Any remaining risks or unresolved issues.
- Recommendations to prevent recurrence.

The review should distinguish confirmed facts from assumptions and
unverified indicators.

## 9. Operational Safeguards

Incident response activities must protect system availability, evidence,
and authorized access.

The following safeguards apply:

- Use read-only inspection commands during initial assessment whenever
  practical.
- Obtain approval before making system or network changes.
- Create and verify backups before approved configuration changes.
- Maintain a documented rollback plan.
- Avoid exposing credentials, tokens, private addresses, and sensitive logs.
- Do not disable security controls merely to simplify investigation.
- Preserve access to approved administrative and recovery channels.
- Record all significant investigation and remediation activities.

On systems hosting multiple applications or remote access services, assess
dependencies before proposing containment or recovery actions.

No procedure in this document authorizes changes to running services,
firewall rules, network routes, or application configurations.

## 10. Validation and Closure

An incident may be considered ready for closure when:

1. The investigation findings have been documented.
2. Required containment and recovery actions have been verified.
3. Essential services have been checked by authorized personnel.
4. Remaining risks have been recorded and assigned for follow-up.
5. Relevant evidence has been stored according to retention requirements.
6. The incident owner or responsible authority has approved closure.

Closure does not mean that every underlying risk has been eliminated.
Outstanding issues should remain documented until resolved or formally
accepted by the responsible authority.

## 11. Limitations

This runbook provides general Linux incident response guidance. It does not
replace an organization's incident response policy, legal advice,
forensic procedures, disaster recovery plan, or vendor-specific guidance.

Command availability and investigation requirements vary by distribution,
system configuration, access privileges, and operational environment.

Some incidents require specialist forensic support or coordination with
external service providers and relevant authorities.

## 12. Conclusion

A controlled incident response process helps administrators investigate
security events while protecting evidence, system availability, and
operational continuity.

Effective response depends on accurate documentation, careful investigation,
authorized actions, verified recovery, and continuous improvement.
