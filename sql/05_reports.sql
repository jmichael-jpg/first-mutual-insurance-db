-- =====================================================================
-- Reporting views
-- =====================================================================
USE FirstMutualInsurance;

-- Active policies per branch with total premium
CREATE OR REPLACE VIEW v_branch_policy_summary AS
SELECT b.branch_name,
       COUNT(p.policy_id)    AS active_policies,
       SUM(p.premium_amount) AS total_premium
FROM Branches b
JOIN Agents a   ON a.branch_id = b.branch_id
JOIN Policies p ON p.agent_id  = a.agent_id AND p.status = 'active'
GROUP BY b.branch_id, b.branch_name;

-- Claims that still need action
CREATE OR REPLACE VIEW v_open_claims AS
SELECT c.claim_id, CONCAT(cu.first_name, ' ', cu.last_name) AS customer,
       p.policy_number, c.claim_date, c.claim_amount, c.status
FROM Claims c
JOIN Policies p   ON p.policy_id    = c.policy_id
JOIN Customers cu ON cu.customer_id = p.customer_id
WHERE c.status IN ('submitted','under_review');

-- Payments that are past due
CREATE OR REPLACE VIEW v_overdue_payments AS
SELECT pay.payment_id, p.policy_number,
       CONCAT(cu.first_name, ' ', cu.last_name) AS customer,
       pay.amount, pay.due_date
FROM Payments pay
JOIN Policies p   ON p.policy_id    = pay.policy_id
JOIN Customers cu ON cu.customer_id = p.customer_id
WHERE pay.status = 'pending' AND pay.due_date < CURDATE();

-- Policies expiring in the next 30 days (renewal list)
CREATE OR REPLACE VIEW v_upcoming_renewals AS
SELECT p.policy_number, CONCAT(cu.first_name, ' ', cu.last_name) AS customer,
       pt.type_name, p.end_date
FROM Policies p
JOIN Customers cu    ON cu.customer_id = p.customer_id
JOIN Policy_Types pt ON pt.type_id     = p.type_id
WHERE p.status = 'active'
  AND p.end_date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY);

-- Try them:
-- SELECT * FROM v_branch_policy_summary;
-- SELECT * FROM v_open_claims;
-- SELECT * FROM v_overdue_payments;
-- SELECT * FROM v_upcoming_renewals;
