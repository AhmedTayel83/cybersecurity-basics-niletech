NileTech Solutions

Cybersecurity Basics Project

Mitigation Strategies for Identified Security Risks

Person 5 Deliverable — Option 1: Organization Security

Prepared as the fifth stage of the project, building directly on:

Task 1 — Company Profile & Asset Inventory (Person 1)

Person 2 — Asset Mapping, Criticality & Risk Assessment

Person 3 — Phishing Simulation (SEToolkit)

Person 4 — Weak-Password Dictionary-Attack Simulation (Hydra)

# Table of Contents

1. Purpose and Scope

2. Mitigation Methodology and Framework

3. Defense-in-Depth Strategy for NileTech Solutions

4. Asset-by-Asset Mitigation Matrix

5. Validation of Mitigations Against the Practical Attack Simulations

6. Prioritized Mitigation Roadmap

7. Hand-off to Active Directory Implementation (Person 6 & Person 7)

8. Mitigation Coverage Summary

9. Assumptions and Limitations

Practical evidence: https://github.com/AhmedTayel83/cybersecurity-basics-niletech/tree/main/videos/person7 and original screenshots under evidence/original/

10. Conclusion

11. Scope Confirmation

# 1. Purpose and Scope

This report documents the Person 5 deliverable for the NileTech Solutions cybersecurity project: identifying mitigation strategies for every asset in the inventory, so that each threat identified by Person 2 and each attack vector demonstrated practically by Person 3 and Person 4 is matched with a concrete, actionable protective control.

This document builds directly on the three preceding deliverables rather than repeating their analysis:

The Task 1 report (Person 1) defines the company profile and the complete 28-asset inventory (AST-001 to AST-028), organized into Servers, Network Devices, End-user Devices, Software/Applications, Data Assets, and Identity/Access categories.

The Person 2 report maps each asset to its responsible department, classifies criticality, identifies a representative threat per asset, and assigns a preliminary risk score (Likelihood × Impact).

The Person 3 report demonstrates, in an isolated lab, a credential-harvesting phishing attack using SEToolkit against the scenario tied to Microsoft 365 (AST-015) and Employee User Accounts (AST-025), the company’s sole email platform being Microsoft 365 (Exchange Online).

The Person 4 report demonstrates, in the same isolated lab, a weak-password dictionary attack using Hydra against an SSH account, and the effect of a basic rate-limiting control.

The scope of this document is limited to mitigation strategy identification and prioritization. It does not configure Active Directory, Group Policy Objects, or any production system — those activities belong to Person 6 (AD structure and configuration) and Person 7 (GPOs and security testing), and Section 7 of this report defines the hand-off between this deliverable and theirs.

# 2. Mitigation Methodology and Framework

## 2.1 Control Types

Each recommended mitigation is, where relevant, one or more of the following control types:

Preventive — reduces the likelihood that a threat succeeds in the first place (e.g., MFA, strong password policy, least-privilege permissions, patching).

Detective — identifies that a threat event is occurring or has occurred (e.g., audit logging, antivirus alerting, failed-login monitoring).

Corrective — limits damage or restores normal operation after an incident (e.g., tested backups, incident response, account lockout recovery).

## 2.2 Control Domains

Controls are also tagged by the domain in which they are implemented, matching how NileTech's IT Department would actually deploy them:

Administrative — policies, training, approval workflows, and access-governance decisions.

Technical — software, configuration, and system-level controls (firewalls, encryption, MFA, patching, monitoring).

Physical — controls over physical access to hardware, media, and facilities.

## 2.3 Prioritization Approach

Mitigation priority follows directly from the risk level Person 2 assigned to each asset's representative threat, so that limited time and budget are spent first on the risks most likely to cause the most damage:

| Risk Level | Recommended Response Window | Rationale |
| --- | --- | --- |
| Critical | Immediate (0–30 days) | Likelihood × Impact = 9. Severe, plausible business disruption. |
| High | Short-term (1–3 months) | Score of 6. Significant disruption or exposure is plausible. |
| Medium | Medium-term (3–6 months) | Score of 4. Noticeable but generally contained impact. |
| Low | Ongoing / Low priority | Score of 1–2. Limited impact; address in routine IT cycles. |

# 3. Defense-in-Depth Strategy for NileTech Solutions

