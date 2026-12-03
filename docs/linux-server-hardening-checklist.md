# Linux Server Hardening Checklist

## 1. Purpose

This checklist provides a structured approach to reviewing and improving
the security posture of a Linux server.

It is intended for Linux system administrators, security professionals,
and technical teams responsible for maintaining secure Linux environments.

The checklist supports security reviews, configuration assessments,
maintenance planning, and audit documentation.

**Important:** This document is a review guide. It does not authorize
changes to production systems. Obtain approval before implementing
configuration changes.

## 2. User Accounts and Access Control

- [ ] Review existing user accounts.
- [ ] Identify unused, inactive, or unnecessary accounts.
- [ ] Review membership of privileged groups.
- [ ] Apply the principle of least privilege.
- [ ] Verify that administrative access is restricted to authorized users.
- [ ] Review password and authentication policies.
- [ ] Check permissions on sensitive files and directories.
- [ ] Review sudo permissions and administrative access rules.
- [ ] Confirm that shared accounts are avoided where practical.

## 3. SSH Security

- [ ] Review SSH server configuration.
- [ ] Confirm that SSH access is limited to authorized users.
- [ ] Review authentication methods and key management.
- [ ] Evaluate whether password authentication should be restricted.
- [ ] Review root login policy.
- [ ] Check for unnecessary SSH access privileges.
- [ ] Review authentication logs for unusual activity.
- [ ] Document approved SSH configuration changes.

Do not change SSH settings remotely without an approved plan and a
verified recovery method to prevent accidental loss of administrative access.

## 4. Firewall and Network Security

- [ ] Identify active network interfaces.
- [ ] Review listening TCP and UDP services.
- [ ] Identify services exposed to external networks.
- [ ] Review firewall configuration and active rules.
- [ ] Confirm that network access is limited to required services.
- [ ] Review remote administration exposure.
- [ ] Identify unnecessary or unexpected network listeners.
- [ ] Document approved network access requirements.

Do not flush firewall rules, change routes, disable network services,
or modify remote access configuration without explicit authorization.

## 5. Software Updates and Patch Management

- [ ] Identify the Linux distribution and release.
- [ ] Review installed software and package sources.
- [ ] Check for available security updates.
- [ ] Review the system's patch management process.
- [ ] Confirm that security updates are tested appropriately.
- [ ] Document update schedules and maintenance windows.
- [ ] Review unsupported or end-of-life software.
- [ ] Confirm that update and rollback procedures are documented.

## 6. Services and Process Management

- [ ] Review enabled system services.
- [ ] Identify unnecessary services.
- [ ] Review failed systemd units.
- [ ] Identify unexpected or unfamiliar processes.
- [ ] Check service ownership and execution privileges.
- [ ] Review service dependencies.
- [ ] Confirm that exposed services have appropriate access controls.
- [ ] Document approved service changes.

A failed service does not automatically indicate a security vulnerability.
Investigate its purpose and dependencies before taking action.

## 7. Logging and Monitoring

- [ ] Confirm that system logging is operational.
- [ ] Review authentication and authorization logs.
- [ ] Review system and service error logs.
- [ ] Check for repeated failed authentication attempts.
- [ ] Review unusual privilege escalation activity.
- [ ] Confirm that important logs are retained appropriately.
- [ ] Protect logs against unauthorized access or modification.
- [ ] Document monitoring and alerting procedures.

## 8. File System and Data Protection

- [ ] Review permissions on sensitive files and directories.
- [ ] Identify files with unnecessarily broad access.
- [ ] Review ownership of important system files.
- [ ] Check storage capacity and filesystem health.
- [ ] Review mount options where appropriate.
- [ ] Confirm that sensitive data is protected.
- [ ] Review temporary-file and shared-directory permissions.
- [ ] Document identified permission weaknesses.

## 9. Backup and Recovery

- [ ] Confirm that important system data is backed up.
- [ ] Review backup frequency and retention.
- [ ] Protect backup storage with appropriate access controls.
- [ ] Verify backup integrity.
- [ ] Confirm that recovery procedures are documented.
- [ ] Review whether restoration testing is performed.
- [ ] Identify recovery dependencies.
- [ ] Document backup and recovery responsibilities.

## 10. Security Verification

- [ ] Run approved read-only system audits.
- [ ] Review identified security findings.
- [ ] Separate confirmed issues from potential risks.
- [ ] Prioritize findings based on impact and likelihood.
- [ ] Record evidence supporting each finding.
- [ ] Document recommended remediation.
- [ ] Obtain approval before implementing changes.
- [ ] Verify approved changes after implementation.
- [ ] Record outstanding risks and exceptions.

## 11. Change Management and Operational Safety

Before implementing any hardening change:

1. Identify the issue and affected system.
2. Assess operational impact and dependencies.
3. Document the proposed change.
4. Obtain authorization from the responsible administrator.
5. Create a verified backup or recovery point.
6. Prepare a rollback procedure.
7. Implement the approved change during an appropriate window.
8. Validate system functionality and security.
9. Document the result.

Never assume that disabling a service, changing firewall rules,
restricting SSH, or modifying network configuration is safe without
understanding its operational impact.

## 12. Assessment Record

For each review, record:

- System or host identifier:
- Linux distribution and version:
- Assessment date:
- Assessor:
- Scope of assessment:
- Tools and methods used:
- Findings identified:
- Recommended actions:
- Approved changes:
- Verification results:
- Outstanding risks:

Do not publish credentials, private keys, sensitive logs, or confidential
network information in public assessment records.

## 13. Limitations

This checklist is a general security review framework. It does not
guarantee that a Linux system is secure or free from vulnerabilities.

The appropriate controls depend on the operating system, workload,
network architecture, business requirements, and threat model.

Additional specialist testing may be required for regulated,
high-availability, or high-risk environments.

## 14. Conclusion

Effective Linux server hardening requires continuous assessment,
controlled configuration management, appropriate access restrictions,
timely security updates, reliable monitoring, and tested recovery
procedures.

Security improvements should be evidence-based, authorized,
documented, and validated without unnecessarily disrupting
essential system operations.
