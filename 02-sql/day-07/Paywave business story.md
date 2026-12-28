# PayWave Digital Payments – Business Story

## 1. Introduction

PayWave Digital Payments Pvt. Ltd. is a digital wallet service operating in the Coimbatore region of Tamil Nadu. The regional service was launched in 2024.

PayWave allows users to make payments to merchants through QR codes, transfer money to friends, pay bills and recharge mobile phones.

In 2025, the Coimbatore region handled payments for approximately 113 merchants and more than 1,000 users.

## 2. Business Background

PayWave works with five partner banks:

1. Kaveri
2. Deccan
3. Coastal
4. Sahyadri
5. Vindhya

These banks process the money movement behind each payment.

The company earns revenue through the Merchant Discount Rate (MDR) charged on merchant payments. It also uses cashback campaigns to attract new users and retain existing customers.

In 2025, PayWave conducted five campaigns, including the FIRST100 Welcome Bonus campaign in September 2025.

## 3. Current Business Problems

Previously, the operations team collected daily CSV reports and analysed them using Excel.

Refund information was maintained separately by the support team, and campaign performance was mainly measured using user sign-up counts.

This created several business problems:

- No weekly report to monitor payment failure rates by partner bank.
- Merchant refund abuse was identified late.
- Campaign performance was measured using sign-ups rather than user retention.
- Duplicate payment postings affected transaction accuracy.
- Inconsistent master data affected GMV and cashback calculations.

## 4. Business Objectives

PayWave wants to use MySQL and SQL queries to:

- Create and load the PayWave database.
- Identify and analyse data quality issues.
- Calculate important payment performance indicators.
- Measure merchant performance and refund activities.
- Monitor partner bank payment reliability.
- Evaluate campaign performance and user retention.
- Answer the seven important business questions.
- Create reusable reporting views.

## 5. Database Understanding

The PayWave database contains five main tables:

1. **merchants** – Stores merchant details, categories, city and MDR percentage.
2. **campaigns** – Stores campaign names, dates, cashback percentage and audience.
3. **users** – Stores registered user details, city, sign-up date and campaign information.
4. **transactions** – Stores payment attempts, transaction amounts, status, bank partner and cashback details.
5. **refunds** – Stores refund details, original transaction ID, refund amount, refund date and reason.

These tables help analyse payment activities and understand relationships between users, merchants, campaigns, transactions and refunds.

## 6. Key Business Questions

PayWave management wants answers to the following questions:

**Q1. Merchant Refund Analysis**

Which merchant has generated an unusual number of refunds, when did the issue begin, and what is its refund rate and total refunded value?

**Q2. Partner Bank Reliability**

Which partner bank experienced an increase in failed payments, during which week, and how much higher was its failure rate than normal?

**Q3. Campaign Retention Analysis**

Are users acquired through the FIRST100 Welcome Bonus campaign still active 31–60 days after joining compared with other users? What was the cashback cost per retained user?

**Q4. Merchant and Category Performance**

Which merchant categories and merchants generate the highest GMV and MDR revenue?

**Q5. Monthly Business Growth**

How did monthly active users and GMV change throughout 2025?

**Q6. Campaign Performance**

How much cashback did each campaign cost compared with the GMV generated?

**Q7. Data Quality Analysis**

What data quality issues exist in the database, and how many records are affected by each issue?

## 7. Expected Business Benefits

By using SQL for payment data analysis, PayWave can:

- Improve payment monitoring.
- Identify unusual merchant refund activities.
- Monitor partner bank reliability.
- Understand campaign effectiveness.
- Measure customer retention.
- Improve data accuracy.
- Support better business decisions using reliable reports.

## 8. Conclusion

The PayWave project focuses on analysing digital payment transactions in the Coimbatore region using MySQL.

By creating a structured database and performing SQL analysis, the company can understand payment performance, merchant risks, campaign results and data quality issues.

This analysis will help PayWave improve operational reliability, identify business risks, evaluate marketing campaigns and make better data-driven decisions.

**Status:** PayWave business understanding documentation.
