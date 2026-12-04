-- ==========================================
-- Part I: Blocking Demonstration
-- Session 1
-- ==========================================

-- Disable automatic commit
SET AUTOCOMMIT OFF;

-- Display the target order before updating
SELECT OrderID, ItemID, Quantity, Total, Status
FROM BLOCKING_DEMO.Orders
WHERE OrderID = 100;

-- Update Order 100
-- This statement acquires a row-level lock
UPDATE BLOCKING_DEMO.Orders
SET Quantity = 3,
    Total = 360
WHERE OrderID = 100;

-- IMPORTANT:
-- Do NOT COMMIT or ROLLBACK here.
-- Keep this transaction open.
-- Session 2 will attempt to update the same row.

PROMPT Session 1 is holding a lock on Order 100.
PROMPT Keep this session open until the blocking test is completed.
