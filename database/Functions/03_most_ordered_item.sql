
CREATE OR REPLACE FUNCTION FN_MOST_ORDERED_ITEM
RETURN VARCHAR2
AS
    v_item_name MenuItems.Name%TYPE;
BEGIN
    SELECT m.Name
    INTO v_item_name
    FROM MenuItems m, Orders o
    WHERE m.ItemID = o.ItemID
      AND o.Status <> 'CANCELLED'
    GROUP BY m.ItemID, m.Name
    HAVING SUM(o.Quantity) = (
        SELECT MAX(SUM(Quantity))
        FROM Orders
        WHERE Status <> 'CANCELLED'
        GROUP BY ItemID
    );

    RETURN v_item_name;
END;
/
