# Review of the team's draft notebook and SQL (to fix before Stages 3-5)

The draft already covers a lot of later-stage work. Faculty grade each stage on its own rubric and want every decision justified, so these points need fixing.

| # | Issue | Why it matters | Fix |
|---|-------|----------------|-----|
| 1 | Data loads through Colab `files.upload()` | The notebook must run top to bottom from the repo | `pd.read_csv("../data/BankChurners.csv")` |
| 2 | No data dictionary or cleaning log | Stage 3 is 30% "cleaning rigour and justification" | One table: variable, unit, issue, action, reason |
| 3 | Duplicates and missing values checked, but not "Unknown" categories or IQR outliers | Stage 3 asks for IQR and box plots with a reason per rule | Add box plots and an IQR table (counts in `stage2_problem_objectives_plan.md`) |
| 4 | PCA is run on all 32 scaled columns including dummy variables; two components explain only 17.76% | Weak and hard to explain | Run PCA on the correlated numeric behaviour variables only; show a scree plot and loadings |
| 5 | Linear regression predicts `Total_Trans_Amt` using `Total_Trans_Ct` and `Avg_Open_To_Buy` | `Avg_Open_To_Buy` is exactly `Credit_Limit - Total_Revolving_Bal`, so coefficients are unstable; R² = 0.69 is partly mechanical | Drop `Avg_Open_To_Buy`; justify keeping or dropping `Total_Trans_Ct`; interpret coefficients, not just R² |
| 6 | Logistic regression is reported by accuracy (85.49%) | With 16% churn, accuracy misleads. Churn precision is 0.53, recall 0.82 | Report precision, recall and odds ratios; explain what 235 false alarms mean for offer cost |
| 7 | SQL file uses table `BankChurners` and 4 age bands; notebook uses `bank_customers` and 5 bands | Inconsistent results across files | Use the tables in `00_schema_split.sql` and one age-band definition everywhere |
| 8 | All SQL is single-table `GROUP BY` | Stage 5 asks for JOINs that feed the Python analysis | Rewrite on `v_customer_360` and add at least one multi-table JOIN |
| 9 | `ORDER BY Age_Group` sorts alphabetically ("30-40" before "Below 30") | Misleading output order | Order by `MIN(Customer_Age)` |
| 10 | No written interpretation next to charts | Stage 4 grades interpretation and causal care | Add a "what a manager should take away" line under each chart |
