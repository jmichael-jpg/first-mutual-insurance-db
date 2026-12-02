# First Mutual Insurance Database

A relational database for **First Mutual Insurance**, designed to replace manual, paper-based record keeping with one centralized system for customers, policies, premiums, claims, agents and branches.

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-blue) ![MariaDB](https://img.shields.io/badge/MariaDB-10.5%2B-blue) ![Status](https://img.shields.io/badge/status-complete-brightgreen)

## The problem

First Mutual Insurance has no centralized database. Policy management is inefficient, customer data is poorly organized, claims are processed manually (causing delays), payment and renewal tracking is error-prone, and there are no integrated reporting tools to support decision-making.

## Aims

- Create a unified database for all insurance operations
- Improve data accessibility and security
- Automate policy management and claim processing
- Enhance customer service efficiency

## Objectives

- Design a normalized database schema
- Implement policy issuance and tracking
- Automate premium calculations
- Streamline the claim processing workflow
- Generate comprehensive reports
- Ensure data integrity and security

## Functional requirements

- Customer registration and management
- Policy creation and renewal
- Premium payment tracking
- Claim submission and processing
- Agent and branch management
- Reporting and analytics

## Database design

```mermaid
erDiagram
    CUSTOMERS ||--o{ POLICIES : holds
    POLICY_TYPES ||--o{ POLICIES : defines
    AGENTS ||--o{ POLICIES : sells
    BRANCHES ||--o{ AGENTS : employs
    AGENTS ||--o| BRANCHES : manages
    POLICIES ||--o{ CLAIMS : has
    POLICIES ||--o{ PAYMENTS : receives

    CUSTOMERS {
        int customer_id PK
        varchar national_id UK
        varchar first_name
        varchar last_name
        varchar email
        varchar phone
        date date_of_birth
    }
    POLICY_TYPES {
        int type_id PK
        varchar type_name UK
        decimal base_premium
        decimal coverage_limit
    }
    POLICIES {
        int policy_id PK
        int customer_id FK
        int type_id FK
        int agent_id FK
        varchar policy_number UK
        date start_date
        date end_date
        decimal premium_amount
        enum status
    }
    CLAIMS {
        int claim_id PK
        int policy_id FK
        date claim_date
        decimal claim_amount
        enum status
        decimal settlement_amount
    }
    PAYMENTS {
        int payment_id PK
        int policy_id FK
        decimal amount
        enum payment_method
        enum status
        date due_date
    }
    AGENTS {
        int agent_id PK
        int branch_id FK
        decimal commission_rate
    }
    BRANCHES {
        int branch_id PK
        varchar branch_name
        int manager_id FK
    }
```

### Tables

| Table | Purpose |
|---|---|
| `Customers` | Registered policyholders |
| `Policy_Types` | Auto, Life, Health, Property - with base premium and coverage limit |
| `Policies` | Policies issued to customers (status: active, expired, cancelled, pending) |
| `Claims` | Claims lodged against policies (submitted, under_review, approved, rejected, paid) |
| `Payments` | Premium payments (cash, bank transfer, mobile money, credit card) |
| `Agents` | Sales agents and their commission rates |
| `Branches` | Branch offices and their managers |

### Built-in automation and integrity

- **Foreign keys** between all related tables
- **CHECK constraints** (policy end date after start date, commission between 0 and 100)
- **Trigger** `trg_policies_default_amounts`: when a policy is created without a premium or coverage amount, they are filled in from the policy type
- **Reporting views**: branch summary, open claims, overdue payments, upcoming renewals

## Getting started

### Requirements

MySQL 8.0+ or MariaDB 10.5+.

### Run the scripts in order

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_triggers.sql
mysql -u root -p < sql/03_sample_data.sql
mysql -u root -p < sql/05_reports.sql
```

`sql/04_queries.sql` contains example SELECT, UPDATE and DELETE statements to try afterwards.

### Try the reports

```sql
USE FirstMutualInsurance;
SELECT * FROM v_branch_policy_summary;
SELECT * FROM v_open_claims;
SELECT * FROM v_overdue_payments;
SELECT * FROM v_upcoming_renewals;
```

## Project structure

```
first-mutual-insurance-db/
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   └── analysis.md
└── sql/
    ├── 01_schema.sql
    ├── 02_triggers.sql
    ├── 03_sample_data.sql
    ├── 04_queries.sql
    └── 05_reports.sql
```

## Note on the sample data

All names, IDs, emails and phone numbers in `03_sample_data.sql` are fictional.

## Author

**Michael Jambwaregota** - BSc Honours Informatics, National University of Science and Technology (NUST), Bulawayo, Zimbabwe.

## License

Released under the [MIT License](LICENSE).
