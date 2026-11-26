
# Database Design — Restaurant Ordering System

## 1. Overview

The Restaurant Ordering System uses an Oracle relational database to manage restaurant menu items, customers, orders, and order activity logs.

The database consists of four main tables:

- `MenuItems`: Stores restaurant menu items, their categories, prices, and availability.
- `Customers`: Stores customer information.
- `Orders`: Stores customer orders and their processing status.
- `Orders_LOG`: Records INSERT and UPDATE operations performed on the Orders table.

---

## 2. Database Tables

### 2.1 MenuItems

Stores the restaurant's menu items.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| ItemID | NUMBER | PRIMARY KEY | Unique menu item identifier |
| Name | VARCHAR2(100) | NOT NULL | Menu item name |
| Category | VARCHAR2(50) | NOT NULL | Menu category |
| Price | NUMBER(10,2) | NOT NULL | Price per item |
| IsAvailable | NUMBER(1) | NOT NULL | Availability status |

**Business Rules:**

- `ItemID` uniquely identifies each menu item.
- `Price` must be greater than zero.
- `IsAvailable` must be either 0 or 1.
- `IsAvailable = 1` means the item is available on today's menu.
- `IsAvailable = 0` means the item is unavailable.

### 2.2 Customers

Stores restaurant customer information.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| CustomerID | NUMBER | PRIMARY KEY | Unique customer identifier |
| Name | VARCHAR2(100) | NOT NULL | Customer name |
| Phone | VARCHAR2(20) | NOT NULL | Customer phone number |

**Business Rules:**

- `CustomerID` uniquely identifies each customer.
- Customer names and phone numbers cannot be NULL.

### 2.3 Orders

Stores customer orders and their processing information.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| OrderID | NUMBER | PRIMARY KEY | Unique order identifier |
| ItemID | NUMBER | FOREIGN KEY, NOT NULL | References MenuItems(ItemID) |
| CustomerID | NUMBER | FOREIGN KEY, NOT NULL | References Customers(CustomerID) |
| OrderDate | DATE | NOT NULL | Date and time the order was placed |
| Quantity | NUMBER | NOT NULL | Number of ordered items |
| Total | NUMBER(10,2) | NOT NULL | Total order value |
| Status | VARCHAR2(20) | NOT NULL | Current order status |

**Foreign Keys:**

- `ItemID` references `MenuItems(ItemID)`.
- `CustomerID` references `Customers(CustomerID)`.

**Business Rules:**

- `Quantity` must be greater than zero.
- `Total` must equal `Quantity * MenuItems.Price` at the time the order is placed.
- `Status` must be one of the following:

| Status | Description |
|---|---|
| PLACED | Order has been placed and is waiting to be prepared. |
| SERVED | Order has been completed and served. |
| CANCELLED | Order has been cancelled. |

- New orders created through `PLACE_ORDER` must have the status `PLACED`.
- Cancelled orders must be excluded from all three database function calculations.

**Important:** The `Total` value is stored in Orders rather than calculated dynamically. It represents the price at the time of ordering, so later menu price changes do not alter historical order totals.

### 2.4 Orders_LOG

Stores a record of INSERT and UPDATE operations performed on Orders.

| Column | Data Type | Constraints | Description |
|---|---|---|---|
| LogID | NUMBER | PRIMARY KEY | Unique log record identifier |
| OrderID | NUMBER | NOT NULL | ID of the affected order |
| ActionType | VARCHAR2(10) | NOT NULL | Type of operation performed |
| ActionTime | DATE | NOT NULL | Date and time of the operation |

**Business Rules:**

- `LogID` uniquely identifies each log record.
- `ActionType` must be either `INSERT` or `UPDATE`.
- `ActionTime` records when the operation occurred.
- An Oracle trigger on Orders automatically inserts log records.
- Both INSERT and UPDATE operations must be logged.
- DELETE operations are not required to be logged.

---

## 3. Database Relationships

The database contains the following relationships:

### Customers → Orders

- One customer can have multiple orders.
- Each order belongs to exactly one customer.
- Relationship: One-to-Many (1:N).

### MenuItems → Orders

- One menu item can appear in multiple orders.
- Each order references exactly one menu item.
- Relationship: One-to-Many (1:N).

