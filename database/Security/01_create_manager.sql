-- Run as DBA (SYS or an authorized account).
-- Set a strong password when prompted. Never commit real credentials.
SET VERIFY OFF
ACCEPT manager_password CHAR PROMPT 'Password for MANAGER: ' HIDE

CREATE USER MANAGER IDENTIFIED BY "&manager_password"
  DEFAULT TABLESPACE USERS
  TEMPORARY TABLESPACE TEMP
  QUOTA 0 ON USERS;

GRANT CREATE SESSION, CREATE USER, CREATE ROLE TO MANAGER;
-- ADMIN OPTION demonstration: MANAGER can delegate CREATE SESSION.
GRANT CREATE SESSION TO MANAGER WITH ADMIN OPTION;

UNDEFINE manager_password
PROMPT Manager account created. Continue with 02_create_role.sql as DBA.
