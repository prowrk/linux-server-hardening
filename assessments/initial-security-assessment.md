# Initial Linux Server Security Assessment

**Assessment date:** 3 December 2026
**Operating system:** Ubuntu 26.04.1 LTS
**Architecture:** x86_64
**Assessment type:** Read-only system inspection

---

## 1. Assessment Objectives

Document the Linux environment, review system resources,
identify active services, assess network exposure and establish
a baseline for future administration and security work.

No existing services or network configurations were intentionally
modified during this assessment.

## 2. Web Services

The system hosts multiple web services, including:

- Apache HTTP Server
- Nginx reverse proxy
- A browser security-testing application
- A Python-based website server

The services were observed running during the assessment.

The reverse proxy forwards requests to locally hosted applications.

## 3. Remote Access and Networking

The system uses Tailscale for private networking and Funnel
for externally accessible services.

The existing remote-access configuration is operational and
must be preserved unless changes are explicitly authorized.

Externally accessible services require appropriate access
controls and regular security review.

## 4. Firewall Assessment

The initial inspection identified existing firewall rules
and networking components managed by the system.

UFW was not installed.

A complete review of firewall rules requires appropriate
administrative permissions.

No firewall changes were made.

## 5. Additional Services

The inspection identified additional system services,
including remote desktop, local network discovery,
printing, DNS, and locally hosted applications.

Each service should be reviewed according to its operational
purpose and access requirements before any changes are proposed.

## 6. System Resource Baseline

The machine has approximately:

- 7 GiB of RAM
- 4 GiB of swap
- 8 logical CPU threads

The system has limited memory resources, so future monitoring
and auditing tools should remain lightweight.

## 7. Service Management

The initial inspection identified several systemd units
in a failed state.

A failed unit does not necessarily indicate that its
associated functionality is unavailable.

Further investigation should be performed separately,
with particular care to preserve existing network access.

## 8. Security Observations

The assessment identified areas for future review:

- Access controls for externally accessible applications.
- Services listening on network interfaces.
- Firewall policy and rule management.
- Remote desktop security.
- Failed systemd units.
- Service availability and recovery procedures.
- Backup and monitoring practices.

These findings are recommendations for controlled review,
not authorization to modify the system.

## 9. Change Control

All future administrative changes must follow these principles:

1. Perform read-only checks first.
2. Obtain explicit approval before modifying services or networking.
3. Create timestamped backups before configuration edits.
4. Preserve existing remote-access functionality.
5. Validate configurations before applying approved changes.
6. Verify service availability after approved changes.
7. Document actions and results.

## 10. Assessment Conclusion

The Ubuntu environment provides a practical foundation for
demonstrating Linux system administration, service monitoring,
network assessment, and security documentation.

Future work will focus on improving visibility, automation,
access-control review, backups, and recovery procedures.

No configuration changes were made during this assessment.