No single control fully mitigates the threats identified by Person 2 or demonstrated by Person 3 and Person 4. The mitigation matrix in Section 4 is therefore organized around a defense-in-depth model: multiple independent layers, so that the failure of any one control (for example, an employee missing a phishing warning) does not by itself lead to a successful compromise.

| Layer | Representative Controls (see Section 4 for full detail) |
| --- | --- |
| Governance & Awareness | Security policies, approval workflows, recurring security-awareness and phishing training, change management. |
| Identity & Access | MFA, strong password policy, account lockout, least privilege, privileged-account separation — to be operationalized in Active Directory by Person 6/7. |
| Perimeter & Network | Firewall deny-by-default rules, VPN with MFA, Wi-Fi segmentation, router hardening, VLAN segmentation. |
| Endpoint Protection | Centrally managed antivirus, disk encryption, patch management, removable-media controls. |
| Application & Data | Role-based access control, encryption at rest/in transit, audit logging, maker-checker approvals. |
| Backup & Recovery | Offline/immutable backups, scheduled restoration testing, business-continuity planning. |
| Physical Security | Server-room access control, spare-hardware procedures, secure printer handling. |

# 4. Asset-by-Asset Mitigation Matrix

The table below provides a specific mitigation strategy for every one of the 28 assets in the Person 1 inventory, directly addressing the representative threat scenario and risk level that Person 2 assigned to each asset. This satisfies the project requirement to identify mitigation strategies for each asset and list them.

