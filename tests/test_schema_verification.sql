
SELECT Table_Name
FROM User_Tables
WHERE Table_Name IN ('MENUITEMS', 'CUSTOMERS', 'ORDERS', 'ORDERS_LOG')
ORDER BY Table_Name;

SELECT Constraint_Name, Table_Name, Constraint_Type, Status
FROM User_Constraints
WHERE Table_Name IN ('MENUITEMS', 'CUSTOMERS', 'ORDERS', 'ORDERS_LOG')
ORDER BY Table_Name, Constraint_Type, Constraint_Name;

SELECT Sequence_Name, Min_Value, Max_Value, Increment_By, Last_Number
FROM User_Sequences
WHERE Sequence_Name IN (
    'SEQ_MENUITEMS',
    'SEQ_CUSTOMERS',
    'SEQ_ORDERS',
    'SEQ_ORDERS_LOG'
)
ORDER BY Sequence_Name;

SELECT Trigger_Name, Status, Triggering_Event, Table_Name
FROM User_Triggers
WHERE Trigger_Name = 'TRG_ORDERS_LOG';

SELECT COUNT(*) AS Menu_Item_Count FROM MenuItems;
SELECT COUNT(*) AS Customer_Count FROM Customers;
SELECT COUNT(*) AS Order_Count FROM Orders;
SELECT COUNT(*) AS Log_Count FROM Orders_LOG;
