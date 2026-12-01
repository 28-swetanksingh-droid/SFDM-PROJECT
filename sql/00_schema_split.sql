-- 00_schema_split.sql  (SQLite)
-- Splits the single Kaggle table into related tables so JOINs are meaningful.
-- Source: raw_bankchurners (loaded by scripts/build_database.py).
-- The two Naive_Bayes_Classifier_* columns are NOT carried over: they are
-- pre-computed model outputs on the attrition label (target leakage).

DROP TABLE IF EXISTS activity;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS income_band;
DROP TABLE IF EXISTS card_tier;

-- Lookup: ordered income bands (the ordering is a team assumption, documented)
CREATE TABLE income_band (
    income_category TEXT PRIMARY KEY,
    band_rank       INTEGER            -- 0 = Unknown, 1 = lowest ... 5 = highest
);
INSERT INTO income_band VALUES
 ('Unknown',0),('Less than $40K',1),('$40K - $60K',2),
 ('$60K - $80K',3),('$80K - $120K',4),('$120K +',5);

-- Lookup: card tiers (Blue < Silver < Gold < Platinum)
CREATE TABLE card_tier (
    card_category TEXT PRIMARY KEY,
    tier_rank     INTEGER
);
INSERT INTO card_tier VALUES ('Blue',1),('Silver',2),('Gold',3),('Platinum',4);

-- Who the customer is
CREATE TABLE customers (
    client_id        INTEGER PRIMARY KEY,
    customer_age     INTEGER,
    gender           TEXT,
    dependent_count  INTEGER,
    education_level  TEXT,
    marital_status   TEXT,
    income_category  TEXT REFERENCES income_band(income_category)
);
INSERT INTO customers
SELECT CLIENTNUM, Customer_Age, Gender, Dependent_count,
       Education_Level, Marital_Status, Income_Category
FROM raw_bankchurners;

-- The relationship with the bank + the outcome
CREATE TABLE accounts (
    client_id                 INTEGER PRIMARY KEY REFERENCES customers(client_id),
    attrition_flag            TEXT,
    card_category             TEXT REFERENCES card_tier(card_category),
    months_on_book            INTEGER,
    total_relationship_count  INTEGER,
    credit_limit              REAL
);
INSERT INTO accounts
SELECT CLIENTNUM, Attrition_Flag, Card_Category, Months_on_book,
       Total_Relationship_Count, Credit_Limit
FROM raw_bankchurners;

-- Behaviour in the last 12 months
CREATE TABLE activity (
    client_id              INTEGER PRIMARY KEY REFERENCES customers(client_id),
    months_inactive_12_mon INTEGER,
    contacts_count_12_mon  INTEGER,
    total_revolving_bal    INTEGER,
    avg_open_to_buy        REAL,
    total_amt_chng_q4_q1   REAL,
    total_trans_amt        INTEGER,
    total_trans_ct         INTEGER,
    total_ct_chng_q4_q1    REAL,
    avg_utilization_ratio  REAL
);
INSERT INTO activity
SELECT CLIENTNUM, Months_Inactive_12_mon, Contacts_Count_12_mon,
       Total_Revolving_Bal, Avg_Open_To_Buy, Total_Amt_Chng_Q4_Q1,
       Total_Trans_Amt, Total_Trans_Ct, Total_Ct_Chng_Q4_Q1,
       Avg_Utilization_Ratio
FROM raw_bankchurners;

-- Analysis view: one row per customer (used by the Python notebooks)
DROP VIEW IF EXISTS v_customer_360;
CREATE VIEW v_customer_360 AS
SELECT c.client_id, a.attrition_flag,
       CASE WHEN a.attrition_flag = 'Attrited Customer' THEN 1 ELSE 0 END AS churned,
       c.customer_age, c.gender, c.dependent_count, c.education_level,
       c.marital_status, c.income_category, ib.band_rank AS income_rank,
       a.card_category, ct.tier_rank AS card_rank,
       a.months_on_book, a.total_relationship_count, a.credit_limit,
       x.months_inactive_12_mon, x.contacts_count_12_mon, x.total_revolving_bal,
       x.avg_open_to_buy, x.total_amt_chng_q4_q1, x.total_trans_amt,
       x.total_trans_ct, x.total_ct_chng_q4_q1, x.avg_utilization_ratio
FROM customers c
JOIN accounts a      ON a.client_id = c.client_id
JOIN activity x      ON x.client_id = c.client_id
JOIN income_band ib  ON ib.income_category = c.income_category
JOIN card_tier ct    ON ct.card_category = a.card_category;
