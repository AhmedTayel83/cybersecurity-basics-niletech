NileTech Solutions

Cybersecurity Basics Project

Active Directory Implementation: Domain Installation & Organizational Structure

Person 6 Deliverable — Option 1: Organization Security

Prepared as the sixth stage of the project, building directly on:

•  Task 1 — Company Profile & Asset Inventory (Person 1)

•  Person 2 — Asset Mapping, Criticality & Risk Assessment

•  Person 3 — Phishing Simulation (SEToolkit)

•  Person 4 — Weak-Password Dictionary-Attack Simulation (Hydra)

•  Person 5 — Mitigation Strategies for Identified Security Risks

Table of Contents

1. Purpose and Scope

2. Server Environment & Active Directory Domain Configuration (AST-001 & AST-014)

3. Active Directory Organizational Unit (OU) Architecture

4. Security Groups & User Account Provisioning (AST-025 & AST-026)

5. Traceability to Risk Assessment & Mitigation Controls (Person 2 & Person 5)

6. Hand-off to Group Policy & Security Testing (Person 7)

7. Assumptions and Limitations

8. Conclusion

9. Scope Confirmation

1. Purpose and Scope

This report documents the Person 6 deliverable for the NileTech Solutions cybersecurity project: deploying a Windows Server Domain Controller in an isolated virtualized lab environment, establishing the central Active Directory forest and domain (niletech.local), and structuring Organizational Units (OUs), role-based Security Groups, and user accounts to operationalize the identity and access controls defined in earlier project deliverables.

This implementation builds directly on the five preceding stages of the project rather than repeating their analysis:

- Task 1 Report (Person 1): Defines NileTech Solutions' Cairo headquarters profile, 65-employee headcount across seven operational departments, and the 28-asset inventory (AST-001 to AST-028), including the Domain Controller (AST-001), Windows Server (AST-014), Employee User Accounts (AST-025), and Privileged / Admin Accounts (AST-026).

- Person 2 Report: Maps assets to responsible and beneficiary departments, classifies core identity and server assets as Critical, and assigns a Critical risk rating (Score = 9) to Employee User Accounts (AST-025) and a High risk rating (Score = 6) to the Domain Controller (AST-001) and Privileged / Admin Accounts (AST-026).

- Person 3 & Person 4 Reports: Demonstrates practically in an isolated lab how credential-harvesting phishing (SEToolkit) and weak-password dictionary attacks (Hydra) compromise unprotected user credentials.

- Person 5 Report: Specifies concrete technical and administrative mitigations for all 28 assets (116 actions) and defines the hand-off to Active Directory (Section 7): separating departmental access via Organizational Units and isolating privileged administrative accounts in a dedicated administrative OU and security group.

The scope of this deliverable is strictly limited to server preparation, Active Directory Domain Services (AD DS) installation, domain promotion, OU hierarchy design, Security Group creation, and user/administrative account provisioning. Group Policy Object (GPO) enforcement (such as password complexity, account lockout thresholds, and workstation local-admin restrictions) and security verification testing belong to Person 7 and are addressed in the hand-off specifications in Section 6.

2. Server Environment & Active Directory Domain Configuration (AST-001 & AST-014)

2.1 Virtual Machine & Network Baseline

To establish a clean, isolated infrastructure for NileTech Solutions' centralized authentication service (AST-001) running on Windows Server (AST-014), a dedicated virtual machine was provisioned in Oracle VirtualBox. Before installing directory services, the server hostname was standardized to DC01 and configured with a static IPv4 address so clients and future domain-joined endpoints can reliably resolve the Domain Controller.

| Configuration Parameter | Configured Value | Asset Alignment & Technical Rationale |
| --- | --- | --- |
| Virtual Machine Name | Windows-Server-DC01 | Isolated VirtualBox lab instance representing HQ Server Room infrastructure. |
| Server Hostname | DC01 | Primary Domain Controller identifier for NileTech Solutions (AST-001). |
| Operating System | Windows Server 2025 Standard Evaluation | Desktop Experience edition supporting AD DS, DNS, and GPMC (AST-014). |
| Static IPv4 Address | 192.168.10.10 | Fixed static IP required for authoritative DNS and Domain Controller stability. |
| Subnet Mask | 255.255.255.0 (/24) | Defines the internal corporate server and workstation subnet. |
| Preferred DNS Server | 127.0.0.1 (Loopback) | Points DC01 to its own AD-integrated DNS service for SRV record resolution. |
| Root Domain Name | niletech.local | Dedicated internal Active Directory forest matching NileTech Solutions. |
| NetBIOS Domain Name | NILETECH | Legacy/short domain prefix used for domain logins (e.g., NILETECH\Administrator). |
| Functional Levels | Windows Server 2025 (Forest & Domain) | Enables the latest Windows Server 2025 security and directory capabilities. |

