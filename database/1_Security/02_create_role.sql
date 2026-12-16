-- Run as DBA (SYS or an authorized account).
-- Application role for the schema owner. Keep object privileges separate.
CREATE ROLE RESTAURANT_APP_ROLE;

GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE,
      CREATE PROCEDURE, CREATE TRIGGER, CREATE VIEW
TO RESTAURANT_APP_ROLE;

-- Manager receives the custom role and can assign it to project users.
GRANT RESTAURANT_APP_ROLE TO MANAGER WITH ADMIN OPTION;

PROMPT Custom role created and granted to MANAGER.
