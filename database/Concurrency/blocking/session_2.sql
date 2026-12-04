
-- ==========================================
-- Part I: Blocking Demonstration
-- Session 2
-- ==========================================

-- Disable automatic commit
SET AUTOCOMMIT OFF;

-- Display the target order before updating
SELECT OrderID, ItemID, Quantity, Total, Status
FROM BLOCKING_DEMO.Orders
WHERE OrderID = 100;

-- Update Order 100
-- This statement will wait because Session 1
-- is holding a row-level lock on the same order

UPDATE BLOCKING_DEMO.Orders
SET Quantity = 4,
    Total = 480
WHERE OrderID = 100;

-- IMPORTANT:
-- This statement will remain waiting until
-- Session 1 commits or rolls back its transaction.
-- After Session 1 releases the lock,
-- this UPDATE will complete successfully.

PROMPT Session 2 has completed the UPDATE.
PROMPT Execute ROLLBACK after the blocking test
PROMPT to undo Session 2 changes.
