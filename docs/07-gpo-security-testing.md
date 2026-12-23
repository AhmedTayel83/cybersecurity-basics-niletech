NileTech Solutions

Cybersecurity Basics Project — Option 1: Organization Security

Active Directory Security Policies, Access Control & Verification

Person 7 Deliverable — Group Policy Enforcement and Security Testing

Building on: Person 1 asset inventory (28 assets) • Person 2 risk assessment • Person 3 SET phishing • Person 4 Hydra dictionary attack • Person 5 mitigation matrix (116 actions) • Person 6 domain niletech.local (DC01, 192.168.10.10, 8 OUs).

# 1. Purpose and Scope

Person 7 enforces and verifies the identity controls Person 5 specified and Person 6 prepared: password and lockout policy, least-privilege local administration, standard-user restrictions, departmental folder isolation, and security auditing — each tested on a domain-joined Windows client in the isolated VirtualBox lab. This stage closes the project chain: the weak password Person 4 guessed in 5 seconds (AST-025 Employee User Accounts, Critical risk 3×3=9) is now rejected by policy, repeated guessing locks the account, and every attempt is logged.

# 2. Policies Implemented

| GPO | Settings enforced | Protects |
| --- | --- | --- |
| Domain-Password-Policy | Minimum length 8 + complexity enabled; history 5; maximum age 90 days; minimum age 1 day; reversible encryption disabled. Lockout: threshold 5 invalid attempts, duration 15 minutes, reset counter 15 minutes. | AST-025 Employee User Accounts (Critical), AST-026 Admin Accounts |
| NT-LeastPrivilege | Built-in local Administrators group updated to delete unauthorized members and retain only NILETECH\Domain Admins. | AST-011/AST-012 endpoints, AST-026 |
| NT-User-Restrictions | Prohibit access to Control Panel and PC settings; prevent access to the command prompt; prevent access to registry editing tools — all Enabled. | AST-011/AST-012 endpoints |
| NT-Security-Auditing | Advanced audit: Credential Validation (Success+Failure), Logon (Success+Failure), Account Lockout (Failure), User Account Management (Success+Failure). | AST-001 Domain Controller, AST-025/AST-026 |
| Department shares (NTFS + SMB) | Department folders on DC01 (192.168.10.10) — Finance, HR, Sales_Marketing, Customer_Service, Operation, Top_Management — each accessible only to its department group. | AST-019 to AST-022, AST-028 departmental data |

Verification required: Scope note: password and lockout settings for domain accounts take effect from the policy linked at the domain root (Default Domain Policy) or a Password Settings Object; the team must confirm and screenshot the Domain-Password-Policy link at the niletech.local root in GPMC before final submission. NT-LeastPrivilege must target workstation computer accounts, not the Domain Controller itself.

# 3. Configuration Evidence

![Evidence](../evidence/original/07/01-original.png)

Figure 1: NT-LeastPrivilege — Administrators (built-in) preference item, Action: Update.

![Evidence](../evidence/original/07/04-original.png)

Figure 2: NT-User-Restrictions — Control Panel access prohibited (Enabled).

![Evidence](../evidence/original/07/05-original.png)

Figure 3: NT-User-Restrictions — command prompt and registry editing prevented (Enabled).

![Evidence](../evidence/original/07/09-original.png)

Figure 4: Password Policy — history 5, max age 90 days, min age 1 day, minimum length 8, complexity enabled.

![Evidence](../evidence/original/07/10-original.png)

Figure 5: Account Lockout Policy — 15-minute duration, 5 invalid attempts, 15-minute reset counter.

![Evidence](../evidence/original/07/06-original.png)

Figure 6: NT-Security-Auditing — Credential Validation audited for Success and Failure.

# 4. Verification Tests and Results

| # | Test | Expected result | Evidence | Result |
| --- | --- | --- | --- | --- |
| T1 | Client connectivity and domain logon | Client reaches DC01 (192.168.10.10), resolves niletech.local, domain user logs on | Video 01 | Pass |
| T2 | Weak password rejected | Password not meeting length/complexity/history is refused by AD | Video 02 | Pass |
| T3 | Account lockout | Account locks after 5 consecutive failed logons for 15 minutes | Video 03 | Pass |
| T4 | Control Panel / CMD restriction | Standard user cannot open Control Panel or command prompt | Video 04 | Pass |
| T5 | Registry restriction | Registry editor blocked with restriction message | Video 05 | Pass |
| T6 | Least-privilege administration | Standard user has no local admin rights; only Domain Admins retained | Video 06 | Pass |
| T7 | Department share setup | Department folders shared with group-only permissions | Video 07 | Pass |
| T8 | Department folder isolation | User opens own department folder; other departments denied | Video 08 | Pass |
| T9 | Audit events recorded | Logon failures/lockouts visible in Event Viewer Security log | Video 09 | Pass |
| T10 | Audit policy configuration | Advanced audit subcategories configured as designed | Video 10 | Pass |

