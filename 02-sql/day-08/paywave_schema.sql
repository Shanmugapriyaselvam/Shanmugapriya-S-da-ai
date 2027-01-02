```sql
-- Day 08: PayWave Digital Wallet
-- Dataset ID: T20
-- Database: paywave

CREATE DATABASE IF NOT EXISTS paywave;
USE paywave;

-- 1. Merchants Table
CREATE TABLE IF NOT EXISTS merchants (
    merchant_id VARCHAR(10) PRIMARY KEY,
    merchant_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    city VARCHAR(50) NOT NULL,
    onboarded_on DATE,
    mdr_pct DECIMAL(4,2)
);

-- 2. Campaigns Table
CREATE TABLE IF NOT EXISTS campaigns (
    campaign_id VARCHAR(10) PRIMARY KEY,
    campaign_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    cashback_pct DECIMAL(5,2),
    max_cashback DECIMAL(10,2),
    audience VARCHAR(50)
);

-- 3. Users Table
CREATE TABLE IF NOT EXISTS users (
    user_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender CHAR(1),
    date_of_birth DATE,
    city VARCHAR(50),
    signup_date DATE NOT NULL,
    kyc_level VARCHAR(20),
    device_os VARCHAR(20),
    referred_by VARCHAR(10),
    signup_campaign VARCHAR(10),

    CONSTRAINT chk_gender
        CHECK (gender IN ('M', 'F')),

    CONSTRAINT chk_kyc
        CHECK (kyc_level IN ('Full', 'Minimum')),

    CONSTRAINT fk_user_campaign
        FOREIGN KEY (signup_campaign)
        REFERENCES campaigns(campaign_id)
);

-- 4. Transactions Table
CREATE TABLE IF NOT EXISTS transactions (
    txn_id BIGINT PRIMARY KEY,
    user_id VARCHAR(10) NOT NULL,
    merchant_id VARCHAR(10),
    txn_type VARCHAR(20) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    txn_time DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    bank_partner VARCHAR(50),
    cashback DECIMAL(10,2) DEFAULT 0.00,
    campaign_id VARCHAR(10),

    CONSTRAINT chk_txn_amount
        CHECK (amount > 0),

    CONSTRAINT chk_cashback
        CHECK (cashback >= 0),

    FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id),

    FOREIGN KEY (campaign_id)
        REFERENCES campaigns(campaign_id)
);

-- 5. Refunds Table
CREATE TABLE IF NOT EXISTS refunds (
    refund_id VARCHAR(10) PRIMARY KEY,
    txn_id BIGINT NOT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    refund_date DATE NOT NULL,
    reason VARCHAR(40) NOT NULL,

    CONSTRAINT chk_refund_amount
        CHECK (refund_amount > 0),

    FOREIGN KEY (txn_id)
        REFERENCES transactions(txn_id)
);
```
