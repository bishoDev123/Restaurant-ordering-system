
CREATE OR REPLACE TRIGGER TRG_Orders_Log
AFTER INSERT OR UPDATE ON Orders
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        INSERT INTO Orders_LOG (LogID, OrderID, ActionType, ActionTime)
        VALUES (
            SEQ_ORDERS_LOG.NEXTVAL,
            :NEW.OrderID,
            'INSERT',
            SYSTIMESTAMP
        );
    ELSIF UPDATING THEN
        INSERT INTO Orders_LOG (LogID, OrderID, ActionType, ActionTime)
        VALUES (
            SEQ_ORDERS_LOG.NEXTVAL,
            :NEW.OrderID,
            'UPDATE',
            SYSTIMESTAMP
        );
    END IF;
END;
/

SHOW ERRORS TRIGGER TRG_Orders_Log;

PROMPT Trigger created. Verify with:
PROMPT SELECT * FROM USER_TRIGGERS WHERE TRIGGER_NAME = 'TRG_ORDERS_LOG';