![Evidence](../evidence/original/07/11-video-password-rejected.png)

Figure 7: Weak-password creation rejected by Active Directory policy (from Video 02).

![Evidence](../evidence/original/07/12-video-registry-blocked.png)

Figure 8: Registry editor blocked for the standard user (from Video 05).

![Evidence](../evidence/original/07/13-video-department-shares.png)

Figure 9: Department shares visible from the client at 192.168.10.10 (from Video 08).

# 5. Traceability to Risks and Mitigations

| Asset / risk | Attack or threat | Person 5 mitigation | Person 7 enforcement |
| --- | --- | --- | --- |
| AST-025 Employee User Accounts — Critical 9 | Weak-password dictionary attack (Person 4: 123456 in 5 s) | Strong password policy + account lockout + MFA | Password policy (8+complexity, history 5) and lockout (5/15 min) enforced and tested; MFA remains a production recommendation |
| AST-015 Microsoft 365 — Critical 9 | SET credential harvesting (Person 3) | MFA, email filtering, awareness training | Account lockout and auditing limit and expose credential misuse; MFA/filtering are cloud-side controls outside AD GPO scope |
| AST-026 Admin Accounts — High 6 | Privilege escalation / credential theft | Separate admin accounts, least privilege | Local Administrators restricted to Domain Admins; admin activity audited |
| AST-019–AST-022, AST-028 data — High 6 | Unauthorized departmental data access | Department-based access separation | Department shares isolated by group permissions and access-tested |
| AST-011/AST-012 endpoints — High/Medium | Malware via user tampering | Least privilege, endpoint hardening | Control Panel/CMD/Registry restrictions for standard users |

# 6. Video Evidence Index

Ten screen recordings document configuration and tests. Upload them to Drive and insert the link below before submission; keep the renamed files in the evidence package.

| File | Content |
| --- | --- |
| 01-client-connectivity.webm | Ping/NSLookup to DC01 and domain client connectivity |
| 02-password-policy-test.webm | Weak password rejected by policy |
| 03-account-lockout-test.webm | Failed logons and account lockout |
| 04-cmd-control-panel-restriction.webm | CMD / Control Panel restriction on client |
| 05-registry-restriction.webm | Registry editor blocked |
| 06-least-privilege-admin.webm | Least-privilege administration check |
| 07-department-shares-setup.webm | Department share permissions setup |
| 08-department-shares-access.webm | Department folder access from client |
| 09-audit-event-viewer.webm | Security events in Event Viewer |
| 10-audit-policy-configuration.webm | Advanced audit policy configuration |

Practical evidence: https://github.com/AhmedTayel83/cybersecurity-basics-niletech/tree/main/videos/person7 and original screenshots under evidence/original/

# 7. Assumptions and Limitations

- Minimum password length is 8 with complexity; raising it to 12+ and adding a stricter admin Password Settings Object are recommended production hardening, not yet implemented.

- Workstation hardening GPOs (idle screen lock, USB storage block, AutoRun disablement, host firewall) were specified by Person 5 but are not part of the implemented set documented here.

- MFA, email filtering, and phishing training (AST-015 controls) are cloud/administrative controls outside this GPO stage.

- Single Domain Controller lab; no second DC, backup/restore test, or production rollout is claimed.

- All accounts and data are fictional and confined to the isolated lab.

# 8. Conclusion

Person 7 completes the NileTech security chain: assets inventoried, risks scored, credential attacks proven in the lab, mitigations specified for all 28 assets, the domain built, and now the identity policies enforced and tested — weak passwords rejected, guessing locked out after 5 attempts, standard users restricted, department data isolated, and security events audited. What Person 4 broke in 5 seconds no longer works, and attempting it leaves evidence.

# 9. Scope Confirmation

This document covers only Person 7’s deliverable: Group Policy configuration, password and lockout enforcement, least-privilege and user restrictions, departmental share permissions, security auditing, and verification testing with video evidence. It does not repeat asset inventory, risk assessment, attack simulations, the mitigation matrix, or domain construction from earlier stages.
