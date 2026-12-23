# Cybersecurity Basics — Organization Security

![Status](https://img.shields.io/badge/status-complete-brightgreen)
![Team](https://img.shields.io/badge/team-7%20members-blue)
![Assets](https://img.shields.io/badge/assets-28%20types-orange)
![Lab](https://img.shields.io/badge/lab-isolated%20VirtualBox-red)

A seven-member university team project that secures a fictional IT services company end to end — from asset inventory and risk scoring, through practical credential attacks in an isolated lab, to a mitigation matrix, an Active Directory build, and Group Policy enforcement verified on video.

**Company:** NileTech Solutions (fictional), Cairo — 65 employees, 7 departments, 28 asset types (`AST-001`…`AST-028`).

## Project chain

```mermaid
flowchart LR
    A[1 · Inventory<br/>28 assets] --> B[2 · Risk<br/>3 Critical = 9]
    B --> C[3 · SET Phishing]
    B --> D[4 · Hydra Dictionary]
    C --> E[5 · Mitigation<br/>116 actions]
    D --> E
    E --> F[6 · Active Directory<br/>niletech.local]
    F --> G[7 · GPOs + Tests<br/>10 videos]
```

| Stage | Deliverable | Highlight |
|---|---|---|
| 1 | [Company profile + asset inventory](docs/01-company-profile-asset-inventory.md) | 28 assets in 6 categories; Microsoft 365 is the sole email platform |
| 2 | [Risk assessment](docs/02-risk-assessment.md) | Risk = Likelihood × Impact; File Server, Microsoft 365, and employee accounts score 9 (Critical) |
| 3 | [SET phishing simulation](docs/03-set-phishing-simulation.md) | Credential Harvester in a host-only lab; fictional credentials captured in plaintext |
| 4 | [Hydra dictionary attack](docs/04-hydra-dictionary-attack.md) | Weak password `123456` found in 5 s; rate limiting slowed the same attack to 33 s |
| 5 | [Mitigation strategies](docs/05-mitigation-strategies.md) | 116 actions covering all 28 assets; 7-layer defense in depth |
| 6 | [Active Directory build](docs/06-active-directory.md) | DC01, `niletech.local`, 8 OUs, department groups, separate admin accounts |
| 7 | [GPOs + security testing](docs/07-gpo-security-testing.md) | Password policy, 5-attempt/15-min lockout, user restrictions, auditing, 10 video-documented tests |

## Key results

- **Before:** a famous weak password fell in **5 seconds**; a fake login page harvested credentials on submit.
- **After:** weak passwords are rejected by policy, guessing locks the account after **5 attempts for 15 minutes**, standard users cannot open Control Panel/CMD/Registry, department folders are isolated by group, and logon/lockout events are audited.
- Every control traces back to a scored risk: asset → threat → mitigation → enforcement → test.

## Repository structure

```text
├── docs/            # Stage reports as readable Markdown (01–07)
├── reports/         # Stage reports (DOCX) + combined 71-page final documentation (PDF)
├── data/            # Asset inventory & risk workbooks as CSV
├── workbooks/       # Original workbooks (XLSX)
├── presentation/    # Final 11-slide presentation (PPTX)
├── scripts/         # Complete-AD-Provisioning.ps1
├── evidence/        # Original full screenshots, unedited, matching the recordings
├── powerbi/         # Interactive Power BI dashboard (extract ZIP, open NileTech.pbip, Refresh)
└── videos/person7/  # 10 GPO configuration & verification recordings
```

## Power BI dashboard

[`powerbi/`](powerbi/) holds an interactive two-page Power BI dashboard.
Page 1 summarizes the security posture (28 assets, 3 critical risks,
116 mitigation actions, 10 video tests) with risk/owner slicers; page 2 is
the traceability matrix linking each serious risk to its mitigation,
implementation, and verification. Extract
`powerbi/NileTech-Security-Dashboard.zip`, open `NileTech.pbip` in Power BI
Desktop, and click Refresh — the data is embedded, no external files needed.

## Scripts

[`scripts/Complete-AD-Provisioning.ps1`](scripts/Complete-AD-Provisioning.ps1) completes the lab domain model on DC01: renames the Sales OU, creates All-Employees/Managers groups and computer OUs, provisions fictional accounts up to the 65-employee department headcounts with individual temporary passwords, and creates least-privilege department shares. Run it as Domain Admin after taking a VM snapshot.

## Safety note

All practical work was performed in an isolated VirtualBox lab with fictional accounts and data only. No real systems, credentials, or users were targeted.


## Team

| Name | Student ID |
|---|---|
| Mohamed Mohsen Mohamed Rushdy Ghaly | 412400623 |
| Mohamed Hesham Hassan | 412400636 |
| Shahd Ahmed Abdelghany | 412400291 |
| Sanaa Abdelaziz El-Desawy | 412400278 |
| Ahmed Tayel Ibrahim Mohamed Abdelmoaty (Team Leader) | 412400039 |
| Mohamed Hany Ibrahim Mohamed Abdelrahman | 412400632 |
| Ahmed Sayed Nagy Mabrouk | 412400034 |


## Executive Summary

See [Executive Summary and Traceability Matrix](docs/08-executive-summary-traceability.md) for the one-page story linking every critical asset to its risk, attack, mitigation, implementation, and verification.
