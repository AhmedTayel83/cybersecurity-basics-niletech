NileTech Solutions
Asset Mapping, Criticality Classification,
Threat Identification & Risk Assessment

# 1. Purpose and Scope

This report documents the Person 2 security-analysis activities for NileTech Solutions: (1) mapping assets to responsible departments and user groups, (2) classifying asset criticality, (3) identifying potential attacks and business impacts, and (4) performing a preliminary risk assessment. The analysis covers the 28 asset records (AST-001 to AST-028) in the project inventory, including the Identity / Access accounts, the Source Code Repository, and Client Project Data alongside the hardware, software, network, and data assets.

Important limitation: the ratings in this report are preliminary qualitative estimates based on the asset descriptions and assumed scenarios. They are not the result of a technical vulnerability assessment, incident-history review, or validated business-impact analysis. Departmental user groups are inferred where the inventory does not explicitly identify every beneficiary.

# 2. Methodology

## 2.1 Asset ownership and users

Asset Owner identifies the department responsible for managing or governing the asset. Beneficiary / User Departments identifies teams that use or depend on it. These roles are not necessarily the same: for example, IT may administer the Domain Controller while employees in all departments rely on its authentication services.

## 2.2 Criticality criteria

Criticality reflects the business importance of an asset if it is lost, unavailable, damaged, or compromised. The classification considers business impact and the confidentiality, integrity, and availability needs of the asset. It is distinct from risk: a critical asset can have a lower assessed likelihood for a particular threat.

| Level | Definition |
| --- | --- |
| Critical | Loss or compromise could severely disrupt essential operations or expose highly sensitive information. |
| High | Loss or compromise could significantly disrupt a business function or expose important information. |
| Medium | Impact is noticeable but likely limited to a team or process, with plausible workarounds. |
| Low | Limited operational or information impact; alternatives are generally available. |

## 2.3 Risk scoring

Likelihood and Impact are each scored from 1 to 3. Risk Score = Likelihood × Impact.

| Score | Likelihood | Impact |
| --- | --- | --- |
| 1 – Low | Unlikely | Limited effect |
| 2 – Medium | Possible | Noticeable disruption or damage |
| 3 – High | Relatively likely | Severe effect on operations, data, or essential services |

Risk bands: 1–2 = Low; 3–4 = Medium; 6 = High; 9 = Critical.

Only these scores are possible with a 1–3 by 1–3 multiplication scale: 1, 2, 3, 4, 6, and 9.

# 3. Asset-to-Department Mapping

The mapping below separates the accountable owner from departments that use or depend on the asset. Where the inventory describes an asset as shared across multiple departments, the owner is retained as 'Multiple Departments' rather than inventing a department-level allocation.

| Asset ID | Asset Name | Responsible Owner | Beneficiary / User Departments |
| --- | --- | --- | --- |
| AST-001 | Domain Controller | IT | All departments |
| AST-002 | File Server | IT | All departments |
| AST-003 | Database Server | IT | Departments using internal systems and databases |
| AST-004 | Web Server | IT | Website users and relevant business teams |
| AST-005 | Backup Server | IT | All departments |
| AST-006 | Router | IT | All departments |
| AST-007 | Firewall | IT | All departments |
| AST-008 | Network Switches | IT | All departments |
| AST-009 | Wi-Fi Access Points | IT | Employees and authorized wireless users |
| AST-010 | VPN Gateway | IT | Authorized remote employees |
| AST-011 | Employee Laptops | Multiple Departments | Assigned employees across departments |
| AST-012 | Desktop PCs | Multiple Departments | Assigned employees across departments |
| AST-013 | Network Printers | Multiple Departments | Departments using shared printers |
| AST-014 | Windows Server | IT | Departments relying on server-hosted services |
| AST-015 | Microsoft 365 | All Departments | All departments |
| AST-016 | ERP System | Finance | Finance primarily |
| AST-017 | CRM System | Sales and Marketing | Sales and Marketing |
| AST-018 | Antivirus Software | IT | All departments / protected endpoints |
| AST-019 | Customer Database | Sales and Marketing | Sales and Marketing; other approved users if applicable |
| AST-020 | Financial Records | Finance | Finance; Top Management when authorized |
| AST-021 | Employee Records | HR | HR; Top Management when authorized |
| AST-022 | Contracts | Top Management | Top Management and departments involved in contracts |
| AST-023 | Project Management Software | Operations | Operations and project teams |
| AST-024 | HR Management System | HR | HR |
| AST-025 | Employee User Accounts | IT | All departments |
| AST-026 | Privileged / Admin Accounts | IT | IT Department |
| AST-027 | Source Code Repository | Operations | Operations (software delivery teams) and IT |
| AST-028 | Client Project Data | Operations | Operations and project teams; Top Management when authorized |

