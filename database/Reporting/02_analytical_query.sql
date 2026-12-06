SELECT 
    c.Name AS CustomerName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(o.Quantity) AS TotalItems,
    SUM(o.Total) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.Status <> 'CANCELLED'
GROUP BY c.CustomerID, c.Name
ORDER BY TotalSpent DESC;