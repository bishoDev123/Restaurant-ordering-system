-- Run as MANAGER (or DBA) to modify USER2.
-- Enter a new strong password interactively; do not place credentials in source control.
SET VERIFY OFF
ACCEPT user2_new_password CHAR PROMPT 'New password for USER2: ' HIDE

ALTER USER USER2 IDENTIFIED BY "&user2_new_password" ACCOUNT UNLOCK;

UNDEFINE user2_new_password

PROMPT === Current session identity (run in the session being documented) ===
SELECT USER AS USERNAME,
       SYS_CONTEXT('USERENV', 'SID') AS SID,
       (SELECT SERIAL# FROM V$SESSION
         WHERE SID = SYS_CONTEXT('USERENV', 'SID')) AS SERIAL#
FROM DUAL;

-- V$SESSION access may be restricted. If the query errors, run as DBA:
-- SELECT SID, SERIAL#, USERNAME FROM V$SESSION WHERE USERNAME = 'USER2';
