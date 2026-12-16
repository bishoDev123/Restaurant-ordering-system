
-- ==========================================
-- Blocking and Deadlock Demo Schema
-- Run as SYSTEM in FREEPDB1
-- ==========================================

-- Create the dedicated schema
CREATE USER BLOCKING_DEMO
IDENTIFIED BY "BlockingDemo123";

GRANT CREATE SESSION, CREATE TABLE
TO BLOCKING_DEMO;

ALTER USER BLOCKING_DEMO
QUOTA UNLIMITED ON USERS;

-- Allow the monitoring session to inspect
-- active database sessions
GRANT SELECT ON SYS.V_$SESSION
TO BLOCKING_DEMO;

-- ==========================================
-- Create MenuItems
-- ==========================================

CREATE TABLE BLOCKING_DEMO.MenuItems (
    ItemID NUMBER(10) PRIMARY KEY,
    Name VARCHAR2(100) NOT NULL,
    Price NUMBER(10,2) NOT NULL,
    CONSTRAINT CK_DEMO_ITEM_PRICE CHECK (Price > 0)
);

-- ==========================================
-- Create Orders
-- ==========================================

CREATE TABLE BLOCKING_DEMO.Orders (
    OrderID NUMBER(10) PRIMARY KEY,
    ItemID NUMBER(10) NOT NULL,
    Quantity NUMBER(5) NOT NULL,
    Total NUMBER(12,2) NOT NULL,

    CONSTRAINT FK_DEMO_ORDER_ITEM
        FOREIGN KEY (ItemID)
        REFERENCES BLOCKING_DEMO.MenuItems(ItemID),

    CONSTRAINT CK_DEMO_ORDER_QUANTITY
        CHECK (Quantity > 0),

    CONSTRAINT CK_DEMO_ORDER_TOTAL
        CHECK (Total >= 0)
);

-- ==========================================
-- Insert demonstration data
-- ==========================================

INSERT INTO BLOCKING_DEMO.MenuItems
    (ItemID, Name, Price)
VALUES
    (1, 'Classic Burger', 120);

INSERT INTO BLOCKING_DEMO.Orders
    (OrderID, ItemID, Quantity, Total)
VALUES
    (100, 1, 2, 240);

COMMIT;

-- ==========================================
-- Verify setup
-- ==========================================

SELECT * FROM BLOCKING_DEMO.MenuItems;
SELECT * FROM BLOCKING_DEMO.Orders;

SELECT OWNER, TABLE_NAME
FROM ALL_TABLES
WHERE OWNER = 'BLOCKING_DEMO';
