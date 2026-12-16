-- Run as User 1 (the schema owner).
-- Creates the PLACE_ORDER stored procedure.

CREATE OR REPLACE PROCEDURE PLACE_ORDER (
    p_item_id     IN MenuItems.ItemID%TYPE,
    p_customer_id IN Customers.CustomerID%TYPE,
    p_quantity    IN Orders.Quantity%TYPE
)
AS
    v_price          MenuItems.Price%TYPE;
    v_is_available   MenuItems.IsAvailable%TYPE;
    v_customer_count NUMBER;
BEGIN
    -- 1. Validate quantity
    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Quantity must be greater than 0.');
    END IF;

    -- 2. Verify that the menu item exists
    BEGIN
        SELECT Price, IsAvailable
        INTO v_price, v_is_available
        FROM MenuItems
        WHERE ItemID = p_item_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20003, 'Menu item ' || p_item_id || ' does not exist.');
    END;

    -- 3. Check availability
    IF v_is_available = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Menu item ' || p_item_id || ' is not available.');
    END IF;

    -- 4. Verify that the customer exists
    SELECT COUNT(*)
    INTO v_customer_count
    FROM Customers
    WHERE CustomerID = p_customer_id;

    IF v_customer_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20004, 'Customer ' || p_customer_id || ' does not exist.');
    END IF;

    -- 5. Insert the order
    INSERT INTO Orders (OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status)
    VALUES (
        SEQ_ORDERS.NEXTVAL,
        p_item_id,
        p_customer_id,
        SYSDATE,
        p_quantity,
        p_quantity * v_price,
        'PLACED'
    );
END;
/

SHOW ERRORS PROCEDURE PLACE_ORDER;
