-- =====================================================================
-- Example SELECT, UPDATE and DELETE statements
-- =====================================================================
USE FirstMutualInsurance;

-- ---------- SELECT ----------
SELECT * FROM Customers;
SELECT * FROM Policies WHERE customer_id = 1;
SELECT * FROM Claims   WHERE policy_id   = 1;
SELECT * FROM Payments WHERE policy_id   = 1;
SELECT * FROM Agents;
SELECT * FROM Branches;

-- ---------- UPDATE ----------
UPDATE Customers SET email = 'mike.sample@example.com' WHERE customer_id = 1;
UPDATE Policies  SET status = 'expired' WHERE policy_id = 4;
UPDATE Claims    SET status = 'approved', settlement_amount = 18000.00, settlement_date = CURDATE()
                 WHERE claim_id = 1;
UPDATE Payments  SET status = 'completed', payment_date = CURDATE(),
                     payment_method = 'cash', transaction_id = 'TRX123458'
                 WHERE payment_id = 3;
UPDATE Agents    SET commission_rate = 15.00 WHERE agent_id = 1;
UPDATE Branches  SET phone = '+263 772 123 459' WHERE branch_id = 1;

-- ---------- DELETE ----------
-- Child rows must be deleted before their parents (foreign keys).
-- Example: remove customer 3 and everything linked to them.
DELETE FROM Payments  WHERE policy_id IN (SELECT policy_id FROM Policies WHERE customer_id = 3);
DELETE FROM Claims    WHERE policy_id IN (SELECT policy_id FROM Policies WHERE customer_id = 3);
DELETE FROM Policies  WHERE customer_id = 3;
DELETE FROM Customers WHERE customer_id = 3;