2.2 AD DS Role Installation & Domain Promotion

Through Server Manager (Add Roles and Features Wizard), the Active Directory Domain Services (AD DS) role was installed along with the DNS Server role and Remote Server Administration Tools (Active Directory Administrative Center, Active Directory module for Windows PowerShell, and Group Policy Management). Following role installation, the server was promoted to a Domain Controller using the Active Directory Domain Services Configuration Wizard with the following parameters:

- Forest & Domain Creation: Selected Add a new forest and configured the root domain as niletech.local.

- Directory Capabilities & DSRM: Enabled Domain Name System (DNS) server and Global Catalog (GC) capabilities on DC01, and set a complex Directory Services Restore Mode (DSRM) recovery password.

- Promotion Verification: Verified that all prerequisite checks passed cleanly, completed promotion, rebooted DC01 automatically, and authenticated using the domain administrator account NILETECH\Administrator.

|  |
| --- |

Figure 1: Server Manager — Local Server properties confirming Computer name (DC01), Domain (niletech.local), Static IPv4 address (192.168.10.10), and OS version (Windows Server 2025 Standard Evaluation).

3. Active Directory Organizational Unit (OU) Architecture

In alignment with NileTech Solutions' organizational chart (Task 1, Section 1.5–1.6) and the access-separation controls recommended by Person 5 (Section 7), eight top-level Organizational Units were created directly under niletech.local inside Active Directory Users and Computers (ADUC). Seven OUs correspond directly to NileTech's seven business departments, while an eighth dedicated OU (Admin_Accounts) isolates privileged administrative accounts from standard employee accounts.

| Organizational Unit (OU) | Mapped Department / Asset | Task 1 Headcount | Security & Governance Purpose |
| --- | --- | --- | --- |
| Top_Management | Top Management (AST-022 Contracts) | 5 employees | Isolates executive accounts authorized for contracts, financial oversight, and HR records. |
| IT | IT Department (AST-001 to AST-014) | 12 employees | Contains standard daily accounts for IT staff separate from privileged admin credentials. |
| Finance | Finance Department (AST-016 ERP, AST-020 Financial Records) | 8 employees | Enforces departmental isolation for ERP System and Financial Records access. |
| HR | Human Resources (AST-021 Employee Records, AST-024 HR Management System) | 6 employees | Restricts access to confidential Employee Records and the HR Management System. |
| Sales_Marketing | Sales and Marketing (AST-017 CRM, AST-019 Customer Database) | 15 employees | Governs access to the CRM System and Customer Database on a need-to-know basis. |
| Customer_Services | Customer Service | 10 employees | Separates technical support and customer-handling staff for targeted endpoint policies. |
| Operations | Operations (AST-023 Project Management, AST-027 Source Code Repository, AST-028 Client Project Data) | 9 employees | Manages project coordination staff accessing Project Management Software. |
| Admin_Accounts | Privileged / Admin Accounts (AST-026) | 3 privileged accounts* | Dedicated administrative OU recommended by Person 5 to isolate high-privilege accounts. |

*Note: Task 1 specifies 65 total employees across the seven departments and 3 Privileged / Admin Accounts (AST-026). In this Active Directory structure, the 3 privileged accounts are represented by the built-in NILETECH\Administrator account plus two dedicated named administrative accounts (adm.karim and adm.hany) stored inside Admin_Accounts.

|  |
| --- |

Figure 2: Active Directory Users and Computers (ADUC) — Expanded niletech.local domain hierarchy showing all eight configured Organizational Units (Admin_Accounts, Customer_Services, Finance, HR, IT, Operations, Sales_Marketing, and Top_Management).

4. Security Groups & User Account Provisioning (AST-025 & AST-026)

4.1 Role-Based Global Security Groups

To enforce least-privilege, role-based access control (RBAC) across NileTech's shared resources (such as File Server department folders for AST-019 to AST-022 and AST-028, and internal applications), one Global Security Group was created inside each Organizational Unit. Grouping users by department ensures that permissions and Group Policy filters are assigned to security groups rather than individual user accounts.

4.2 Employee Accounts (AST-025) & Privileged Account Separation (AST-026)

Representative user accounts were provisioned inside every departmental OU using a consistent firstname.lastname logon naming convention, configured with individual temporary passwords that must be changed at first logon (User must change password at next logon checked); no shared or published password is used, applying the lesson of Person 4’s weak-password attack. In strict accordance with Person 5's mitigation controls for AST-001 and AST-026, dedicated administrative accounts (adm.karim and adm.hany) were provisioned inside Admin_Accounts—separate from standard employee accounts—and added to both GRP_AdminAccounts and the built-in Domain Admins group.

