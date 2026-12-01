# Member 2 — Database Schema & Trigger

This package establishes the shared schema contract for the Restaurant Ordering System.

## Important: shared schema contract

All team members must use these exact names:

### `MENUITEMS`
| Column | Type | Notes |
|---|---|---|
| ITEMID | NUMBER(10) | Primary key |
| NAME | VARCHAR2(100) | Required |
| CATEGORY | VARCHAR2(50) | Required |
| PRICE | NUMBER(10,2) | Required; must be greater than 0 |
| ISAVAILABLE | NUMBER(1) | Required; 1 = available, 0 = unavailable |

### `CUSTOMERS`
| Column | Type | Notes |
|---|---|---|
| CUSTOMERID | NUMBER(10) | Primary key |
| NAME | VARCHAR2(100) | Required |
| PHONE | VARCHAR2(20) | Required and unique |

### `ORDERS`
| Column | Type | Notes |
|---|---|---|
| ORDERID | NUMBER(10) | Primary key |
| ITEMID | NUMBER(10) | Foreign key to MENUITEMS.ITEMID |
| CUSTOMERID | NUMBER(10) | Foreign key to CUSTOMERS.CUSTOMERID |
| ORDERDATE | DATE | Required |
| QUANTITY | NUMBER(5) | Required; greater than 0 |
| TOTAL | NUMBER(12,2) | Required; cannot be negative |
| STATUS | VARCHAR2(20) | PLACED, SERVED, or CANCELLED |

### `ORDERS_LOG`
| Column | Type | Notes |
|---|---|---|
| LOGID | NUMBER(10) | Primary key |
| ORDERID | NUMBER(10) | ID of the affected order; deliberately no FK |
| ACTIONTYPE | VARCHAR2(10) | INSERT or UPDATE |
| ACTIONTIME | TIMESTAMP | Time the trigger recorded the change |

## Sequences

- `SEQ_MENUITEMS`
- `SEQ_CUSTOMERS`
- `SEQ_ORDERS`
- `SEQ_ORDERS_LOG`

Seed data uses IDs 1–5. The sequences start at 6.

## Execution order

Connect as **User 1**, the schema owner, and run:

1. `01_create_tables.sql`
2. `02_create_sequences.sql`
3. `03_insert_reference_data.sql`
4. `04_create_trigger.sql`

Optional development data:
5. `05_optional_dev_orders.sql`

The optional development orders are for teammates to test functions, reports and views. They do **not** replace the assignment requirement that User 2 must insert at least five valid Orders rows. Member 1 should arrange the required grants and have User 2 perform that demonstration separately.

Run scripts from this directory using SQL*Plus or SQLcl, for example:

```sql
@01_create_tables.sql
```

Enable output in SQL*Plus:

```sql
SET SERVEROUTPUT ON;
SET FEEDBACK ON;
```

## How other members should use the schema

- Member 3: join `ORDERS` to `MENUITEMS` using `ITEMID`; exclude `STATUS = 'CANCELLED'` from function calculations.
- Member 4: insert into `ORDERS`; obtain the item price from `MENUITEMS`; calculate `TOTAL = quantity * price`.
- Member 5: join `ORDERS`, `CUSTOMERS`, and `MENUITEMS`; use the exact column names above.
- Member 6: use `ORDERS` and `MENUITEMS` for the locking/deadlock demonstrations.

## Important design notes

- Oracle stores unquoted identifiers in uppercase. Write ordinary unquoted names in SQL; case does not matter.
- `TOTAL` is stored at order time so a later menu price change does not rewrite historical order totals.
- A normal `CHECK` constraint cannot validate `ORDERS.TOTAL = ORDERS.QUANTITY * MENUITEMS.PRICE`, because that calculation depends on another table. The procedure/insert logic must calculate it.
- `ORDERS_LOG.ORDERID` intentionally has no foreign key, so the audit record is not dependent on the continued existence of the original order.
- The trigger records every INSERT and every UPDATE statement affecting a row in `ORDERS`.
- These scripts create new objects; they are not destructive reset scripts. Do not rerun table/sequence creation scripts over existing objects.

## Handoff to Member 1 (security)

After these objects exist, Member 1 should review `HANDOFF_GRANTS_FOR_MEMBER1.sql`.
It is a grant checklist/template, not a replacement for Member 1's complete security
requirements. Replace `USER2` with the actual User 2 username. The User 2 example
script assumes the owner schema is named `USER1`; replace that qualifier too.
