# Major Capstone of Data Analytics using Python (DAP)

**Team:** `<TeamName>`  |  **Coordinator:** `<name>`  |  **Course:** DAP, FIIB PGDM

| # | Member | Roll No. |
|---|--------|----------|
| 1 | Swetank Singh | 32 |
| 2 | `<name>` | `<roll>` |
| 3 | `<name>` | `<roll>` |
| 4 | `<name>` | `<roll>` |
| 5 | `<name>` | `<roll>` |
| 6 | `<name>` | `<roll>` |

## Problem (working version)
**Domain:** Marketing (banking, credit cards)

Which customer behaviours signal that a credit-card customer is likely to leave, and how can a bank's marketing team aim retention offers at the right customers before they go?

Industry anchor: RBL Bank, Client Insights (Data Scientist). Suggested topic #4, "Customer Retention and Churn Prediction". Evidence is in `evidence/`.

## Dataset
Kaggle *Credit Card Customers* (`BankChurners.csv`): 10,127 customers, 14 numeric variables, about 16% attrited. Public and anonymised, used as a proxy because RBL data cannot be shared. Vetting by the industry professional is pending (see `evidence/`).

## Repository layout
```
data/        BankChurners.csv (raw, never edited); bankchurners.db is built by script
notebooks/   Python notebooks, one per stage
sql/         00_schema_split.sql (related tables), analysis queries
scripts/     build_database.py (CSV -> SQLite, with row-count checks)
report/      stage write-ups, draft and final report, AI-use log
evidence/   outreach emails, data request, dataset vetting, screenshots
```

## Reproduce
```
pip install pandas numpy matplotlib seaborn scikit-learn
python scripts/build_database.py
```

## Stage tracker
| Stage | Marks | Due | Status |
|-------|-------|-----|--------|
| 1 Industry outreach and working problem | 3 | Session 5 (confirm: brief says 5, cover note says 8) | Draft in `report/stage1_working_problem.md` |
| 2 Problem, objectives, dataset, plan | 6 | Session 8 | Draft in `report/stage2_problem_objectives_plan.md` |
| 3 Cleaning, summary stats, EDA | 5 | Session 11 | Not started (draft notebook exists) |
| 4 Visualization, descriptive stats, correlation | 5 | Session 14 | Not started |
| 5 Regression/PCA with SQL, draft report | 6 | Session 18 | Not started |
| Final presentation, defence, peer review | 25 | Sessions 19-20 | Not started |

## Rules we follow
- Commit after every stage; every member commits.
- Every AI-suggested query, code block or interpretation is checked against real output and logged in `report/ai_use_log.md`.
- Correlation is never written up as causation.