| Organizational Unit | Security Group (Global / Security) | Provisioned User Accounts (Display Name \| Logon Name) | Group Membership Linkage |
| --- | --- | --- | --- |
| Top_Management | GRP_TopManagement | Khaled Mansour (khaled.mansour) Nadia Adel (nadia.adel) | Members of GRP_TopManagement |
| IT | GRP_IT | Karim Nabil (karim.nabil) Hany Fathy (hany.fathy) | Members of GRP_IT (Standard IT users) |
| Finance | GRP_Finance | Omar Hassan (omar.hassan) Mona Zakaria (mona.zakaria) | Members of GRP_Finance |
| HR | GRP_HR | Sara Mahmoud (sara.mahmoud) Dina Samir (dina.samir) | Members of GRP_HR |
| Sales_Marketing | GRP_SalesMarketing | Tarek Adel (tarek.adel) Nour Ibrahim (nour.ibrahim) | Members of GRP_SalesMarketing |
| Customer_Services | GRP_CustomerService | Ahmed Salah (ahmed.salah) Mai Kamal (mai.kamal) | Members of GRP_CustomerService |
| Operations | GRP_Operations | Youssef Ali (youssef.ali) Heba Tarek (heba.tarek) | Members of GRP_Operations |
| Admin_Accounts | GRP_AdminAccounts | Admin Karim (adm.karim) Admin Hany (adm.hany) | Members of GRP_AdminAccounts & Domain Admins |

|  |
| --- |

Figure 3: Contents of the Sales_Marketing OU displaying the departmental Security Group (GRP_SalesMarketing) alongside provisioned employee user accounts (Tarek Adel and Nour Ibrahim).

|  |
| --- |

Figure 4: Properties of GRP_Finance (Members tab) confirming successful membership linkage of Finance department accounts (Mona Zakaria and Omar Hassan).

|  |
| --- |

Figure 5: Contents of the dedicated Admin_Accounts OU showing isolated administrative accounts (Admin Hany, Admin Karim) and GRP_AdminAccounts.

|  |
| --- |

Figure 6: Properties of the built-in Domain Admins group (Members tab) verifying delegation of domain administrative privileges to Admin Hany and Admin Karim (from niletech.local/Admin_Accounts) alongside Administrator.

5. Traceability to Risk Assessment & Mitigation Controls (Person 2 & Person 5)

Every structural decision implemented in Active Directory directly addresses the asset risks identified by Person 2 and the control requirements handed off in Section 7 of Person 5's report:

| Asset ID & Name | Person 2 Risk Level | Person 5 Mitigation Requirement | Person 6 Active Directory Implementation |
| --- | --- | --- | --- |
| AST-001 Domain Controller | High (Score: 6) Unauthorized Access | Restrict DC administrative logon to a dedicated admin group; separate standard users. | Deployed DC01 (niletech.local) and restricted domain administration to Admin_Accounts and Domain Admins. |
| AST-014 Windows Server | High (Score: 6) Malware / Compromise | Minimize installed server roles and configure dedicated infrastructure baseline. | Installed only required AD DS, DNS, and management tools on Windows Server 2025 (192.168.10.10). |
| AST-019 to AST-022, AST-028 Departmental Data Assets | High (Score: 6) Data Breach / Modification | Enforce department-based access separation across HR, Finance, Sales, and Top Management. | Created seven departmental OUs and corresponding Global Security Groups (GRP_Finance, GRP_HR, etc.). |
| AST-025 Employee User Accounts | Critical (Score: 9) Credential Compromise | Structure employee accounts under departmental OUs to enable GPO password and lockout enforcement. | Provisioned standardized employee accounts inside each departmental OU with zero local-admin privileges. |
| AST-026 Privileged / Admin Accounts | High (Score: 6) Privilege Escalation | Limit privileged accounts to 3 and separate admin accounts from everyday IT user accounts. | Isolated adm.karim and adm.hany in Admin_Accounts OU, separate from standard IT accounts (karim.nabil, hany.fathy). |

6. Hand-off to Group Policy & Security Testing (Person 7)

With the niletech.local domain controller operational and all Organizational Units, Security Groups, and User Accounts verified, the virtual machine state has been preserved via a VirtualBox snapshot (Person6_AD_Complete) and handed off to Person 7 for Group Policy Object (GPO) configuration and security testing.

| Environment Hand-off Summary for Person 7 • Domain Controller VM: Windows-Server-DC01 (Hostname: DC01 \| Static IP: 192.168.10.10 \| DNS: 127.0.0.1) • Active Directory Domain: niletech.local (NetBIOS: NILETECH) \| Baseline Snapshot: Person6_AD_Complete • Administrative Credentials: NILETECH\Administrator (or NILETECH\adm.karim / NILETECH\adm.hany) • Test Standard User Credentials: NILETECH\omar.hassan, NILETECH\tarek.adel, NILETECH\karim.nabil (individual temporary passwords handed over out of band; never written in documentation) |
| --- |