# 4. Criticality Classification

| Asset ID | Asset Name | Criticality |
| --- | --- | --- |
| AST-001 | Domain Controller | Critical |
| AST-002 | File Server | Critical |
| AST-003 | Database Server | Critical |
| AST-004 | Web Server | High |
| AST-005 | Backup Server | Critical |
| AST-006 | Router | High |
| AST-007 | Firewall | Critical |
| AST-008 | Network Switches | Medium |
| AST-009 | Wi-Fi Access Points | Medium |
| AST-010 | VPN Gateway | High |
| AST-011 | Employee Laptops | High |
| AST-012 | Desktop PCs | High |
| AST-013 | Network Printers | Low |
| AST-014 | Windows Server | High |
| AST-015 | Microsoft 365 | High |
| AST-016 | ERP System | High |
| AST-017 | CRM System | High |
| AST-018 | Antivirus Software | High |
| AST-019 | Customer Database | Critical |
| AST-020 | Financial Records | Critical |
| AST-021 | Employee Records | Critical |
| AST-022 | Contracts | High |
| AST-023 | Project Management Software | Medium |
| AST-024 | HR Management System | High |
| AST-025 | Employee User Accounts | High |
| AST-026 | Privileged / Admin Accounts | Critical |
| AST-027 | Source Code Repository | Critical |
| AST-028 | Client Project Data | Critical |

Criticality rationale is based on the function and information handled by each asset. Core identity, file, database, backup, network-security, source-code, client-data, and sensitive-data assets receive Critical ratings because disruption or compromise may affect essential services or confidential information. The resulting distribution is 11 Critical, 13 High, 3 Medium, and 1 Low, which keeps the Critical label meaningful instead of applying it to almost everything.

# 5. Threat Identification

Threats below are potential scenarios, not confirmed incidents or verified vulnerabilities. A threat describes what could happen; a vulnerability is a weakness that may enable it. The inventory alone does not prove that any listed vulnerability exists.

| Asset ID | Asset Name | Potential Threat | Potential Business Impact |
| --- | --- | --- | --- |
| AST-001 | Domain Controller | Unauthorized Access / Credential Theft | Central authentication and identity services may be disrupted or compromised, affecting access across all departments. |
| AST-002 | File Server | Ransomware | Company files and shared departmental documents may become unavailable or encrypted, stopping daily work. |
| AST-003 | Database Server | Unauthorized Access / Data Exfiltration | Unauthorized access may expose or alter data supporting internal systems. |
| AST-004 | Web Server | DDoS / Web Application Attack | Website or web-based services may become unavailable or defaced, harming customer trust. |
| AST-005 | Backup Server | Ransomware / Backup Deletion | Loss of accessible backups may prevent recovery after an incident and turn a recoverable attack into a permanent loss. |
| AST-006 | Router | Unauthorized Access / Configuration Tampering | An attacker who controls the router may redirect or intercept traffic and interrupt connectivity. |
| AST-007 | Firewall | Rule Bypass / Unauthorized Access | Bypassed or weakened rules may expose internal systems to the Internet or interrupt legitimate traffic. |
| AST-008 | Network Switches | MAC Flooding / VLAN Hopping | An attacker on the LAN may bypass network segmentation or intercept traffic between devices. |
| AST-009 | Wi-Fi Access Points | Evil Twin / Unauthorized Wireless Access | A rogue access point may trick employees into connecting and expose their traffic and credentials. |
| AST-010 | VPN Gateway | Credential Stuffing / Unauthorized Access | Compromised VPN access may give an attacker a direct path into the internal network. |
| AST-011 | Employee Laptops | Malware (phishing-delivered) | Malware may disrupt employee work, steal locally stored data, or spread to shared systems. |
| AST-012 | Desktop PCs | Malware | Compromise may disrupt workstation use or expose accessible information. |
| AST-013 | Network Printers | Unauthorized Access / Data Exposure | Printed documents or stored print jobs may be exposed; operational impact is usually limited. |
| AST-014 | Windows Server | Exploitation of Unpatched Vulnerabilities / Malware | Server compromise may disrupt infrastructure services and provide a foothold for lateral movement. |
| AST-015 | Microsoft 365 | Phishing / Account Compromise | Compromised accounts may expose documents and email and disrupt organization-wide collaboration. |
| AST-016 | ERP System | Unauthorized Access / Data Modification | Unauthorized changes may affect financial and resource-management processes. |
| AST-017 | CRM System | Data Breach | Customer and sales information may be exposed or altered. |
| AST-018 | Antivirus Software | Tampering / Protection Disabling | Malware that disables protection may spread undetected across endpoints. |
| AST-019 | Customer Database | Data Breach / Exfiltration | Customer information may be exposed, affecting confidentiality, customer trust, and legal obligations. |
| AST-020 | Financial Records | Data Modification / Ransomware | Altered or exposed financial records may affect reporting and business decisions. |
| AST-021 | Employee Records | Data Breach | Personal and employment information may be exposed. |
| AST-022 | Contracts | Unauthorized Access / Exfiltration | Confidential agreements may be exposed or altered, creating legal and commercial risk. |
| AST-023 | Project Management Software | Unauthorized Access / Data Deletion | Task and project information may become unavailable, delaying delivery. |
| AST-024 | HR Management System | Unauthorized Access | Unauthorized access may expose or affect employee administration records. |
| AST-025 | Employee User Accounts | Credential Compromise (Phishing / Weak Password) | Compromised employee accounts may allow unauthorized access to email, files, and business applications across departments. |
| AST-026 | Privileged / Admin Accounts | Privilege Escalation / Credential Theft | Compromise of an administrative account could allow full control over servers, network devices, and Active Directory. |
| AST-027 | Source Code Repository | Unauthorized Repository Access / Code Theft | Stolen or tampered source code may expose client systems, leak secrets, and destroy client trust. |
| AST-028 | Client Project Data | Data Breach / Exfiltration | Exposure of client project data may breach contracts and cause legal and reputational damage. |