| Asset ID | Asset / Threat Scenario | Risk | Mitigation Strategies | Control Domain / Priority |
| --- | --- | --- | --- | --- |
| AST-001 | Domain Controller Threat: Unauthorized Access / Credential Theft | High | Restrict administrative logon to a small, dedicated admin group — no standard user accounts permitted. Require strong authentication (long passphrase + MFA where supported) for every DC administrative login. Enable and regularly review Windows Security auditing (logon events, account management) on the DC. Keep the DC patched and limit installed roles to directory services only. | Technical + Administrative Short-term (1–3 months) Owner: IT |
| AST-002 | File Server Threat: Ransomware | Critical | Deploy and keep updated endpoint/antivirus protection on the file server. Enforce least-privilege share permissions (no "Everyone: Full Control"). Maintain offline/immutable backups (AST-005) and test restoration regularly. Disable legacy, unneeded sharing protocols (e.g., SMBv1) and restrict macro execution on shared files. Monitor for mass file-rename/encryption activity as an early ransomware indicator. | Technical + Administrative Immediate (0–30 days) Owner: IT |
| AST-003 | Database Server Threat: Unauthorized Access / Data Exfiltration | High | Restrict access to application service accounts and authorized DBAs only — no shared/generic logins. Apply least-privilege database roles; separate read, write, and administrative permissions. Enable database activity logging and review for anomalous queries. Encrypt sensitive data at rest and require encrypted (TLS) connections in transit. | Technical + Administrative Short-term (1–3 months) Owner: IT |
| AST-004 | Web Server Threat: DDoS / Web Application Attack | Medium | Place the server behind the firewall (AST-007) with connection-rate-limiting rules. Keep the web server and its software stack patched. Consider a CDN/WAF or ISP-level DDoS protection if the website is business-critical. Monitor resource usage and uptime; alert on abnormal traffic spikes. | Technical Medium-term (3–6 months) Owner: IT |
| AST-005 | Backup Server Threat: Ransomware / Backup Deletion | High | Keep at least one backup copy offline or immutable (air-gapped / write-once) so ransomware cannot reach it. Test restoration on a defined schedule, not only backup-completion status. Restrict administrative access to a small, dedicated group. Monitor backup job success/failure and alert on missed backup windows. | Technical + Administrative + Physical Short-term (1–3 months) Owner: IT |
| AST-006 | Router Threat: Unauthorized Access / Configuration Tampering | High | Change all default credentials; disable unused management interfaces (Telnet, unused web admin). Restrict management access to the internal admin network only — no public-facing admin panel. Maintain a documented, version-controlled configuration baseline reviewed through change management. Keep firmware updated. | Technical + Administrative Short-term (1–3 months) Owner: IT |
| AST-007 | Firewall Threat: Rule Bypass / Unauthorized Access | High | Apply a deny-by-default rule base, opening only the ports/services actually required. Review firewall rules periodically and remove unused or overly broad rules. Require dual-review / change approval before any rule change. Enable logging and alerting on blocked or suspicious traffic spikes. | Technical + Administrative Short-term (1–3 months) Owner: IT |
| AST-008 | Network Switches Threat: MAC Flooding / VLAN Hopping | Medium | • Enable port security and disable unused switch ports to limit rogue-device and MAC-flooding attacks. Use VLAN segmentation to limit the impact of a single switch failure or compromise. Disable unused switch ports. Include switches in a basic health-monitoring routine (e.g., SNMP checks). • Enable DHCP snooping and dynamic ARP inspection where supported to block traffic interception. | Technical + Physical Medium-term (3–6 months) Owner: IT |
| AST-009 | Wi-Fi Access Points Threat: Evil Twin / Unauthorized Wireless Access | Medium | Use WPA2/WPA3-Enterprise (per-user credentials) instead of a single shared pre-shared key. Isolate guest/visitor Wi-Fi on its own VLAN with no access to internal resources. Change default admin credentials and disable WPS. Periodically review connected-device lists for unrecognized clients. • Train staff to verify the official SSID and report look-alike (evil-twin) networks. | Technical + Administrative Medium-term (3–6 months) Owner: IT |
| AST-010 | VPN Gateway Threat: Credential Stuffing / Unauthorized Access | High | Require MFA for all VPN logins. Grant least-privilege internal network access once connected, not full network access by default. Keep gateway firmware/software patched. Log and review connection attempts, especially failures and unusual times/locations. • Block or challenge logins after repeated failures to defeat credential stuffing. | Technical + Administrative Short-term (1–3 months) Owner: IT |
| AST-011 | Employee Laptops Threat: Malware (phishing-delivered) | High | Deploy centrally managed endpoint protection with automatic signature updates (AST-018). Enforce full-disk encryption to protect data if a device is lost or stolen. Enforce least privilege: employees use standard, non-administrator accounts day-to-day. Patch operating systems and applications through a managed update process. | Technical + Administrative Short-term (1–3 months) Owner: Multiple Departments |
| AST-012 | Desktop PCs Threat: Malware | Medium | Apply the same baseline as laptops: managed antivirus, least-privilege accounts, timely patching. Restrict or auto-scan removable media (USB) where not required for the role. Enforce automatic screen-lock after a short idle period. | Technical + Administrative Medium-term (3–6 months) Owner: Multiple Departments |
| AST-013 | Network Printers Threat: Unauthorized Access / Data Exposure | Low | Enable pull-printing / PIN release so documents only print once the user is present. Change default admin passwords and disable unused network services (FTP, unused web admin). Clear or secure printer storage and job logs periodically, especially before decommissioning. | Technical + Physical Ongoing / Low priority Owner: Multiple Departments |
| AST-014 | Windows Server Threat: Exploitation of Unpatched Vulnerabilities / Malware | High | Patch promptly; minimize installed roles and features to reduce attack surface. Deploy server protection with behavior-based detection. Segregate server-management traffic onto a dedicated administrative VLAN where feasible. Maintain regular configuration and data backups (ties to AST-005). | Technical + Administrative Short-term (1–3 months) Owner: IT |
| AST-015 | Microsoft 365 Threat: Phishing / Account Compromise | Critical | Enforce MFA on every account — no exceptions for convenience. Enable built-in anti-phishing protections (Safe Links / Safe Attachments or equivalent). Apply Conditional Access restricting logins to expected devices/locations where feasible. Provide ongoing phishing-awareness training and simulated-phishing exercises (Section 5.1). Deploy email filtering with attachment and link scanning. Enforce SPF, DKIM, and DMARC to reduce spoofed sender-forged email. | Technical + Administrative Immediate (0–30 days) Owner: All Departments |
| AST-016 | ERP System Threat: Unauthorized Access / Data Modification | High | Enforce role-based access so only authorized Finance staff can post or modify transactions. Maintain an audit trail of all financial-record changes with periodic independent review. Require maker-checker approval workflows for sensitive transactions. Keep the application and its underlying database patched. | Technical + Administrative Short-term (1–3 months) Owner: Finance |
| AST-017 | CRM System Threat: Data Breach | High | Restrict access to Sales and Marketing staff on a least-privilege, need-to-know basis. Encrypt customer data at rest and in transit. Log and monitor record access; alert on bulk export/download activity. Apply MFA where the platform supports it. | Technical + Administrative Short-term (1–3 months) Owner: Sales and Marketing |
| AST-018 | Antivirus Software Threat: Tampering / Protection Disabling | Medium | Centrally manage deployment/licensing to verify coverage across all 65 licensed endpoints. Monitor agent health centrally; alert on agents that are outdated, disabled, or not reporting. Define a process to re-enable/reinstall protection promptly on any unprotected endpoint. • Enable tamper protection so standard users and malware cannot disable or uninstall the agent. | Technical + Administrative Medium-term (3–6 months) Owner: IT |
| AST-019 | Customer Database Threat: Data Breach / Exfiltration | High | Encrypt data at rest; mask or restrict sensitive fields where full detail is not needed. Apply least-privilege access and log all access/export activity. Apply the same database-hardening controls described for AST-003. Include in the backup and recovery plan. | Technical + Administrative Short-term (1–3 months) Owner: Sales and Marketing |
| AST-020 | Financial Records Threat: Data Modification / Ransomware | High | Restrict access to Finance Department and authorized Top Management only. Enable version history/audit logging so unauthorized changes can be traced. Apply the ERP maker-checker control (AST-016) to reduce unilateral record changes. Back up on the same schedule as other critical data assets. | Administrative + Technical Short-term (1–3 months) Owner: Finance |
| AST-021 | Employee Records Threat: Data Breach | High | Restrict access to HR staff and authorized Top Management only via folder/file permissions. Encrypt stored personal data where the storage platform supports it. Log and periodically review access to the HR records repository. Apply data-handling / confidentiality policy and training for HR staff. | Administrative + Technical Short-term (1–3 months) Owner: HR |
| AST-022 | Contracts Threat: Unauthorized Access / Exfiltration | Medium | Restrict the repository to Top Management and specifically authorized staff. Apply document-level permissions or watermarking for sensitive agreements where supported. Log repository access and review logs periodically. Include contracts in the backup and retention policy. | Administrative + Technical Medium-term (3–6 months) Owner: Top Management |
| AST-023 | Project Management Software Threat: Unauthorized Access / Data Deletion | Medium | • Enforce role-based access so only project members can view, edit, or delete their project data. • Enable version history / recycle-bin recovery and include the platform in tested backups against data deletion. • Restrict administrative configuration rights to IT and Operations leads only, with MFA where supported. • Apply standard patching and vendor-update processes. | Technical + Administrative Medium-term (3–6 months) Owner: Operations |
| AST-024 | HR Management System Threat: Unauthorized Access | High | Restrict access to HR staff with role-based permissions (view / edit / admin separated). Apply MFA if the platform is cloud-hosted or externally accessible. Log and periodically review access to sensitive HR functions (e.g., payroll data). | Administrative + Technical Short-term (1–3 months) Owner: HR |
| AST-025 | Employee User Accounts Threat: Credential Compromise (Phishing / Weak Password) | Critical | Enforce a strong password policy (minimum length/complexity, no common or breached passwords). Enforce account lockout after a defined number of failed login attempts. Enforce MFA on all accounts, especially email/Microsoft 365 and any externally reachable service. Provide mandatory, recurring security-awareness training on phishing and password hygiene. Apply least privilege: standard accounts should not hold local-admin rights on their own devices. | Administrative + Technical Immediate (0–30 days) Owner: IT |
| AST-026 | Privileged / Admin Accounts Threat: Privilege Escalation / Credential Theft | High | Limit the number of privileged accounts to the minimum necessary (currently 3 at NileTech). Require dedicated administrative accounts, separate from an IT staff member's everyday account. Enforce MFA on all administrative accounts without exception. Apply least privilege and log/review all privileged-account activity. | Administrative + Technical Short-term (1–3 months) Owner: IT |
| AST-027 | Source Code Repository Threat: Unauthorized Repository Access / Code Theft | High | • Enforce repository-level least-privilege access: developers see only the projects they work on, with MFA on every account. • Protect main/release branches: require pull-request review and block direct pushes and force-pushes. • Scan commits for leaked secrets (API keys, passwords) and block or alert on detection; rotate any exposed secret immediately. • Audit clone, download, and permission-change activity, and review access when staff leave or change projects. | Technical + Administrative Short-term (1–3 months) Owner: Operations |
| AST-028 | Client Project Data Threat: Data Breach / Exfiltration | High | • Apply per-project folder permissions so each project team can access only its own client data (least privilege). • Encrypt client data at rest and in transit, and restrict external sharing/download links to approved recipients. • Log and review bulk access, export, and sharing activity to detect exfiltration early. • Include client project data in tested backups and in the retention/deletion schedule agreed with each client. | Technical + Administrative Short-term (1–3 months) Owner: Operations |

