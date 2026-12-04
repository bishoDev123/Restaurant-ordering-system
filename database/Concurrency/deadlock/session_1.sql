-- ==========================================
-- Part J: Deadlock Demonstration
-- Session 1
-- ==========================================

-- Disable automatic commit
SET AUTOCOMMIT OFF;

-- Step 1: Lock Order 100
UPDATE BLOCKING_DEMO.Orders
SET Quantity = 4,
    Total = 480
WHERE OrderID = 100;

-- Session 1 now holds a lock on Order 100.
PROMPT Session 1 has locked Order 100.

-- Wait until Session 2 locks MenuItem 1.
PAUSE Press ENTER after Session 2 locks MenuItem 1...

-- Step 2: Try to update MenuItem 1
-- This statement will wait because Session 2
-- is holding a lock on the same MenuItem.

UPDATE BLOCKING_DEMO.MenuItems
SET Price = 130
WHERE ItemID = 1;

PROMPT Session 1 has completed its updates.
PROMPT Execute ROLLBACK after the Deadlock test.
