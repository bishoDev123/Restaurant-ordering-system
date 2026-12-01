-- HANDOFF NOTE FOR MEMBER 1 — NOT PART OF MEMBER 2'S OWNER-SIDE SETUP.
-- Run as the schema owner (User 1) AFTER the tables and sequences exist.
-- Replace USER2 with the exact User 2 username created by the Manager.
-- These are the minimum grants needed for the supplied User 2 insert example
-- and the assignment's requested UPDATE demonstrations.

GRANT SELECT ON MenuItems TO USER2;
GRANT SELECT ON Customers TO USER2;
GRANT INSERT, SELECT, UPDATE ON Orders TO USER2;
GRANT UPDATE ON MenuItems TO USER2;
GRANT SELECT ON SEQ_ORDERS TO USER2;

-- The assignment may require additional privileges for other demonstrations.
-- Member 1 must compare these grants against the complete General Rules.
