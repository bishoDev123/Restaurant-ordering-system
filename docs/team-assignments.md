# Team Assignments

## Team Structure

The project is divided into six independent issues.

Each teammate is responsible for implementing, testing, documenting and submitting their assigned work.

## Issue #1 — Database Administration and Security

**Assigned to:** TBD

**Files:** `database/01_security/`

**Requirements:**
- Create Manager and custom Role.
- Create User 1 and User 2 through Manager.
- Grant required privileges.
- Demonstrate ADMIN OPTION and GRANT OPTION.
- Verify privileges through the data dictionary.
- Modify User 2 using ALTER USER.
- Display username, SID and SERIAL#.

**Deliverables:**
- SQL scripts.
- Privilege verification output.
- Execution evidence.

## Issue #2 — Database Schema, Seed Data and Trigger

**Assigned to:** TBD

**Files:** `database/02_schema/`

**Requirements:**
- Create all project tables.
- Create sequences.
- Implement primary keys, foreign keys and constraints.
- Insert at least five MenuItems.
- Insert at least five Customers.
- Coordinate with User 2 to insert at least five Orders.
- Implement Orders logging trigger.

**Deliverables:**
- Table creation scripts.
- Sequence scripts.
- Reference data scripts.
- Trigger script.
- Trigger testing output.

## Issue #3 — Database Functions

**Assigned to:** TBD

**Files:** `database/03_functions/`

**Requirements:**
- Average Order Total by Category.
- Customer Total Spending.
- Most Ordered Menu Item by Quantity.
- Exclude cancelled orders.
- Test valid and edge-case inputs.

**Deliverables:**
- Three function scripts.
- Test script.
- Execution evidence.

## Issue #4 — PLACE_ORDER Stored Procedure

**Assigned to:** TBD

**Files:** `database/04_procedures/`

**Requirements:**
- Implement PLACE_ORDER.
- Validate menu item availability.
- Raise -20001 for unavailable items.
- Validate quantity and referenced records.
- Calculate order total.
- Insert orders with the correct date and status.
- Demonstrate successful and failing calls.

**Deliverables:**
- Procedure script.
- Test script.
- Execution evidence.

## Issue #5 — Reports, Views and Analytical Queries

**Assigned to:** TBD

**Files:** `database/05_reporting/`

**Requirements:**
- Cursor FOR LOOP reporting block.
- IF / ELSIF status handling.
- Additional analytical SQL query.
- V_Orders_DETAILS.
- V_Orders_SUMMARY.

**Deliverables:**
- Reporting script.
- Analytical query.
- Two view creation scripts.
- Execution evidence.

## Issue #6 — Blocking and Deadlock Demonstrations

**Assigned to:** TBD

**Files:** `database/06_concurrency/`

**Requirements:**
- Demonstrate blocking between User 1 and User 2.
- Identify blocking and waiting sessions.
- Demonstrate deadlock between Orders and MenuItems.
- Capture ORA-00060.

**Deliverables:**
- Session scripts.
- Execution instructions.
- Screenshots or output evidence.

## General Submission Rules

Every teammate must:

1. Work on their assigned GitHub branch.
2. Follow the shared database design.
3. Keep SQL creation scripts separate from testing scripts.
4. Test their implementation.
5. Include meaningful execution evidence.
6. Document any special execution instructions.
7. Submit a Pull Request for review.

No teammate should independently change shared table structures or agreed interfaces without team approval.