
CREATE OR REPLACE FUNCTION FN_CUSTOMER_TOTAL_SPENDING (
    p_customer_id Customers.CustomerID%TYPE
)
RETURN NUMBER
AS
    v_total_spending NUMBER;
BEGIN
    SELECT NVL(SUM(Total), 0)
    INTO v_total_spending
    FROM Orders
    WHERE CustomerID = p_customer_id
      AND Status <> 'CANCELLED';

    RETURN v_total_spending;
END;
/
