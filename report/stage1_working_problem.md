# Stage 1: Industry Outreach and Working Problem

**Team:** `<TeamName>`  |  **Domain:** Marketing (Banking)  |  **Status:** working idea, expected to change

## 1. Industry outreach
- **Professional:** Swagato Bag, Data Scientist, Client Insights, RBL Bank.
- **Mode:** Email, sent 30 Oct by Kanishka Garg, with Dr. Wajid Ali (faculty) in copy. Asked for 5-6 marketing problems RBL Bank faces.
- **Reply:** Received 5 Nov. He listed five problems: acquisition and channel effectiveness, segmentation and targeting, cross-sell/upsell, retention and churn, digital engagement. He noted that any work on real bank data needs internal approval and privacy safeguards.
- **Evidence:** `evidence/01_rbl_outreach_and_reply.pdf`

## 2. Working problem idea
> Which customer behaviours signal that a credit-card customer is likely to leave the bank, and how can the marketing team direct retention offers to the customers most at risk, before they leave?

This is problem 4 in the professional's list ("Customer Retention and Churn Prediction").

## 3. Why data analytics is relevant
- Retention offers cost money, so a marketing team cannot give them to everyone. It needs to know who is slipping away and why.
- The signals are in behaviour data (spending, inactivity, contacts with the bank, products held), which a manager cannot judge by eye across thousands of customers.
- Python and SQL can size the problem, separate real drivers from noise, and rank customers by risk.

## 4. Data the problem needs
- One row per customer with a churn outcome (left or stayed).
- Behaviour over the last 12 months: transaction count and amount, months inactive, contacts with the bank, revolving balance, utilisation.
- Profile and relationship: age, income band, card type, tenure, number of products held.
- RBL data cannot be shared, so the plan is a public Kaggle credit-card churn dataset (10,127 customers), vetted by the professional as a reasonable proxy.

## 5. Next steps before Stage 2
1. Reply to the professional: thank him, ask a short follow-up call, and formally request data (draft in `evidence/02_data_request_and_vetting_drafts.md`).
2. Ask him to confirm the Kaggle dataset is a reasonable proxy.
3. Sharpen the problem into measurable objectives.

## AI-use note (Stage 1)
AI was used to organise this write-up from the email evidence. The problem choice, the professional's reply and the data needs come from the team's own outreach.
