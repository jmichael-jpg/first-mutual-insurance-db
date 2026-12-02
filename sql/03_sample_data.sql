-- =====================================================================
-- Sample data (fictional - safe to publish)
-- Insert order matters because of foreign keys.
-- =====================================================================
USE FirstMutualInsurance;

-- Branches first (manager is set after the agents exist)
INSERT INTO Branches (branch_name, location, phone, manager_id) VALUES
('Harare Branch',   'Harare',   '+263 772 123 458', NULL),
('Bulawayo Branch', 'Bulawayo', '+263 772 123 460', NULL);

INSERT INTO Agents (first_name, last_name, email, phone, branch_id, commission_rate) VALUES
('Jane',   'Doe',  'janedoe@example.com', '+263 772 123 457', 1, 10.00),
('Tendai', 'Moyo', 'tmoyo@example.com',   '+263 772 123 461', 2, 12.50);

-- Now assign managers
UPDATE Branches SET manager_id = 1 WHERE branch_id = 1;
UPDATE Branches SET manager_id = 2 WHERE branch_id = 2;

INSERT INTO Customers (national_id, first_name, last_name, email, phone, address, date_of_birth) VALUES
('63-123456A42', 'Mike',  'Sample', 'mike@example.com',  '+263 772 123 456', '123 Main St, Bulawayo',        '1995-05-14'),
('08-654321B15', 'Chipo', 'Ncube',  'chipo@example.com', '+263 772 555 010', '45 Park Lane, Harare',         '1988-11-02'),
('29-111222C07', 'Farai', 'Dube',   'farai@example.com', '+263 772 555 011', '9 Samora Machel Ave, Harare',  '1979-03-21');

INSERT INTO Policy_Types (type_name, description, base_premium, coverage_limit) VALUES
('Auto',     'Auto insurance policy',     500.00, 100000.00),
('Life',     'Life insurance policy',     300.00, 250000.00),
('Health',   'Health insurance policy',   400.00,  80000.00),
('Property', 'Property insurance policy', 650.00, 500000.00);

-- Policy 1 supplies its own premium
INSERT INTO Policies (customer_id, type_id, policy_number, start_date, end_date, premium_amount, coverage_amount, status, agent_id) VALUES
(1, 1, 'POL123456', '2026-01-01', '2027-01-01', 600.00, 100000.00, 'active', 1);

-- These leave premium/coverage NULL so the trigger fills them in
INSERT INTO Policies (customer_id, type_id, policy_number, start_date, end_date, status, agent_id) VALUES
(2, 2, 'POL123457', '2026-02-01', '2027-02-01', 'active',  1),
(3, 4, 'POL123458', '2026-03-15', '2027-03-15', 'active',  2),
(1, 3, 'POL123459', '2025-01-01', '2026-01-01', 'expired', 2);

INSERT INTO Payments (policy_id, payment_date, amount, payment_method, transaction_id, status, due_date) VALUES
(1, '2026-01-01', 600.00, 'bank_transfer', 'TRX123456', 'completed', '2026-01-01'),
(2, '2026-02-03', 300.00, 'mobile_money',  'TRX123457', 'completed', '2026-02-01'),
(3, NULL,         650.00, NULL,            NULL,        'pending',   '2026-03-15');

INSERT INTO Claims (policy_id, claim_date, claim_amount, description, status) VALUES
(1, '2026-06-01', 20000.00, 'Car accident',     'submitted'),
(2, '2026-07-10',  5000.00, 'Medical expenses', 'under_review');
