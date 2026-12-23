# NileTech Power BI Dashboard — Build Guide (5 minutes)

The previous generated .pbix did not open in Power BI Desktop and was removed. Build it natively in Desktop so the file is guaranteed valid:

1. Home > Get data > Text/CSV > load the risk assessment CSV and traceability-matrix.csv from the data folder.
2. View > Themes > Browse for themes > select NileTech-Vibrant-Theme.json in this folder.
3. Add measures: Total Assets = COUNTROWS(Risk); Critical Assets = CALCULATE(COUNTROWS(Risk), Risk[RiskLevel] = "Critical"); High Assets = CALCULATE(COUNTROWS(Risk), Risk[RiskLevel] = "High"); Mitigation Actions = 116.
4. Page 1 Security Dashboard: 6 Cards, Donut (RiskLevel), Clustered Column (Owner), Slicers (RiskLevel, Owner), Table (AssetID, Asset, Threat, RiskScore, RiskLevel).
5. Page 2 Traceability Matrix: Table with all Traceability columns + Risk slicer.
6. File > Save as > NileTech-Security-Dashboard.pbix, then upload it to this folder.