### Orders → Orders_LOG

- One order can have multiple log records.
- Each log record references an affected order through `OrderID`.
- Relationship: One-to-Many (1:N).

**Note:** `Orders_LOG.OrderID` is intentionally not defined as a foreign key. This allows historical log records to remain available independently of the original order record.

---

## 4. Database Sequences

The following Oracle sequences will be used to generate unique identifiers.

| Sequence | Associated Table | Column |
|---|---|---|
| SEQ_MENUITEMS | MenuItems | ItemID |
| SEQ_CUSTOMERS | Customers | CustomerID |
| SEQ_ORDERS | Orders | OrderID |
| SEQ_ORDERS_LOG | Orders_LOG | LogID |

Each sequence should generate unique values for its associated primary key.

---

## 5. Database Constraints

The following constraints must be implemented:

| Table | Constraint | Rule |
|---|---|---|
| MenuItems | PRIMARY KEY | ItemID must be unique. |
| MenuItems | NOT NULL | Name, Category, Price, IsAvailable cannot be NULL. |
| MenuItems | CHECK | Price > 0. |
| MenuItems | CHECK | IsAvailable IN (0, 1). |
| Customers | PRIMARY KEY | CustomerID must be unique. |
| Customers | NOT NULL | Name and Phone cannot be NULL. |
| Orders | PRIMARY KEY | OrderID must be unique. |
| Orders | FOREIGN KEY | ItemID references MenuItems(ItemID). |
| Orders | FOREIGN KEY | CustomerID references Customers(CustomerID). |
| Orders | NOT NULL | ItemID, CustomerID, OrderDate, Quantity, Total, Status cannot be NULL. |
| Orders | CHECK | Quantity > 0. |
| Orders | CHECK | Total >= 0. |
| Orders | CHECK | Status IN ('PLACED', 'SERVED', 'CANCELLED'). |
| Orders_LOG | PRIMARY KEY | LogID must be unique. |
| Orders_LOG | NOT NULL | OrderID, ActionType, ActionTime cannot be NULL. |
| Orders_LOG | CHECK | ActionType IN ('INSERT', 'UPDATE'). |

---

## 6. Database Objects

The following database objects must be implemented.

### 6.1 Functions

| Function | Input | Return Value |
|---|---|---|
| AVG_ORDER_TOTAL | Menu Category | Average order total for the category |
| CUSTOMER_TOTAL_SPENDING | CustomerID | Total spending by the customer |
| MOST_ORDERED_ITEM | None | Name of the most ordered menu item |

**Function Rules:**

- Cancelled orders must be excluded from all calculations.
- Average Order Total uses the average of the stored Orders.Total values.
- Customer Total Spending calculates the sum of the customer's non-cancelled order totals.
- Most Ordered Item calculates the sum of Quantity grouped by ItemID.
- If multiple items have the same highest quantity, the lowest ItemID will be selected.
- If no matching orders exist, the functions should return NULL for average and most ordered item, and 0 for customer spending.

### 6.2 Stored Procedure

**Procedure:** `PLACE_ORDER`

**Parameters:**

| Parameter | Type | Description |
|---|---|---|
| p_item_id | NUMBER | Menu item identifier |
| p_customer_id | NUMBER | Customer identifier |
| p_quantity | NUMBER | Number of items ordered |

**Behavior:**

1. Validate the supplied quantity.
2. Verify that the menu item exists.
3. Check whether the menu item is available.
4. Raise application error `-20001` if the item is unavailable.
5. Verify that the customer exists.
6. Calculate the order total using the menu item's current price.
7. Insert the order with:
   - OrderDate = SYSDATE
   - Quantity = p_quantity
   - Total = p_quantity * Price
   - Status = 'PLACED'

The procedure must demonstrate successful execution and the required failure cases.

### 6.3 Trigger

**Trigger:** `TRG_ORDERS_LOG`

**Table:** Orders

**Events:**
- AFTER INSERT
- AFTER UPDATE

**Behavior:**

Whenever an INSERT or UPDATE operation occurs on Orders:

1. Retrieve the affected OrderID.
2. Determine the operation type.
3. Generate a new LogID using SEQ_ORDERS_LOG.
4. Set ActionTime to SYSDATE.
5. Insert the corresponding record into Orders_LOG.