# 5. Validation of Mitigations Against the Practical Attack Simulations

Person 3 and Person 4 each demonstrated, in a controlled and fully isolated lab, that a threat scored Critical by Person 2 is realistic and not merely theoretical. This section confirms that the mitigations proposed in Section 4 directly address what was actually observed in those two simulations.

## 5.1 Mitigating the Phishing / Credential-Harvesting Attack (Person 3)

Person 3's SEToolkit Credential Harvester cloned a Google-style login page and captured submitted credentials immediately, with the only available detection cues being the mismatched IP address in the browser bar and the "Not secure" warning. Against AST-015 (Microsoft 365) and AST-025 (Employee User Accounts), this report recommends:

Security-awareness training focused specifically on the cues Person 3's own report identifies: checking the domain in the address bar and treating any unexpected "Not secure" warning as a stop sign before entering credentials.

MFA on every email and Microsoft 365 account, so that a captured password alone — exactly what SET captured in the simulation — is not sufficient to access the account.

Email filtering plus SPF/DKIM/DMARC so that a phishing lure is less likely to reach an employee's inbox in the first place.

A simple, well-publicized reporting channel so an employee who notices a suspicious link can flag it before anyone else clicks it.

## 5.2 Mitigating the Weak-Password Dictionary Attack (Person 4)