| Target GPO / Security Control (Person 7) | Target AD Scope (Prepared by Person 6) | Linked Risk & Attack Validation |
| --- | --- | --- |
| Strong Password Policy GPO (Min length, complexity, password history) | Default Domain Policy / Domain Root (niletech.local) | Directly mitigates AST-025 weak passwords demonstrated in Person 4's Hydra dictionary-attack simulation. |
| Account Lockout Policy GPO (Lockout threshold, duration, reset counter) | Default Domain Policy / Domain Root (niletech.local) | Stops automated online credential-guessing attacks (Person 4) after repeated failed login attempts. |
| Least-Privilege Workstation GPO (Restrict local administrator rights) | All 7 Departmental OUs (Top_Management through Operations) | Prevents standard employee accounts (AST-025) from installing malware on laptops/desktops (AST-011, AST-012). |
| Security Auditing & GPO Verification (Logon events & gpresult / rsox testing) | DC01 & Domain-Joined Client Workstations | Validates that policies apply correctly to departmental OUs while preserving Admin_Accounts operations. |

7. Assumptions and Limitations

- Representative Account Sampling: To keep the isolated lab concise and verifiable while accurately modeling NileTech Solutions' 65-employee organization, two representative user accounts were provisioned per department (14 departmental users plus 2 named administrative accounts and the built-in Administrator), rather than bulk-importing all 65 individual records.

- Isolated Lab Environment: The Domain Controller runs on Microsoft Windows Server 2025 Standard Evaluation (180-day evaluation license) inside an isolated Oracle VirtualBox network (192.168.10.10) with no external internet exposure.

- Deferred GPO Enforcement: Password complexity rules, account lockout thresholds, workstation local-administrator restrictions, and client workstation domain-joining are intentionally excluded from this stage and assigned to Person 7.

8. Conclusion

This deliverable establishes the core identity and access infrastructure for NileTech Solutions by deploying Windows Server 2025 as the authoritative Domain Controller (DC01) for the niletech.local domain. By translating the company's seven-department hierarchy from Task 1 and the least-privilege isolation controls from Person 5 into eight structured Organizational Units, role-based Global Security Groups, and separated standard and administrative user accounts, the environment is fully prepared for Person 7 to enforce and test Group Policy security controls.

# Appendix A. Completing the Full 65-Employee Model (Ready to Run)

The lab currently contains two representative fictional accounts per department (14 employees + 2 named administrators), which proves the structure but not the full 65-employee model. The accompanying PowerShell script Complete-AD-Provisioning.ps1 completes the model on DC01 in one run: it renames the Sales_Markting OU to Sales_Marketing, creates the GRP_AllEmployees and GRP_Managers groups and the Workstations/Servers computer OUs, provisions fictional accounts up to each department headcount (5/12/8/6/15/10/9 = 65) with individual temporary passwords and forced change at first logon, and creates least-privilege department shares (Finance, HR, Contracts, Sales, Operations) readable only by their own group plus Domain Admins. Take a VM snapshot before running it, hand the temporary credentials over out of band, and delete the generated credentials file afterwards.

[AFTER RUNNING THE SCRIPT: insert screenshots of the 65 accounts per OU, the renamed Sales_Marketing OU, and a denied-access test (e.g., a Sales user opening the Finance share), and update the presentation user count from representative accounts to 65.]

# Appendix B. Known Limitations and Hardening Notes

• Both named administrators are Domain Admins and the built-in Administrator remains enabled. Acceptable in an isolated lab; in production use tiered administration with least-privilege delegation, and rename/disable or vault the built-in Administrator.

• A single Domain Controller is a single point of failure; production requires a second DC and tested system-state backups. Neither exists in this lab yet.

• No workstation has been domain-joined yet, so workstation GPOs in Person 7’s stage need at least one joined client to be verified end to end.

• All user names in this report are fictional and exist only inside the isolated lab.

9. Scope Confirmation

This document covers only Person 6's deliverable: Virtual Machine preparation, static IP configuration, Active Directory Domain Services (AD DS) and DNS installation, promotion of DC01 to Domain Controller for niletech.local, creation of Organizational Units, provisioning of Security Groups and User/Admin accounts, and membership verification. It does not include company profiling or asset inventory (Person 1), risk assessment (Person 2), phishing or dictionary-attack simulations (Person 3 and Person 4), mitigation matrix authoring (Person 5), or Group Policy configuration and security testing (Person 7).

## Evidence Screenshots (original)

![Evidence 1](../evidence/original/06/01-original.png)

![Evidence 2](../evidence/original/06/02-original.png)

![Evidence 3](../evidence/original/06/03-original.png)

![Evidence 4](../evidence/original/06/04-original.png)

![Evidence 5](../evidence/original/06/05-original.png)

![Evidence 6](../evidence/original/06/06-original.png)
