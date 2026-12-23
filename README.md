# Cybersecurity Basics — Organization Security (NileTech Solutions)

A 7-member university team project securing a fictional IT services company end to end: asset inventory → risk assessment → practical attacks in an isolated lab → mitigation matrix → Active Directory → Group Policy enforcement and verification.

**Company:** NileTech Solutions, Cairo — 65 employees, 7 departments, 28 asset types (AST-001…AST-028).

## Project chain

| Stage | Deliverable | Highlight |
|---|---|---|
| Person 1 | Company profile + asset inventory | 28 assets in 6 categories; Microsoft 365 is the sole email platform |
| Person 2 | Mapping, criticality, threats, risk | Risk = Likelihood × Impact; 3 Critical risks scoring 9 |
| Person 3 | SET phishing simulation | Credential Harvester in a host-only lab; fictional credentials captured |
| Person 4 | Hydra dictionary attack | Weak password `123456` found in 5 s; rate limiting slowed it to 33 s |
| Person 5 | Mitigation strategies | 116 actions covering all 28 assets, defense in depth (7 layers) |
| Person 6 | Active Directory build | DC01, `niletech.local`, 8 OUs, department groups, separate admin accounts |
| Person 7 | GPOs + security testing | Password policy, 5-attempt/15-min lockout, user restrictions, auditing, 10 video-documented tests |

## Repository layout

- `reports/` — the seven stage reports (DOCX)
- `workbooks/` — asset inventory and risk assessment workbooks (XLSX)
- `presentation/` — final 11-slide presentation (PPTX)
- `scripts/` — `Complete-AD-Provisioning.ps1`, ready-to-run script to complete the 65-user model and department shares on DC01
- `videos/person7/` — 10 screen recordings of GPO configuration and verification tests

## Safety note

All practical work was performed in an isolated VirtualBox lab with fictional accounts and data only. No real systems, credentials, or users were targeted.
