# NileTech Power BI Dashboard

An interactive two-page Power BI dashboard summarizing the NileTech Solutions
Organization Security project: 28 assets, 3 critical risks (score 9),
116 mitigation actions, and 10 video-documented verification tests.

## How to open

1. Extract `NileTech-Security-Dashboard.zip` first — do not open it from
   inside the ZIP.
2. Open `NileTech-Security-Dashboard/NileTech.pbip` in Power BI Desktop.
3. Click **Refresh** on the Home ribbon so the embedded data loads.
4. Leave all slicers unselected to see all 28 assets. Use the eraser icon
   on a slicer to clear a selection.

The data is embedded in the semantic model, so no external files or
connections are needed.

## Page 1 — Security Dashboard

Answers: *What is the company's security posture?*

- KPI cards: Total Assets (28), Critical-Risk Assets (3, risk score 9),
  High-Risk Assets (17), Mitigation Actions (116), Departments (7),
  Video Tests (10).
- **Assets by Risk Level** donut: 3 Critical, 17 High, 7 Medium, 1 Low.
- **Assets by Owner** columns: asset responsibility per department
  (IT carries the largest share — servers, network, and accounts).
- **Risk Level** and **Owner** slicers filter the whole page.
- **All Assets by Risk** table: every asset with its ID, owner, threat,
  risk score, and risk level.

Note: the cards count assets by **risk level** (Likelihood × Impact).
That is different from asset **criticality** in the Stage 2 report, where
11 assets are classified Critical by importance if harmed.

## Page 2 — Traceability Matrix

Answers: *For each serious risk, what did we do, and how did we verify it?*

Each row traces one asset through: Asset → Risk → Threat → Mitigation →
Implementation → Verification, with a Risk slicer to filter the matrix.
For example, employee accounts (Critical, 9) were attacked by phishing
and weak-password guessing, mitigated by password policy, account lockout
and MFA, implemented through Active Directory and Group Policy, and
verified by the recorded lockout test.
