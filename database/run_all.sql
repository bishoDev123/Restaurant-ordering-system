-- Application Object Installation Script
-- Execute as User 1.
-- Security setup must be completed separately.

SET SERVEROUTPUT ON;

PROMPT =========================================
PROMPT CREATING DATABASE SCHEMA
PROMPT =========================================

@@02_schema/01_create_tables.sql
@@02_schema/02_create_sequences.sql
@@02_schema/03_create_constraints.sql
@@02_schema/04_insert_reference_data.sql
@@02_schema/05_create_trigger.sql

PROMPT =========================================
PROMPT CREATING FUNCTIONS
PROMPT =========================================

@@03_functions/01_avg_order_total.sql
@@03_functions/02_customer_total_spending.sql
@@03_functions/03_most_ordered_item.sql

PROMPT =========================================
PROMPT CREATING STORED PROCEDURE
PROMPT =========================================

@@04_procedures/01_place_order.sql

PROMPT =========================================
PROMPT CREATING REPORTING OBJECTS
PROMPT =========================================

@@05_reporting/01_orders_report.sql
@@05_reporting/02_analytical_query.sql
@@05_reporting/03_orders_details_view.sql
@@05_reporting/04_orders_summary_view.sql

PROMPT =========================================
PROMPT INSTALLATION COMPLETED
PROMPT =========================================

-- Check for compilation errors separately.
SHOW ERRORS;
