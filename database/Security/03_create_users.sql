-- Run as MANAGER after scripts 01 and 02.
-- Replace the default usernames if the team uses different names.
SET VERIFY OFF
ACCEPT user1_password CHAR PROMPT 'Password for USER1: ' HIDE
ACCEPT user2_password CHAR PROMPT 'Password for USER2: ' HIDE

CREATE USER USER1 IDENTIFIED BY "&user1_password"
  DEFAULT TABLESPACE USERS
  TEMPORARY TABLESPACE TEMP
  QUOTA 100M ON USERS;

CREATE USER USER2 IDENTIFIED BY "&user2_password"
  DEFAULT TABLESPACE USERS
  TEMPORARY TABLESPACE TEMP
  QUOTA 0 ON USERS;

GRANT RESTAURANT_APP_ROLE TO USER1;
GRANT CREATE SESSION TO USER2;

-- ADMIN OPTION: USER1 received CREATE SESSION from MANAGER WITH ADMIN OPTION,
-- so USER1 can delegate that system privilege to USER2.
-- USER2 receives CREATE SESSION directly; see 04 for ADMIN OPTION demo.
GRANT CREATE SESSION TO USER2;

UNDEFINE user1_password
UNDEFINE user2_password
PROMPT USER1 and USER2 created. Continue as MANAGER with 04_grant_privileges.sql.