# 6. Preliminary Risk Assessment

Each asset is assessed against one representative threat scenario to keep the initial register concise. Likelihood and Impact values are provisional assumptions and should be validated with system owners, security controls, incident records, and business continuity requirements.

| Asset ID | Asset Name | Threat Scenario | Likelihood | Impact | Score | Risk Level |
| --- | --- | --- | --- | --- | --- | --- |
| AST-001 | Domain Controller | Unauthorized Access / Credential Theft | 2 | 3 | 6 | High |
| AST-002 | File Server | Ransomware | 3 | 3 | 9 | Critical |
| AST-003 | Database Server | Unauthorized Access / Data Exfiltration | 2 | 3 | 6 | High |
| AST-004 | Web Server | DDoS / Web Application Attack | 2 | 2 | 4 | Medium |
| AST-005 | Backup Server | Ransomware / Backup Deletion | 2 | 3 | 6 | High |
| AST-006 | Router | Unauthorized Access / Configuration Tampering | 2 | 3 | 6 | High |
| AST-007 | Firewall | Rule Bypass / Unauthorized Access | 2 | 3 | 6 | High |
| AST-008 | Network Switches | MAC Flooding / VLAN Hopping | 2 | 2 | 4 | Medium |
| AST-009 | Wi-Fi Access Points | Evil Twin / Unauthorized Wireless Access | 2 | 2 | 4 | Medium |
| AST-010 | VPN Gateway | Credential Stuffing / Unauthorized Access | 2 | 3 | 6 | High |
| AST-011 | Employee Laptops | Malware (phishing-delivered) | 3 | 2 | 6 | High |
| AST-012 | Desktop PCs | Malware | 2 | 2 | 4 | Medium |
| AST-013 | Network Printers | Unauthorized Access / Data Exposure | 2 | 1 | 2 | Low |
| AST-014 | Windows Server | Exploitation of Unpatched Vulnerabilities / Malware | 2 | 3 | 6 | High |
| AST-015 | Microsoft 365 | Phishing / Account Compromise | 3 | 3 | 9 | Critical |
| AST-016 | ERP System | Unauthorized Access / Data Modification | 2 | 3 | 6 | High |
| AST-017 | CRM System | Data Breach | 2 | 3 | 6 | High |
| AST-018 | Antivirus Software | Tampering / Protection Disabling | 2 | 2 | 4 | Medium |
| AST-019 | Customer Database | Data Breach / Exfiltration | 2 | 3 | 6 | High |
| AST-020 | Financial Records | Data Modification / Ransomware | 2 | 3 | 6 | High |
| AST-021 | Employee Records | Data Breach | 2 | 3 | 6 | High |
| AST-022 | Contracts | Unauthorized Access / Exfiltration | 2 | 2 | 4 | Medium |
| AST-023 | Project Management Software | Unauthorized Access / Data Deletion | 2 | 2 | 4 | Medium |
| AST-024 | HR Management System | Unauthorized Access | 2 | 3 | 6 | High |
| AST-025 | Employee User Accounts | Credential Compromise (Phishing / Weak Password) | 3 | 3 | 9 | Critical |
| AST-026 | Privileged / Admin Accounts | Privilege Escalation / Credential Theft | 2 | 3 | 6 | High |
| AST-027 | Source Code Repository | Unauthorized Repository Access / Code Theft | 2 | 3 | 6 | High |
| AST-028 | Client Project Data | Data Breach / Exfiltration | 2 | 3 | 6 | High |