Person 4's Hydra attack recovered the password "123456" in about five seconds against an unprotected SSH account, and still succeeded — only roughly six times slower — after a basic iptables rate-limiting rule was added. Against AST-025 (Employee User Accounts) and AST-026 (Privileged/Admin Accounts), this report recommends:

A strong password policy that makes a password like "123456" impossible to set in the first place — this is the control Person 4's own conclusion identifies as the most fundamental gap.

Account lockout thresholds in addition to network-level rate-limiting, since Person 4's results show that rate-limiting alone slows an attack but does not stop a weak, early-in-wordlist password from eventually being guessed.

MFA on all accounts, so that even a successfully guessed password — as happened in both the before- and after-protection runs of Person 4's test — does not by itself grant access.

Monitoring and alerting on repeated failed logins so that an ongoing dictionary attack, like the one Person 4 generated, is detected and investigated rather than left running unnoticed.

Both validations confirm the same conclusion: the controls recommended for AST-025 and AST-026 in Section 4 are not generic best practice — they are the specific fixes for the specific weaknesses Person 3 and Person 4 proved were exploitable.

# 6. Prioritized Mitigation Roadmap

Grouping the 28 assets by the priority windows defined in Section 2.3 gives NileTech's IT Department a practical rollout order.

| Window | Assets (Asset IDs) | Focus |
| --- | --- | --- |
| Immediate (0–30 days) | AST-002, AST-015, AST-025 (3 assets) | Credential security (MFA, password policy), ransomware-resistant backups, phishing defenses. |
| Short-term (1–3 months) | AST-001, AST-003, AST-005, AST-006, AST-007, AST-010, AST-011, AST-014, AST-016, AST-017, AST-019, AST-020, AST-021, AST-024, AST-026, AST-027, AST-028 (17 assets) | Network/server hardening, access control on sensitive data and source code, privileged-account controls. |
| Medium-term (3–6 months) | AST-004, AST-008, AST-009, AST-012, AST-018, AST-022, AST-023 (7 assets) | Wi-Fi/endpoint hardening, application access control, service-continuity planning. |
| Ongoing | AST-013 (1 assets) | Routine hardening folded into standard IT operating procedures. |

# 7. Hand-off to Active Directory Implementation (Person 6 & Person 7)

Project requirement 9 specifies that Active Directory must be used as one of the mitigation strategies. Several of the Administrative and Technical controls recommended in Section 4 are specifically designed to be implemented through Active Directory rather than through a separate, standalone tool, so that this report's recommendations flow directly into the next two project stages without duplication of effort.

