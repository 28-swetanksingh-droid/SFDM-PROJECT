# Stage 2: Problem, Objectives, Dataset and Analysis Plan (DRAFT)

**Team:** `<TeamName>`  |  **Domain:** Marketing (Banking)  |  **Due:** Session 8

## 1. Problem statement
RBL Bank's Client Insights team lists customer retention and churn as a key marketing problem. A credit-card customer who goes quiet usually leaves without warning, and retention offers are costly. The marketing team needs to know **which behaviours separate customers who leave from those who stay, and which current customers should receive a retention offer first.**

*To be confirmed in the follow-up call with the professional (Section 6).*

## 2. Objectives, techniques and the decision each informs
| # | Objective (measurable) | Technique | Decision it informs |
|---|------------------------|-----------|---------------------|
| 1 | Measure the baseline churn rate and find which segments (age band, income band, card tier, tenure) churn above the average | SQL aggregation and joins; EDA; bar charts | Which segments the retention budget should look at first |
| 2 | Find which behaviours (transaction count, inactivity, contacts, products held, utilisation) differ most between churned and retained customers | Summary statistics by group; box/violin plots; correlation matrix and heat map | Which early-warning signals marketing should monitor |
| 3 | Estimate how much each behaviour changes the odds of churn when the others are held constant | Logistic regression (churn = 1); interpret coefficients as odds ratios; report precision/recall | Which levers matter once other factors are controlled |
| 4 | Reduce the overlapping spend and credit variables to one or two engagement dimensions | PCA on the correlated numeric behaviour variables only | A simple engagement score marketing can track |
| 5 | Size the at-risk group and list it using a transparent rule or score | SQL query on the joined customer view | How many customers get an offer, and what it costs |

*Faculty check at Stage 2: the course names "regression/PCA". Logistic regression is a regression for a yes/no outcome. If faculty prefer linear regression, Objective 3 switches to explaining total transaction amount (as in the team's draft notebook), with the exclusions in Section 4.*

## 3. Dataset and feasibility
- **Candidate:** Kaggle "Credit Card Customers", file `BankChurners.csv`.
- **Proprietary data:** formally requested from RBL on `<date>` (draft in `evidence/`); not shareable, which does not reduce marks if documented.

| Guideline in the brief | This dataset (checked in Python) |
|------------------------|----------------------------------|
| About 1,000+ records | 10,127 customers (met) |
| About 8+ numeric variables | 14 numeric variables after dropping the ID and two leaked columns (met) |
| Related tables for SQL | One table; split into `customers`, `accounts`, `activity`, `income_band`, `card_tier` in `sql/00_schema_split.sql`. Row counts verified equal (10,127) after the joins (met, by design) |
| Real data-quality issues | **Only partly met.** No missing values, no duplicates. Issues present: 1,519 "Unknown" education, 1,112 "Unknown" income, 749 "Unknown" marital status; IQR outliers (984 in credit limit, 896 in transaction amount, 396 in Q4/Q1 amount change); two leaked classifier columns; `Avg_Open_To_Buy` equals `Credit_Limit - Total_Revolving_Bal` exactly |

**Limits to state openly:** the data is one bank's snapshot from another market and period, so exact rates will not transfer to RBL. Churn is only 16% of customers, so accuracy alone is misleading.

## 4. Data decisions already taken
- Drop `CLIENTNUM` (identifier) and the two `Naive_Bayes_Classifier_*` columns. They are model outputs that correlate almost perfectly (about +1.0 and -1.0) with the churn label, so using them would be cheating.
- Drop or exclude `Avg_Open_To_Buy` from regression and PCA, because it is an exact arithmetic combination of two other columns.
- Keep "Unknown" as its own category at first and report results with and without it.
- Outliers: inspect with IQR and box plots; keep them unless shown to be errors (high credit limits are plausible).

## 5. First look at the data (verified, to be re-run in Stage 3)
- Churn rate: 1,627 of 10,127 customers (16.07%).
- Transaction count: churned customers average 44.9 transactions against 68.7 for retained ones (the strongest single correlation with churn, r = -0.37).
- Contacts with the bank: churned customers average 2.97 against 2.36 (r = +0.20).
- Products held: churn is 25-28% for customers with 1-2 products and falls as products rise.

These are descriptive patterns. They do not show that any one behaviour causes churn.

## 6. Questions for the professional and faculty
1. Is this Kaggle dataset a reasonable proxy for the RBL credit-card portfolio? (vetting)
2. Which churn definition does RBL use, and how early would a warning need to arrive to be useful?
3. What is a realistic retention-offer budget or cost per customer? (shapes Objective 5)
4. Faculty: is logistic regression acceptable as the regression technique?

## 7. Roles (to fill in)
| Member | Stage 2 task |
|--------|--------------|
| `<name>` | Follow-up call and data request |
| `<name>` | Dataset vetting message |
| `<name>` | SQL schema and checks |
| `<name>` | Analysis plan |
| `<name>` | Slides |
| `<name>` | Repo and evidence |

## AI-use note (Stage 2)
AI was used to draft this plan, run the dataset checks and cross-check the SQL table split against row counts. The team must confirm the objectives with the professional and check every figure in Section 5 by re-running the notebook.