# 7. Recommended Security Controls

| Risk Area | Recommended Controls |
| --- | --- |
| Unauthorized access / account compromise | MFA where supported; role-based access control; least privilege; account lifecycle reviews; strong authentication. |
| Phishing | Security awareness training; email filtering; reporting process; MFA; verification of unusual requests. |
| Ransomware / malware | Endpoint protection; timely patching; least privilege; tested backups; network segmentation where appropriate. |
| Data breach / data modification | Access restrictions; encryption where appropriate; audit logging; data validation; periodic access reviews. |
| Unauthorized configuration changes | Secure configuration baselines; change management; periodic configuration reviews; restricted administrative access. |
| Denial of Service / service failure | Availability monitoring; capacity planning; resilience and recovery procedures; provider or network escalation plans. |
| Device theft / physical access | Device encryption; screen-lock policies; physical security for the server room; remote wipe for laptops; backup and recovery procedures. |

# 8. Practical Scenarios for the Project

## Scenario 1 – Phishing Simulation Using SET (Social-Engineer Toolkit)

Target assets: AST-015 Microsoft 365 and AST-025 Employee User Accounts. In an isolated lab, SET hosts a cloned login page of a fictional internal portal, and a consenting team member playing the role of an employee receives a simulated phishing message and signs in with a fictional test account. Capturing the test credentials on the attacker machine proves how one successful phish hands the attacker a valid employee identity. No real employees, real passwords, or production systems are involved.

## Scenario 2 – Weak Password Cracking

Target asset: AST-025 Employee User Accounts. Using password hashes generated in the lab for fictional accounts, a dictionary attack (John the Ripper / Hashcat) cracks weak passwords such as company-name-plus-year combinations within seconds or minutes, while a long passphrase remains uncracked in the same time. The comparison demonstrates why the Active Directory password policy, account lockout, and MFA implemented later in the project are necessary. Only lab-generated hashes are used; no real credentials are attacked.

# 9. Risk Summary

Critical: 3 assets

High: 17 assets

Medium: 7 assets

Low: 1 asset

Under the current provisional scoring, AST-002 (File Server), AST-015 (Microsoft 365), and AST-025 (Employee User Accounts) are rated Critical for their selected scenarios, because ransomware and credential compromise combine high likelihood with severe impact. The remaining assets are distributed across High (17), Medium (7), and Low (1). These results should be treated as a prioritization starting point rather than a verified statement of the company's actual security posture, and they directly motivate the two practical attacks and the Active Directory controls in the next project stages.

# 10. Assumptions and Items to Validate

- Confirm exact asset owners and beneficiary departments with the department heads.

- Confirm actual allocation of laptops, desktop PCs, and network printers; the current inventory does not provide a per-department device breakdown.

- Validate criticality with business owners, recovery time requirements, data sensitivity, and operational dependencies.

- Validate likelihood using incident history, exposure, existing controls, and vulnerability assessment results.

- Confirm whether backup copies are isolated or immutable and whether restoration tests are performed.

- Confirm whether MFA, endpoint protection, email filtering, network segmentation, and logging are implemented.

- Reassess residual risk after controls are implemented and tested.

# 11. Conclusion

This assessment provides a structured preliminary view of NileTech Solutions' assets, their departmental responsibilities, criticality, potential threats, and initial risk levels. It establishes a basis for the next project activities: selecting and implementing security controls, configuring Active Directory policies, and testing whether those controls reduce the identified risks.
