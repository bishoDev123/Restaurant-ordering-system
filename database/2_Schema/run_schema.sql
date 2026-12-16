SET SQLBLANKLINES ON
SET ECHO ON
SET FEEDBACK ON
SET SERVEROUTPUT ON
SET PAGESIZE 100
SET LINESIZE 200
SET VERIFY OFF

SPOOL schema_evidence.txt

PROMPT =====================================
PROMPT 1. CREATING TABLES
PROMPT =====================================

@01_create_tables.sql

PROMPT =====================================
PROMPT 2. ADDING CONSTRAINTS
PROMPT =====================================

@02_create_sequences.sql

PROMPT =====================================
PROMPT 4. INSERTING REFERENCE DATA
PROMPT =====================================

@03_insert_reference_data.sql

COMMIT;

PROMPT =====================================
PROMPT 5. CREATING TRIGGER
PROMPT =====================================

@04_create_trigger.sql

PROMPT =====================================
PROMPT 6. VERIFYING TABLES
PROMPT =====================================

SELECT table_name
FROM user_tables
ORDER BY table_name;

PROMPT =====================================
PROMPT 7. VERIFYING CONSTRAINTS
PROMPT =====================================

SELECT table_name, constraint_name, constraint_type, status
FROM user_constraints
WHERE table_name IN ('MENUITEMS', 'CUSTOMERS', 'ORDERS', 'ORDERS_LOG')
ORDER BY table_name, constraint_type;

PROMPT =====================================
PROMPT 8. VERIFYING SEQUENCES
PROMPT =====================================

SELECT sequence_name
FROM user_sequences
ORDER BY sequence_name;

PROMPT =====================================
PROMPT 9. VERIFYING SAMPLE DATA
PROMPT =====================================

SELECT * FROM MenuItems;
SELECT * FROM Customers;

PROMPT =====================================
PROMPT SCHEMA SETUP COMPLETED
PROMPT =====================================

SPOOL OFF