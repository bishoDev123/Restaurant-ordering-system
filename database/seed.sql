INSERT INTO Orders
    (OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status)
VALUES
    (SEQ_ORDERS.NEXTVAL, 1, 1, SYSDATE, 2, 240, 'SERVED');

INSERT INTO Orders
    (OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status)
VALUES
    (SEQ_ORDERS.NEXTVAL, 2, 1, SYSDATE, 1, 145, 'PLACED');

INSERT INTO Orders
    (OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status)
VALUES
    (SEQ_ORDERS.NEXTVAL, 3, 2, SYSDATE, 3, 540, 'SERVED');

INSERT INTO Orders
    (OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status)
VALUES
    (SEQ_ORDERS.NEXTVAL, 1, 3, SYSDATE, 1, 120, 'CANCELLED');

INSERT INTO Orders
    (OrderID, ItemID, CustomerID, OrderDate, Quantity, Total, Status)
VALUES
    (SEQ_ORDERS.NEXTVAL, 4, 2, SYSDATE, 2, 440, 'PLACED');

COMMIT;