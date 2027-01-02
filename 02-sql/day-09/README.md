# Day 09 – PayWave KPI Analysis

## Project Overview

This project focuses on Data Quality Auditing and Business KPI Analysis using MySQL for the PayWave digital payment dataset. The objective is to identify data quality issues, standardize merchant categories and analyse transaction performance using SQL.

## Dataset Information

| Details | Count |
|---|---:|
| Database | paywave |
| Dataset ID | T20 |
| Transactions | 15,361 |
| Users | 1,481 |
| Merchants | 113 |
| Refunds | 320 |
| Period | 2025 |

## Tools Used
- MySQL 8.0
- MySQL Workbench
- SQL

## Part A – Data Quality Audit

Performed the following data quality checks:

1. Identified cashback on failed transactions.
2. Checked users with NULL city values.
3. Analysed city name variations.
4. Identified merchant category spelling variations.
5. Detected potential duplicate transaction postings.
6. Standardized merchant categories using CASE WHEN.

### Merchant Category Standardization

Mapped 12 original category variants into 8 standard categories.

| Standard Category | Original Categories |
|---|---|
| Education | Education |
| Entertainment | Entertainment |
| Food & Dining | Food, Food & Dining |
| Fuel | Fuel |
| Grocery | Groceries, Grocery |
| Healthcare | Medical, Pharmacy |
| Shopping | Shopping |
| Travel | Travel, Travels |

Total merchants covered: **113**

## Part B – KPI Analysis

Analysed nine business KPIs using SQL.

| No. | KPI Analysis |
|---|---|
| 1 | Transaction Status Mix |
| 2 | GMV and Average Ticket by Transaction Type |
| 3 | Monthly GMV and Monthly Active Users |
| 4 | GMV by Standardized Merchant Category |
| 5 | Users by KYC Level and Device OS; Average Age |
| 6 | Weekly Failure Rate by Bank Partner |
| 7 | Cashback Paid by Campaign |
| 8 | Monthly User Signups by Signup Campaign |
| 9 | Cashback as a Percentage of Successful GMV |

## Business Insights

1. Transaction status analysis helps evaluate payment success and failure performance.
2. GMV analysis identifies transaction types contributing the highest payment value.
3. Monthly analysis helps track business growth and active users.
4. Merchant category analysis identifies high-performing business categories.
5. KYC and device analysis helps understand customer profiles.
6. Weekly failure analysis identifies bank-related payment issues.
7. Cashback analysis helps monitor campaign spending.
8. Signup analysis helps understand customer acquisition trends.
9. Cashback-to-GMV analysis helps evaluate promotional spending.

## Business Rule Applied

As specified in BRL-01, only transactions with `Success` status are considered for GMV, successful payment counts, active users and cashback calculations.

## Files Submitted

- `dq_audit.sql` – Data quality audit queries.
- `kpis.sql` – Business KPI analysis queries.
- `README.md` – Project documentation and business insights.

## Learning Outcomes

- Practised SQL aggregate functions: SUM, COUNT and AVG.
- Applied GROUP BY and HAVING.
- Used CASE WHEN for category standardization.
- Practised JOINs and subqueries.
- Used date functions for monthly and weekly analysis.
- Applied COALESCE and NULLIF.
- Developed SQL-based business analysis skills.

## Conclusion

This project provided practical experience in data quality auditing and business KPI analysis using MySQL. It improved my ability to analyse transaction performance, customer activity, merchant categories and campaign effectiveness.
