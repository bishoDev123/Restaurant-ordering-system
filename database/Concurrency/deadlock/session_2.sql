-- ==========================================
-- Part J: Deadlock Demonstration
-- Session 2
-- ==========================================

-- Disable automatic commit
SET AUTOCOMMIT OFF;

-- Step 1: Lock MenuItem 1
UPDATE BLOCKING_DEMO.MenuItems
SET Price = 125
WHERE ItemID = 1;

-- Session 2 now holds a lock on MenuItem 1.
PROMPT Session 2 has locked MenuItem 1.

-- Wait until Session 1 attempts to update MenuItem 1.
PAUSE Press ENTER after Session 1 starts waiting...

-- Step 2: Try to update Order 100
-- This statement will wait because Session 1

-- is holding a lock on the same Order.
UPDATE BLOCKING_DEMO.Orders
SET Quantity = 5,
    Total = 600
WHERE OrderID = 100;

PROMPT Session 2 has completed its updates.
PROMPT Execute ROLLBACK after the Deadlock test.
