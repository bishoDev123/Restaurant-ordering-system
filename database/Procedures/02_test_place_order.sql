-- Run as User 1 after 01_place_order.sql.
-- Tests PLACE_ORDER: 1 success + 1 failure per rule.

SET SERVEROUTPUT ON;

PROMPT =========================================
PROMPT Test 1: SUCCESS - item 1, customer 1, quantity 2
PROMPT =========================================
BEGIN
    PLACE_ORDER(1, 1, 2);
    DBMS_OUTPUT.PUT_LINE('Test 1: order placed successfully.');
END;
/

COMMIT;

PROMPT New order (expected Total = 240, Status = PLACED):
SELECT OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status
FROM Orders
WHERE OrderID = (SELECT MAX(OrderID) FROM Orders);

PROMPT Matching trigger log row (expected ActionType = INSERT):
SELECT LogID, OrderID, ActionType, ActionTime
FROM Orders_LOG
WHERE OrderID = (SELECT MAX(OrderID) FROM Orders);

PROMPT =========================================
PROMPT Test 2: FAIL - unavailable item (expected ORA-20001)
PROMPT =========================================
BEGIN
    PLACE_ORDER(5, 1, 1);
    DBMS_OUTPUT.PUT_LINE('Test 2: FAILED - no error raised.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 2: ' || SQLCODE || ' - ' || SQLERRM);
END;
/

PROMPT =========================================
PROMPT Test 3: FAIL - quantity 0 (expected ORA-20002)
PROMPT =========================================
BEGIN
    PLACE_ORDER(1, 1, 0);
    DBMS_OUTPUT.PUT_LINE('Test 3: FAILED - no error raised.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 3: ' || SQLCODE || ' - ' || SQLERRM);
END;
/

PROMPT =========================================
PROMPT Test 4: FAIL - item does not exist (expected ORA-20003)
PROMPT =========================================
BEGIN
    PLACE_ORDER(999, 1, 1);
    DBMS_OUTPUT.PUT_LINE('Test 4: FAILED - no error raised.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 4: ' || SQLCODE || ' - ' || SQLERRM);
END;
/

PROMPT =========================================
PROMPT Test 5: FAIL - customer does not exist (expected ORA-20004)
PROMPT =========================================
BEGIN
    PLACE_ORDER(1, 999, 1);
    DBMS_OUTPUT.PUT_LINE('Test 5: FAILED - no error raised.');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test 5: ' || SQLCODE || ' - ' || SQLERRM);
END;
/

PROMPT =========================================
PROMPT Verification: failed calls must not have inserted any rows
PROMPT =========================================
SELECT COUNT(*) AS Orders_Count FROM Orders;
