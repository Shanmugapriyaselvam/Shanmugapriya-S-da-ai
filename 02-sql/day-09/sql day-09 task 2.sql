-- total balance of all accounts

SELECT sum(current_balance) AS TOTAL_BALANCE FROM accounts;

-- no of unique customers in account 

SELECT COUNT(DISTINCT CUSTOMER_ID) FROM ACCOUNTS;

-- AVG TRANSACTION AMOUNT FOR EACH TRANSACTION TYPE

SELECT TXN_TYPE ,AVG(AMOUNT)  FROM TRANSACTIONS 
GROUP BY TXN_TYPE; 

-- only channels having more than 500 transactions

SELECT CHANNEL FROM TRANSACTIONS WHERE AMOUNT>500;

--  highest transaction amount for each channel

SELECT CHANNEL ,MAX(AMOUNT)  FROM TRANSACTIONS GROUP BY CHANNEL; 

-- account types with an average balance greater than ₹75,000

SELECT ACCOUNT_TYPE, AVG(CURRENT_BALANCE) FROM ACCOUNTS
GROUP BY ACCOUNT_TYPE
HAVING AVG(CURRENT_BALANCE) > 75000;

-- total debit and credit amounts 

SELECT TXN_TYPE,SUM(AMOUNT) FROM TRANSACTIONS WHERE TXN_TYPE = 'CREDIT';

SELECT TXN_TYPE,SUM(AMOUNT) FROM TRANSACTIONS WHERE TXN_TYPE = 'DEBIT';


-- top five channels based on transaction value

SELECT CHANNEL,COUNT(*) AS VALUE FROM TRANSACTIONS 
GROUP BY CHANNEL 
ORDER BY VALUE DESC LIMIT 5;

-- compare debit and credit transactions across different channels

SELECT channel, txn_type, SUM(amount) AS total_amount
FROM transactions
GROUP BY channel, txn_type;

-- only account types having a total balance greater than ₹10 lakh.

SELECT DISTINCT ACCOUNT_TYPE,SUM(CURRENT_BALANCE) AS TOTAL FROM ACCOUNTS 
GROUP BY ACCOUNT_TYPE 
HAVING TOTAL >100000;

-- TrustBank wants to classify account balances.
SELECT
  account_id,
  current_balance,
  CASE
        WHEN current_balance >= 100000 THEN 'High Balance'
        WHEN current_balance >= 50000 THEN 'Medium Balance'
        ELSE 'Low Balance'
  END AS balance_category
FROM accounts;
