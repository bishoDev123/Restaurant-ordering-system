# Project Requirements

## 1. Database Administration and Security

The project must demonstrate Oracle database administration using the following users:

- DBA: Responsible for creating the Manager and custom Role.
- Manager: Responsible for creating User 1 and User 2 and granting the required privileges.
- User 1: Database owner responsible for creating the project tables and database objects.
- User 2: Data entry user responsible for inserting order records.

The implementation must demonstrate:

- System Privileges.
- Object Privileges.
- ADMIN OPTION.
- GRANT OPTION.
- Privilege verification using Oracle data dictionary views.
- User modification using ALTER USER.
- Current session username, SID and SERIAL#.

User 2 must have UPDATE privileges on Orders and MenuItems for the concurrency demonstrations.

The exact privileges must follow General Rules, Section 2.

## 2. Database Schema

The database must contain:

### MenuItems
Stores the restaurant menu.

Minimum reference data: 5 records.

### Customers
Stores customer information.

Minimum reference data: 5 records.

### Orders
Stores customer orders.

Minimum reference data: 5 valid records inserted by User 2.

### Orders_LOG
Stores records of INSERT and UPDATE operations performed on Orders.

The database must include the required sequences, primary keys, foreign keys and constraints.

All applicable constraints must follow General Rules, Section 3.

## 3. Database Functions

Three functions must be implemented:

1. Average Order Total for a given Menu Category.
2. Total Spending for a given Customer.
3. Most Ordered Menu Item by total quantity, returning the item Name.

Cancelled orders must be excluded from these calculations.

The exact function rules must follow General Rules, Section 4.

## 4. Stored Procedure

Implement:

PLACE_ORDER(p_item_id, p_customer_id, p_quantity)

The procedure must:

1. Verify menu item availability.
2. Raise application error -20001 if the item is unavailable.
3. Insert an order when the item is available.
4. Set OrderDate to SYSDATE.
5. Calculate Total as Quantity multiplied by Price.
6. Set Status to PLACED.
7. Validate the supplied quantity and referenced records.

Demonstrate successful and failing executions according to the assignment and General Rules.

## 5. Reporting

Create a PL/SQL reporting block using:

- A Cursor FOR LOOP.
- A joined query.
- An IF / ELSIF statement.

Display:

- Customer Name.
- Menu Item Name.
- Category.
- Order Date.
- Quantity.
- Total.

Display a different label according to order status:

| Status | Display Label |
|---|---|
| PLACED | In kitchen |
| SERVED | Served |
| CANCELLED | Cancelled |

## 6. Additional SQL Query

Create an additional SQL query joining at least two project tables.

Suggested implementation:

Display menu categories, number of orders and total sales, ordered by highest sales first.

This query must not simply duplicate V_Orders_DETAILS.

## 7. Views

Create the following views:

### V_Orders_DETAILS

Displays order information together with:

- Customer Name.
- Menu Item Name.
- Category.

### V_Orders_SUMMARY

Displays:

- Number of orders per Menu Category.
- Total order value per Menu Category.

## 8. Concurrency

### Blocking

Demonstrate:

1. User 1 updates an Orders record without committing.
2. User 2 attempts to update the same record and waits.
3. A third session identifies the blocking and waiting sessions by SID and SERIAL#.

### Deadlock

Demonstrate a deadlock involving Orders and MenuItems.

Show the Oracle error ORA-00060.

Follow General Rules, Section 5.

## 9. Trigger

Create a trigger on Orders that logs every INSERT and UPDATE into Orders_LOG.

The log table must contain:

- LogID.
- OrderID.
- ActionType.
- ActionTime.

Demonstrate one INSERT and one UPDATE and display the resulting log records.