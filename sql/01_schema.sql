-- =====================================================================
-- First Mutual Insurance Database - Schema
-- Target: MySQL 8.0+ / MariaDB 10.5+
-- =====================================================================

DROP DATABASE IF EXISTS FirstMutualInsurance;
CREATE DATABASE FirstMutualInsurance
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE FirstMutualInsurance;

-- ---------------------------------------------------------------------
-- Branches (manager FK is added after Agents exists - circular reference)
-- ---------------------------------------------------------------------
CREATE TABLE Branches (
    branch_id    INT PRIMARY KEY AUTO_INCREMENT,
    branch_name  VARCHAR(100) NOT NULL,
    location     VARCHAR(100),
    phone        VARCHAR(20),
    manager_id   INT NULL
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Agents
-- ---------------------------------------------------------------------
CREATE TABLE Agents (
    agent_id         INT PRIMARY KEY AUTO_INCREMENT,
    first_name       VARCHAR(50)  NOT NULL,
    last_name        VARCHAR(50)  NOT NULL,
    email            VARCHAR(100) UNIQUE,
    phone            VARCHAR(20),
    branch_id        INT,
    commission_rate  DECIMAL(5,2) DEFAULT 0.00,
    CONSTRAINT fk_agents_branch
        FOREIGN KEY (branch_id) REFERENCES Branches(branch_id),
    CONSTRAINT chk_commission CHECK (commission_rate BETWEEN 0 AND 100)
) ENGINE=InnoDB;

ALTER TABLE Branches
    ADD CONSTRAINT fk_branches_manager
    FOREIGN KEY (manager_id) REFERENCES Agents(agent_id);

-- ---------------------------------------------------------------------
-- Customers
-- ---------------------------------------------------------------------
CREATE TABLE Customers (
    customer_id    INT PRIMARY KEY AUTO_INCREMENT,
    national_id    VARCHAR(20)  NOT NULL UNIQUE,
    first_name     VARCHAR(50)  NOT NULL,
    last_name      VARCHAR(50)  NOT NULL,
    email          VARCHAR(100),
    phone          VARCHAR(20),
    address        TEXT,
    date_of_birth  DATE,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Policy_Types (Auto, Life, Health, Property)
-- ---------------------------------------------------------------------
CREATE TABLE Policy_Types (
    type_id         INT PRIMARY KEY AUTO_INCREMENT,
    type_name       VARCHAR(30) NOT NULL UNIQUE,
    description     TEXT,
    base_premium    DECIMAL(10,2) NOT NULL,
    coverage_limit  DECIMAL(12,2) NOT NULL
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Policies
-- ---------------------------------------------------------------------
CREATE TABLE Policies (
    policy_id        INT PRIMARY KEY AUTO_INCREMENT,
    customer_id      INT NOT NULL,
    type_id          INT NOT NULL,
    policy_number    VARCHAR(20) NOT NULL UNIQUE,
    start_date       DATE NOT NULL,
    end_date         DATE NOT NULL,
    premium_amount   DECIMAL(10,2),
    coverage_amount  DECIMAL(12,2),
    status           ENUM('active','expired','cancelled','pending') DEFAULT 'pending',
    agent_id         INT,
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_policies_customer FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    CONSTRAINT fk_policies_type     FOREIGN KEY (type_id)     REFERENCES Policy_Types(type_id),
    CONSTRAINT fk_policies_agent    FOREIGN KEY (agent_id)    REFERENCES Agents(agent_id),
    CONSTRAINT chk_policy_dates     CHECK (end_date > start_date)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Claims
-- ---------------------------------------------------------------------
CREATE TABLE Claims (
    claim_id           INT PRIMARY KEY AUTO_INCREMENT,
    policy_id          INT NOT NULL,
    claim_date         DATE NOT NULL,
    claim_amount       DECIMAL(12,2) NOT NULL,
    description        TEXT,
    status             ENUM('submitted','under_review','approved','rejected','paid') DEFAULT 'submitted',
    settlement_amount  DECIMAL(12,2),
    settlement_date    DATE,
    assessor_notes     TEXT,
    CONSTRAINT fk_claims_policy FOREIGN KEY (policy_id) REFERENCES Policies(policy_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Payments
-- ---------------------------------------------------------------------
CREATE TABLE Payments (
    payment_id      INT PRIMARY KEY AUTO_INCREMENT,
    policy_id       INT NOT NULL,
    payment_date    DATE,
    amount          DECIMAL(10,2) NOT NULL,
    payment_method  ENUM('cash','bank_transfer','mobile_money','credit_card'),
    transaction_id  VARCHAR(50),
    status          ENUM('pending','completed','failed') DEFAULT 'pending',
    due_date        DATE,
    CONSTRAINT fk_payments_policy FOREIGN KEY (policy_id) REFERENCES Policies(policy_id)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Indexes for common lookups
-- ---------------------------------------------------------------------
CREATE INDEX idx_policies_customer ON Policies(customer_id);
CREATE INDEX idx_policies_status   ON Policies(status);
CREATE INDEX idx_claims_policy     ON Claims(policy_id);
CREATE INDEX idx_payments_policy   ON Payments(policy_id);
CREATE INDEX idx_payments_due      ON Payments(due_date);