### 6.4 Views

**View 1: V_Orders_DETAILS**

Displays:
- OrderID
- OrderDate
- Quantity
- Total
- Status
- Customer Name
- Menu Item Name
- Category

The view joins Orders, Customers, and MenuItems.

**View 2: V_Orders_SUMMARY**

Displays:
- Menu Category
- Number of Orders
- Total Sales

The view groups orders by MenuItems.Category.

Cancelled orders should be excluded from Total Sales. The order count should include all order statuses unless the instructor specifies otherwise.

### 6.5 Reporting Block

A PL/SQL block must use a Cursor FOR LOOP over a joined query.

It must display:
- Customer Name
- Menu Item Name
- Category
- Order Date
- Quantity
- Total

An IF / ELSIF statement must determine the displayed status label:

| Status | Output |
|---|---|
| PLACED | In kitchen |
| SERVED | Served |
| CANCELLED | Cancelled |

### 6.6 Additional Analytical Query

Create an additional SQL query that joins at least two project tables.

Suggested implementation:

Display each menu category with:
- Number of orders.
- Total sales.

Sort the results by total sales in descending order.

The query must provide useful information and must not simply repeat V_Orders_DETAILS.

---

## 7. Initial Reference Data Requirements

The database must contain sufficient reference data to test all implemented objects.

Minimum requirements:

| Table | Minimum Records | Inserted By |
|---|---:|---|
| MenuItems | 5 | User 1 |
| Customers | 5 | User 1 |
| Orders | 5 | User 2 |

The shared test dataset should include:

- At least two different menu categories.
- At least one available menu item.
- At least one unavailable menu item.
- Multiple orders for the same menu item.
- Different order quantities.
- Different order totals.
- At least one order with each status: PLACED, SERVED and CANCELLED.

The dataset must support meaningful function results, procedure demonstrations, views and reporting.

---

## 8. Concurrency Requirements

### 8.1 Blocking Demonstration

The blocking demonstration requires three independent database sessions.

**Session 1 — User 1:**
- Update an Orders record.
- Do not commit the transaction.

**Session 2 — User 2:**
- Update the same Orders record.
- Demonstrate that the statement waits for Session 1.

**Session 3 — Monitoring:**
- Identify the blocking session.
- Identify the waiting session.
- Display the SID and SERIAL# of both sessions.

### 8.2 Deadlock Demonstration

The deadlock demonstration requires two independent database sessions.

**Session 1:**
1. Update a row in Orders.
2. Attempt to update a row in MenuItems.

**Session 2:**
1. Update a row in MenuItems.
2. Attempt to update a row in Orders.

The operations must create a circular wait.

Demonstrate the Oracle error:

`ORA-00060: deadlock detected while waiting for resource`

---

## 9. Naming Conventions

Use the following naming conventions throughout the project.

| Object Type | Naming Convention | Example |
|---|---|---|
| Tables | PascalCase | MenuItems |
| Primary Keys | PK_TABLE | PK_Orders |
| Foreign Keys | FK_TABLE_REFERENCE | FK_Orders_MenuItems |
| Check Constraints | CK_TABLE_RULE | CK_Orders_Quantity |
| Sequences | SEQ_TABLE | SEQ_ORDERS |
| Functions | Descriptive uppercase | AVG_ORDER_TOTAL |
| Procedures | Descriptive uppercase | PLACE_ORDER |
| Triggers | TRG_TABLE_ACTION | TRG_ORDERS_LOG |
| Views | V_Description | V_Orders_DETAILS |

All teammates must use the same table names, column names, sequence names, and database object interfaces.

---

## 10. Implementation Notes

- Oracle SQL and PL/SQL must be used.
- All scripts must be compatible with the team's agreed Oracle environment.
- SQL object creation scripts must be separate from testing scripts.
- Database object owners and privileges must follow the assignment's General Rules.
- Transactions should be controlled explicitly during concurrency demonstrations.
- Functions and procedures should not commit transactions automatically.
- The trigger should use the appropriate sequence to generate log identifiers.
- All implementations must be tested against the shared reference dataset.

**Important:** Any modification to this database design must be agreed upon by the team and documented before implementation.
