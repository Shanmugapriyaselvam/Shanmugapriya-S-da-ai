# PayWave Database Table Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ TRANSACTIONS : makes
    MERCHANTS ||--o{ TRANSACTIONS : receives
    CAMPAIGNS o|--o{ TRANSACTIONS : funds
    CAMPAIGNS o|--o{ USERS : registers
    TRANSACTIONS ||--o{ REFUNDS : has
    USERS o|--o{ USERS : refers
