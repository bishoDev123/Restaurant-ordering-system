CREATE OR REPLACE VIEW V_Orders_SUMMARY AS
SELECT 
    m.Category,
    COUNT(o.OrderID) AS NumberOfOrders,
    SUM(o.Total) AS TotalSales
FROM Orders o
JOIN MenuItems m ON o.ItemID = m.ItemID
WHERE o.Status <> 'CANCELLED'
GROUP BY m.Category;

SELECT * FROM V_Orders_SUMMARY;