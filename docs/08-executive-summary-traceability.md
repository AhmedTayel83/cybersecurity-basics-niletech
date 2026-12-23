# Executive Summary and Traceability Matrix

## Executive Summary

NileTech Solutions is a 65-employee IT services company in Cairo with seven departments. The team inventoried **28 asset types**, assessed risk as **Likelihood × Impact**, and found three Critical assets scoring **9/9**: the File Server, Microsoft 365, and Employee User Accounts.

Two isolated-lab attacks proved the credential risk: a SET credential-harvesting page captured fictional credentials immediately, and Hydra recovered the weak password `123456` in **5 seconds**. Connection rate limiting slowed Hydra to **33 seconds** but did not stop it, proving that slowing an attacker is not a complete defense.

The response was a **116-action mitigation plan** covering all 28 assets, followed by an Active Directory implementation for `niletech.local` and Group Policy enforcement verified in **10 video-documented tests**: password complexity and history, account lockout after 5 failures for 15 minutes, restricted standard users, department share isolation, least-privilege administration, and security auditing.

## Traceability Matrix

| Asset | Risk | Attack / Threat | Mitigation | Implementation | Verification |
|---|---|---|---|---|---|
| AST-002 File Server | Critical 9 | Ransomware | Offline/immutable backups, least privilege, restore testing | Department shares and group permissions | Share access tests |
| AST-015 Microsoft 365 | Critical 9 | Phishing / account compromise | MFA, email filtering, SPF/DKIM/DMARC, awareness training | Identity controls handed to AD stage | SET simulation evidence |
| AST-025 Employee User Accounts | Critical 9 | Phishing and weak passwords | Strong password policy, lockout, MFA, monitoring | AD users, groups, password and lockout GPOs | Weak password rejected; lockout test |
| AST-026 Privileged/Admin Accounts | High | Privilege abuse / credential theft | Separate admin accounts, least privilege, auditing | Admin_Accounts OU and Domain Admins restriction | Least-privilege test |
| AST-027 Source Code Repository | High | Unauthorized access / code theft | MFA, protected branches, reviews, secret scanning | Operations ownership and access control plan | Mitigation matrix |
| AST-028 Client Project Data | High | Unauthorized access / data leakage | Per-project permissions, encryption, export logging, backups | Operations shares and group isolation | Department share tests |

## Before and After

| Before | After |
|---|---|
| Weak password recovered in 5 seconds | Weak passwords rejected by policy |
| Unlimited guessing attempts | Account locked after 5 failures for 15 minutes |
| Fake sign-in page captured credentials instantly | Users trained to verify domain/HTTPS; MFA and filtering planned |
| Broad user access | Department-only folders and least-privilege groups |
| Standard users could open system tools | Control Panel, CMD, and Registry blocked |
| Little visibility | Logon, lockout, and account-management auditing enabled |
