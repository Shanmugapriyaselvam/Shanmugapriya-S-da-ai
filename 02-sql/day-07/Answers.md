# SQL Practice Answers

## 1. Objective

To understand the TrustBank database structure, explore tables, retrieve records, apply filters, sort data, and calculate the total number of records using SQL.

## 2. Database Used

**Database Name:** `trustbank`

## 3. SQL Commands Practiced

| No. | SQL Command | Purpose |
|---|---|---|
| 1 | `SHOW DATABASES;` | Display all available databases |
| 2 | `USE trustbank;` | Select the TrustBank database |
| 3 | `SHOW TABLES;` | Display all tables |
| 4 | `DESCRIBE customers;` | View the structure of the customers table |
| 5 | `SELECT * FROM customers;` | Retrieve all customer details |
| 6 | `SELECT customer_id FROM customers;` | Retrieve customer ID values |
| 7 | `SELECT DISTINCT city FROM customers;` | Display different city names |
| 8 | `SELECT * FROM customers LIMIT 5;` | Retrieve the first five records |
| 9 | `SELECT COUNT(*) FROM customers;` | Calculate the total customer count |
| 10 | `SELECT * FROM customers WHERE city = 'Bengaluru';` | Find customers located in Bengaluru |
| 11 | `SELECT * FROM customers ORDER BY customer_id;` | Arrange customers by their ID |

## 4. Database Tables

The TrustBank database consists of six main tables:

1. branches
2. customers
3. accounts
4. transactions
5. loans
6. cards

## 5. Verified Results

| Table | Records |
|---|---:|
| Branches | [Enter actual count] |
| Customers | [Enter actual count] |
| Accounts | [Enter actual count] |
| Transactions | [Enter actual count] |
| Loans | [Enter actual count] |
| Cards | [Enter actual count] |

**Note:** The record counts will be updated after executing the queries in MySQL Workbench.

## 6. Business Questions and Answers

### Q1. What is the total number of customers registered with TrustBank?

```sql
SELECT COUNT(*) FROM customers;
```

**Answer:** [Enter actual result]

### Q2. How many branches are available in TrustBank?

```sql
SELECT COUNT(*) FROM branches;
```

**Answer:** [Enter actual result]

### Q3. What is the total number of accounts maintained by the bank?

```sql
SELECT COUNT(*) FROM accounts;
```

**Answer:** [Enter actual result]

### Q4. How many transactions are available in the database?

```sql
SELECT COUNT(*) FROM transactions;
```

**Answer:** [Enter actual result]

### Q5. What is the total number of loans recorded in TrustBank?

```sql
SELECT COUNT(*) FROM loans;
```

**Answer:** [Enter actual result]

## 7. Key Learnings

- Learned how to select and access a database.
- Understood the structure of database tables.
- Practiced retrieving information using SELECT.
- Learned how to apply conditions using WHERE.
- Understood how DISTINCT retrieves unique values.
- Practiced arranging records using ORDER BY.
- Learned to display limited records using LIMIT.
- Used COUNT() to find the total number of records.

## 8. Conclusion

Day 02 provided practical knowledge of the TrustBank database and basic SQL operations. I practiced retrieving, filtering, sorting, and counting records. These concepts will help me develop my SQL skills and perform database analysis.

**Status:** Day 02 SQL practice documentation.
