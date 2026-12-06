CREATE OR REPLACE VIEW V_Orders_DETAILS AS
SELECT 
    o.OrderID,
    c.Name AS CustomerName,
    m.Name AS ItemName,
    m.Category,
    o.OrderDate,
    o.Quantity,
    o.Total,
    o.Status
FROM Orders o
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN MenuItems m ON o.ItemID = m.ItemID;

SELECT * FROM V_Orders_DETAILS;