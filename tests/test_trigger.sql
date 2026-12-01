
DECLARE
    v_order_id Orders.OrderID%TYPE;
BEGIN
    SELECT MIN(OrderID)
    INTO v_order_id
    FROM Orders;

    UPDATE Orders
    SET Status = CASE
        WHEN Status = 'PLACED' THEN 'SERVED'
        ELSE 'PLACED'
    END
    WHERE OrderID = v_order_id;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Updated OrderID = ' || v_order_id);
END;
/

SELECT LogID, OrderID, ActionType, ActionTime
FROM Orders_LOG
ORDER BY LogID;
