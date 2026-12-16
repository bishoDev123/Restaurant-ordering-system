-- Run as USER1 (schema owner) AFTER database/Schema scripts complete.
-- Change USER2 if the team chose another account name.
GRANT SELECT ON MenuItems TO USER2;
GRANT SELECT ON Customers TO USER2;
GRANT INSERT, SELECT, UPDATE ON Orders TO USER2;
GRANT UPDATE ON MenuItems TO USER2;
GRANT SELECT ON SEQ_ORDERS TO USER2;

-- Object privilege with GRANT OPTION: USER2 can delegate SELECT on Orders.
-- Keep this only if the instructor expects a live onward-grant demonstration.
GRANT SELECT ON Orders TO USER2 WITH GRANT OPTION;

PROMPT Required USER2 object privileges granted.
