SET SERVEROUTPUT ON;

DECLARE
    CURSOR c_orders_report IS
        SELECT 
            o.OrderID,
            c.Name      AS CustomerName,
            m.Name      AS ItemName,
            m.Category  AS Category,
            o.OrderDate,
            o.Quantity,
            o.Total,
            o.Status
        FROM Orders o
        JOIN Customers c ON o.CustomerID = c.CustomerID
        JOIN MenuItems m ON o.ItemID = m.ItemID
        ORDER BY o.OrderDate DESC, o.OrderID ASC;

    v_status_label VARCHAR2(50);
    v_row_count    NUMBER := 0;
BEGIN

    FOR rec IN c_orders_report LOOP
        v_row_count := v_row_count + 1;

        IF rec.Status = 'PLACED' THEN
            v_status_label := 'In kitchen';
        ELSIF rec.Status = 'SERVED' THEN
            v_status_label := 'Served to customer';
        ELSIF rec.Status = 'CANCELLED' THEN
            v_status_label := 'Cancelled order';
        ELSE
            v_status_label := rec.Status;
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            'Order #' || rec.OrderID ||
            ' | Customer: ' || rec.CustomerName ||
            ' | Item: ' || rec.ItemName ||
            ' (' || rec.Category || ')' ||
            ' | Date: ' || TO_CHAR(rec.OrderDate, 'YYYY-MM-DD HH24:MI') ||
            ' | Qty: ' || rec.Quantity ||
            ' | Total: ' || TO_CHAR(rec.Total, 'FM999,990.00') ||
            ' | Status: ' || v_status_label
        );
    END LOOP;

    IF v_row_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No orders found.');
    END IF;

END;
/