INSERT INTO MenuItems (ItemID, Name, Category, Price, IsAvailable)
VALUES (1, 'Classic Burger', 'Burgers', 120.00, 1);

INSERT INTO MenuItems (ItemID, Name, Category, Price, IsAvailable)
VALUES (2, 'Cheese Burger', 'Burgers', 145.00, 1);

INSERT INTO MenuItems (ItemID, Name, Category, Price, IsAvailable)
VALUES (3, 'Margherita Pizza', 'Pizza', 180.00, 1);

INSERT INTO MenuItems (ItemID, Name, Category, Price, IsAvailable)
VALUES (4, 'Chicken Pizza', 'Pizza', 220.00, 1);

INSERT INTO MenuItems (ItemID, Name, Category, Price, IsAvailable)
VALUES (5, 'Caesar Salad', 'Salads', 95.00, 0);

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (1, 'Ahmed Hassan', '01000000001');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (2, 'Mariam Ali', '01000000002');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (3, 'Omar Samir', '01000000003');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (4, 'Nour Khaled', '01000000004');

INSERT INTO Customers (CustomerID, Name, Phone)
VALUES (5, 'Youssef Adel', '01000000005');

COMMIT;

PROMPT Reference data inserted successfully.

SELECT ItemID, Name, Category, Price, IsAvailable
FROM MenuItems
ORDER BY ItemID;

SELECT CustomerID, Name, Phone
FROM Customers
ORDER BY CustomerID;
