
CREATE OR REPLACE FUNCTION FN_MOST_ORDERED_ITEM
RETURN VARCHAR2
AS
    v_item_name MenuItems.Name%TYPE;
BEGIN
    SELECT ItemName
    INTO v_item_name
    FROM (
        SELECT
            m.Name AS ItemName,
            m.ItemID,
            SUM(o.Quantity) AS TotalQuantity,

            ROW_NUMBER() OVER (
                ORDER BY SUM(o.Quantity) DESC, m.ItemID ASC
            ) AS rn

        FROM MenuItems m
        JOIN Orders o ON m.ItemID = o.ItemID

        WHERE o.Status <> 'CANCELLED'

        GROUP BY m.ItemID, m.Name
    )
    WHERE rn = 1;

    RETURN v_item_name;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/
