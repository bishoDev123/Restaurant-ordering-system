-- Run as MANAGER after USER1 and USER2 exist.
-- ADMIN OPTION demonstration: USER1 may delegate CREATE SESSION to USER2.
GRANT CREATE SESSION TO USER1 WITH ADMIN OPTION;
GRANT CREATE SESSION TO USER2;

-- To demonstrate the delegation live, connect as USER1 and run:
--   GRANT CREATE SESSION TO USER2;
--
-- USER1 owns the application schema and creates the project tables/sequences.
-- Run the following object grants as USER1 AFTER database/Schema scripts complete:
--   GRANT SELECT ON MenuItems TO USER2;
--   GRANT SELECT ON Customers TO USER2;
--   GRANT INSERT, SELECT, UPDATE ON Orders TO USER2;
--   GRANT UPDATE ON MenuItems TO USER2;
--   GRANT SELECT ON SEQ_ORDERS TO USER2;
--
-- GRANT OPTION demonstration (run as USER1 after Orders exists):
--   GRANT SELECT ON Orders TO USER2 WITH GRANT OPTION;
-- This lets USER2 grant that SELECT object privilege onward.
-- The combined object-grant script is HANDOFF_GRANTS_FOR_GEORGE.sql.
PROMPT Manager-side grants complete. Run HANDOFF_GRANTS_FOR_GEORGE.sql as USER1 after schema creation.
