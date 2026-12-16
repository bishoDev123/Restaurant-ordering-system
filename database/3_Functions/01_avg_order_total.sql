
CREATE OR REPLACE FUNCTION FN_AVG_ORDER_TOTAL (
    p_category MenuItems.Category%TYPE
)
RETURN NUMBER
AS
    v_avg_total NUMBER;
BEGIN
    SELECT AVG(o.Total)
    INTO v_avg_total
    FROM Orders o, MenuItems m
    WHERE o.ItemID = m.ItemID
      AND m.Category = p_category
      AND o.Status <> 'CANCELLED';

    RETURN v_avg_total;
END;
/
