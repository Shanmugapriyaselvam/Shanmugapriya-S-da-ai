# PayWave Database Table Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ TRANSACTIONS : makes
    MERCHANTS ||--o{ TRANSACTIONS : receives
    CAMPAIGNS o|--o{ TRANSACTIONS : funds
    CAMPAIGNS o|--o{ USERS : registers
    TRANSACTIONS ||--o{ REFUNDS : has
    USERS o|--o{ USERS : refers

    USERS {
        int user_id PK
        string name
        string phone
        string city
        date signup_date
        int signup_campaign FK
        int referred_by FK
    }

    MERCHANTS {
        int merchant_id PK
        string merchant_name
        string category
        string city
    }

    CAMPAIGNS {
        int campaign_id PK
        string campaign_name
        string campaign_type
        date start_date
        date end_date
    }

    TRANSACTIONS {
        int txn_id PK
        int user_id FK
        int merchant_id FK
        int campaign_id FK
        datetime txn_date
        string txn_type
        string payment_method
        decimal amount
        string status
    }

    REFUNDS {
        int refund_id PK
        int txn_id FK
        decimal refund_amount
        date refund_date
        string refund_status
    }
'''
