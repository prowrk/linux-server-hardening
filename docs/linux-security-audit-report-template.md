# Linux Security Audit Report Template

**Document classification:** [Public / Internal / Confidential]

**Report version:** [Version]

**Assessment date:** [YYYY-MM-DD]

**Prepared by:** [Assessor or team]

**System identifier:** [Approved hostname or asset reference]

---

## 1. Executive Summary

### 1.1 Assessment Overview

[Provide a concise summary of the assessment, its purpose, and the
system or environment reviewed.]

### 1.2 Overall Security Posture

[Summarize the general security observations without claiming that
the system is secure or compromised unless evidence supports that conclusion.]

### 1.3 Key Findings

| Finding ID | Finding | Severity | Status |
|---|---|---|---|
| LSA-001 | [Finding title] | [Critical/High/Medium/Low/Informational] | [Open/Closed] |
| LSA-002 | [Finding title] | [Severity] | [Status] |

### 1.4 Priority Recommendations

[List the most important recommended actions and explain their urgency.]

## 2. Assessment Scope

### 2.1 Systems Included

- System or asset identifier: [Identifier]
- Operating system: [Distribution and version]
- Environment: [Production / Development / Test / Other]
- Assessment date: [Date]

### 2.2 Assessment Objectives

[Describe the security questions and objectives addressed.]

### 2.3 Scope Limitations and Exclusions

[Identify systems, applications, networks, or controls not assessed.]

## 3. Assessment Methodology

### 3.1 Approach

[Describe the assessment process and whether checks were read-only,
manual, automated, or a combination.]

### 3.2 Tools Used

| Tool | Purpose | Version |
|---|---|---|
| [Tool name] | [Purpose] | [Version] |
| [Tool name] | [Purpose] | [Version] |

### 3.3 Evidence Collection

[Explain how observations were collected, recorded, protected, and reviewed.]

### 3.4 Assessment Constraints

[Record access limitations, unavailable data, and other factors affecting
assessment confidence.]

## 4. System Overview

| Attribute | Observation |
|---|---|
| Operating system | [Distribution and version] |
| Kernel | [Kernel version] |
| Architecture | [Architecture] |
| Host role | [Server / Workstation / Other] |
| Assessment date | [Date] |
| Assessor | [Name or team] |

Do not include credentials, private keys, sensitive IP addresses,
or confidential infrastructure details in reports intended for public release.

## 5. Findings Summary

| ID | Finding | Severity | Evidence | Status |
|---|---|---|---|---|
| LSA-001 | [Title] | [Severity] | [Evidence reference] | [Open/Closed] |
| LSA-002 | [Title] | [Severity] | [Evidence reference] | [Open/Closed] |

### 5.1 Severity Definitions

- **Critical:** A confirmed issue with potential for severe impact
  requiring urgent attention.
- **High:** A significant security issue requiring prompt remediation.
- **Medium:** A security weakness with a meaningful but more limited impact.
- **Low:** A lower-impact weakness or configuration improvement.
- **Informational:** An observation or recommendation that is not
  necessarily a security weakness.

Severity should reflect evidence, likelihood, impact, and relevant
environmental context. Do not assign severity based on assumptions alone.

## 6. Detailed Findings

Use the following structure for each finding.

### Finding LSA-001: [Finding Title]

**Severity:** [Critical / High / Medium / Low / Informational]

**Status:** [Open / In Progress / Accepted Risk / Closed]

**Affected asset:** [Approved asset identifier]

**Category:** [Access Control / Network / Configuration / Logging / Other]

#### 6.1 Description

[Explain the observed condition and why it matters.]

#### 6.2 Evidence

[Record the relevant observation, command output reference, configuration
review, or other supporting evidence. Redact sensitive information.]

#### 6.3 Security Impact

[Explain the plausible impact. Distinguish confirmed impact from potential risk.]

#### 6.4 Recommendation

[Describe a practical, proportionate remediation or risk-reduction action.]

#### 6.5 Remediation and Verification

- Responsible owner: [Owner]
- Target date: [Date]
- Approved change: [Reference or Not Applicable]
- Verification method: [Method]
- Verification result: [Pending / Passed / Failed]
- Closure date: [Date]

---

### Finding LSA-002: [Finding Title]

**Severity:** [Severity]

**Status:** [Status]

**Affected asset:** [Asset identifier]

**Category:** [Category]

#### Description

[Description]

#### Evidence

[Evidence reference and sanitized observation]

#### Security Impact

[Impact]

#### Recommendation

[Recommendation]

#### Remediation and Verification

[Owner, target date, approval, verification result, and closure details]

## 7. Risk Assessment

[Explain how likelihood and impact were evaluated.]

| Finding ID | Likelihood | Impact | Overall Risk | Rationale |
|---|---|---|---|---|
| LSA-001 | [Low/Medium/High] | [Low/Medium/High] | [Rating] | [Reason] |

Risk ratings should be justified by documented evidence and the
system's operational context.

## 8. Remediation Plan

| Finding ID | Recommended Action | Priority | Responsible Owner | Target Date | Status |
|---|---|---|---|---|---|
| LSA-001 | [Action] | [Priority] | [Owner] | [Date] | [Status] |
| LSA-002 | [Action] | [Priority] | [Owner] | [Date] | [Status] |

All system changes require appropriate authorization, a backup or
recovery plan, and a documented verification process.

## 9. Verification and Retesting

[Describe the checks performed after approved remediation.]

| Finding ID | Verification Method | Result | Evidence Reference |
|---|---|---|---|
| LSA-001 | [Method] | [Passed/Failed/Pending] | [Reference] |

A finding should only be marked closed when sufficient evidence
demonstrates that the identified issue has been addressed or formally
accepted by the responsible authority.

## 10. Residual Risks and Exceptions

[List unresolved findings, accepted risks, compensating controls,
and any outstanding assessment limitations.]

## 11. Conclusion

[Summarize the assessment outcome, key priorities, and recommended
next steps. Avoid unsupported claims about overall security.]

## 12. Appendices

### Appendix A: Evidence Register

| Evidence ID | Description | Collection Date | Storage Reference |
|---|---|---|---|
| EV-001 | [Description] | [Date] | [Protected reference] |

### Appendix B: References

[List relevant security standards, vendor documentation, and technical
references used during the assessment.]

### Appendix C: Approval and Review

| Role | Name | Date | Approval |
|---|---|---|---|
| Prepared by | [Name] | [Date] | [Status] |
| Reviewed by | [Name] | [Date] | [Status] |
| Authorized by | [Name] | [Date] | [Status] |

---

## Report Handling Notice

This template is intended for authorized security assessments.
Protect assessment evidence and confidential information according to
organizational policy.

Before publishing a report, remove credentials, private keys, personal
information, sensitive logs, internal network details, and other
confidential material.

A completed report documents the scope and evidence available at the
time of assessment. It is not a guarantee that all vulnerabilities
have been identified.
