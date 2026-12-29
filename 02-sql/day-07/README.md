# PayWave Digital Payments – Coimbatore Region

## 1. Project Overview

This project focuses on SQL-based analysis of PayWave Digital Payments Pvt. Ltd. for the Coimbatore region.

The objective is to analyse digital payment transactions, customer behaviour, merchant performance, cashback campaigns and refund activities using MySQL.

## 2. Business Objectives

- Analyse successful, failed and pending transactions.
- Calculate Gross Merchandise Value (GMV).
- Identify active users and customer transaction patterns.
- Analyse merchant performance.
- Evaluate campaign performance and cashback distribution.
- Analyse refunds and payment issues.

## 3. Tools and Technologies

- MySQL
- MySQL Workbench
- SQL
- GitHub

## 4. Database Tables

1. USERS
2. MERCHANTS
3. CAMPAIGNS
4. TRANSACTIONS
5. REFUNDS

## 5. SQL Concepts Used

- SELECT and WHERE
- ORDER BY and GROUP BY
- Aggregate Functions
- Joins
- Subqueries
- CASE Statements
- Date Functions
- Common Table Expressions (CTEs)
- Window Functions

## 6. Business Rules

- Only successful transactions are considered for GMV calculations.
- Cashback is zero for failed and pending transactions.
- Refund amounts must not exceed the original transaction amount.
- Refunds are applicable only to successful transactions.
- Duplicate payments are identified during transaction analysis.

## 7. PayWave Database Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ TRANSACTIONS : makes
    MERCHANTS o|--o{ TRANSACTIONS : receives
    CAMPAIGNS o|--o{ TRANSACTIONS : funds
    TRANSACTIONS ||--o{ REFUNDS : has
    CAMPAIGNS o|--o{ USERS : registers
    USERS o|--o{ USERS : refers

    USERS {
        varchar user_id PK
        varchar full_name
        varchar gender
        date date_of_birth
        varchar city
        date signup_date
        varchar kyc_level
        varchar device_os
        varchar referred_by FK
        varchar signup_campaign FK
    }

    MERCHANTS {
        varchar merchant_id PK
        varchar merchant_name
        varchar category
        varchar city
        date onboarded_on
        decimal mdr_pct
    }

    CAMPAIGNS {
        varchar campaign_id PK
        varchar campaign_name
        date start_date
        date end_date
        decimal cashback_pct
        decimal max_cashback
        varchar audience
    }

    TRANSACTIONS {
        bigint txn_id PK
        varchar user_id FK
        varchar merchant_id FK
        varchar txn_type
        decimal amount
        datetime txn_time
        varchar status
        varchar bank_partner
        decimal cashback
        varchar campaign_id FK
    }

    REFUNDS {
        varchar refund_id PK
        bigint txn_id FK
        decimal refund_amount
        date refund_date
        varchar reason
    }
```

## 8. Project Status

SQL database setup, table creation, relationship design and business analysis are included in this project.
