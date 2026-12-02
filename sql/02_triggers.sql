-- =====================================================================
-- Automation: premium calculation
-- If a policy is inserted without a premium or coverage amount, fill them
-- in from the policy type's base_premium and coverage_limit.
-- =====================================================================
USE FirstMutualInsurance;

DROP TRIGGER IF EXISTS trg_policies_default_amounts;

DELIMITER //
CREATE TRIGGER trg_policies_default_amounts
BEFORE INSERT ON Policies
FOR EACH ROW
BEGIN
    IF NEW.premium_amount IS NULL THEN
        SET NEW.premium_amount =
            (SELECT base_premium FROM Policy_Types WHERE type_id = NEW.type_id);
    END IF;

    IF NEW.coverage_amount IS NULL THEN
        SET NEW.coverage_amount =
            (SELECT coverage_limit FROM Policy_Types WHERE type_id = NEW.type_id);
    END IF;
END//
DELIMITER ;