| Mitigation from this report | How it becomes an Active Directory control (Person 6 / Person 7) |
| --- | --- |
| Least-privilege administrative access to the Domain Controller (AST-001) and privileged accounts (AST-026) | Dedicated administrative OU and a restricted admin security group, separate from everyday user accounts (Person 6). |
| Department-based access separation used throughout Section 4 (e.g., HR records AST-021, Finance records AST-020, Contracts AST-022, Client Project Data AST-028) | Organizational Units mirroring NileTech’s seven departments, with users, groups, and department folder permissions accordingly (Person 6). |
| Strong password policy for Employee User Accounts (AST-025) | A Group Policy Object enforcing minimum length, complexity, and password history (Person 7). |
| Account lockout for Employee User Accounts (AST-025) | A Group Policy Object enforcing account lockout threshold, duration, and reset counter (Person 7). |
| Least privilege for laptops/desktops (AST-011, AST-012) | GPO restricting standard users from local-administrator rights on domain-joined devices (Person 7). |
| Endpoint hardening for laptops/desktops (AST-011, AST-012) | GPOs for idle screen lock, removable-media (USB) control, AutoRun disablement, and host firewall enforcement (Person 7). |
| Verification that controls actually work | Security testing of the configured GPOs and OU permissions, and documentation of results (Person 7). |

Active Directory design, OU structure, GPO configuration, and security testing are the responsibility of Person 6 and Person 7 respectively and are not performed in this document. The mapping above exists so the team can trace every Active Directory control back to the specific risk it was chosen to mitigate.

# 8. Mitigation Coverage Summary

The matrix in Section 4 recommends 116 individual mitigation actions across all 28 assets. The table below summarizes coverage by risk level and by control domain.

| Risk Level | Number of Assets | % of Inventory |
| --- | --- | --- |
| Critical | 3 | 11% |
| High | 17 | 61% |
| Medium | 7 | 25% |
| Low | 1 | 4% |

| Control Domain | Assets With At Least One Such Control |
| --- | --- |
| Administrative | 25 of 28 assets |
| Technical | 28 of 28 assets |
| Physical | 3 of 28 assets |

Every asset in the inventory received at least one Technical control and the large majority also received an Administrative control, consistent with the defense-in-depth approach in Section 3: technical controls reduce the chance an attack succeeds, while administrative controls (policy, training, approval, review) catch what the technical layer misses.

# 9. Assumptions and Limitations

Mitigation strategies are based on the asset descriptions, threats, and risk scores documented by Person 1 and Person 2, and on the attack results documented by Person 3 and Person 4. They have not been independently re-validated against NileTech's actual infrastructure.

Recommended controls assume a medium-sized organization (65 employees) with a single headquarters and no branch offices, consistent with the Person 1 company profile.

Some controls (e.g., Microsoft 365 Conditional Access, cloud-based MFA) assume the licensing tier in use supports the feature; this should be confirmed with the actual Microsoft 365 subscription before implementation.

This document does not replace a full policy-writing exercise, vendor selection process, or budget approval — it identifies what should be done and in what order, not the specific product or vendor NileTech should purchase.

Implementation and verification of Active Directory-based controls are addressed by Person 6 and Person 7; this report defines the requirement, not the configuration.

# 10. Conclusion

This report delivers a mitigation strategy for every one of the 28 assets in NileTech Solutions' inventory, directly tied to the threat and risk level Person 2 assigned to each asset. The three assets rated Critical — the File Server (AST-002), Microsoft 365 (AST-015), and Employee User Accounts (AST-025) — are prioritized for immediate action, with credential security (strong passwords, MFA, account lockout) and ransomware-resistant backups as the leading controls.

Crucially, the two highest-value recommendations in this report — enforcing a strong password policy and enforcing account lockout for Employee User Accounts — are not theoretical. They are a direct response to vulnerabilities Person 3 and Person 4 proved were exploitable in a real, if isolated, attack. This gives the project's mitigation stage an evidence base rather than a generic checklist.

Section 7 hands off the identity- and access-related controls to Active Directory, so that Person 6's domain structure and Person 7's Group Policy Objects implement — rather than duplicate — the mitigations identified here, completing the chain from company profiling, through risk assessment and practical attack validation, to a concrete, prioritized, and testable set of protective controls.

# 11. Scope Confirmation

This document covers only Person 5's deliverable: identifying and prioritizing mitigation strategies for every asset in the inventory, organized by control type and domain, and validated against the practical attack results from Person 3 and Person 4. It does not include company profiling or asset inventory (Task 1 / Person 1), asset mapping, criticality classification, threat identification, or risk scoring (Person 2), practical attack execution (Person 3, Person 4), or Active Directory structure, Group Policy configuration, or security testing (Person 6, Person 7) — those are documented in their respective deliverables.
