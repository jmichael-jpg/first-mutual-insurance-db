# Analysis

## Problem definition

First Mutual Insurance currently operates without a centralized database system, resulting in several operational challenges. Policy management is inefficient, and customer data is poorly organized, making it difficult to access and update information accurately. Claims are processed manually, leading to significant delays, while tracking payments and renewals becomes error-prone. Additionally, the absence of integrated reporting tools hampers decision-making and overall performance monitoring.

## Aims

- Create a unified database for all insurance operations
- Improve data accessibility and security
- Automate policy management and claim processing
- Enhance customer service efficiency

## Objectives

- Design normalized database schema
- Implement policy issuance and tracking
- Automate premium calculations
- Streamline claim processing workflow
- Generate comprehensive reports
- Ensure data integrity and security

## Functional requirements

- Customer registration and management
- Policy creation and renewal
- Premium payment tracking
- Claim submission and processing
- Agent and branch management
- Reporting and analytics

## Design decisions

- **Circular reference (Branches / Agents):** a branch has a manager who is an agent, and an agent belongs to a branch. `Branches` is created first without the manager foreign key, which is added with `ALTER TABLE` once `Agents` exists. Sample data is inserted in the same order.
- **Delete order:** because of foreign keys, child rows (payments, claims, policies) must be deleted before the customer they belong to.
- **Column sizes:** names, emails and phone numbers are sized for real data (e.g. `+263 772 123 456` needs more than 10 characters).
