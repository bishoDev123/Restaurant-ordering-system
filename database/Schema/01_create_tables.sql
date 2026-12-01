-- Run as User 1 (the schema owner).
-- Creates the four project tables.

CREATE TABLE MenuItems (
    ItemID       NUMBER(10)
        CONSTRAINT PK_MenuItems PRIMARY KEY,
    Name         VARCHAR2(100) NOT NULL,
    Category     VARCHAR2(50)  NOT NULL,
    Price        NUMBER(10,2)  NOT NULL,
    IsAvailable  NUMBER(1)     DEFAULT 1 NOT NULL,

    CONSTRAINT CK_MenuItems_Price
        CHECK (Price > 0),

    CONSTRAINT CK_MenuItems_Available
        CHECK (IsAvailable IN (0, 1))
);

CREATE TABLE Customers (
    CustomerID  NUMBER(10)
        CONSTRAINT PK_Customers PRIMARY KEY,
    Name        VARCHAR2(100) NOT NULL,
    Phone       VARCHAR2(20)  NOT NULL,

    CONSTRAINT UQ_Customers_Phone UNIQUE (Phone)
);

CREATE TABLE Orders (
    OrderID     NUMBER(10)
        CONSTRAINT PK_Orders PRIMARY KEY,
    ItemID      NUMBER(10) NOT NULL,
    CustomerID  NUMBER(10) NOT NULL,
    OrderDate   DATE DEFAULT SYSDATE NOT NULL,
    Quantity    NUMBER(5) NOT NULL,
    Total       NUMBER(12,2) NOT NULL,
    Status      VARCHAR2(20) DEFAULT 'PLACED' NOT NULL,

    CONSTRAINT FK_Orders_MenuItems
        FOREIGN KEY (ItemID) REFERENCES MenuItems(ItemID),

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),

    CONSTRAINT CK_Orders_Quantity
        CHECK (Quantity > 0),

    CONSTRAINT CK_Orders_Total
        CHECK (Total >= 0),

    CONSTRAINT CK_Orders_Status
        CHECK (Status IN ('PLACED', 'SERVED', 'CANCELLED'))
);

CREATE TABLE Orders_LOG (
    LogID       NUMBER(10)
        CONSTRAINT PK_Orders_LOG PRIMARY KEY,
    OrderID     NUMBER(10) NOT NULL,
    ActionType  VARCHAR2(10) NOT NULL,
    ActionTime  TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL,

    CONSTRAINT CK_Orders_LOG_Action
        CHECK (ActionType IN ('INSERT', 'UPDATE'))
);

CREATE INDEX IX_Orders_ItemID ON Orders(ItemID);
CREATE INDEX IX_Orders_CustomerID ON Orders(CustomerID);

PROMPT Tables and indexes created successfully.
