-- ==========================================
-- Part I: Blocking Monitor
-- Session 3
-- ==========================================

SELECT
    Blocking.SID AS Blocking_SID,
    Blocking.SERIAL# AS Blocking_SERIAL,
    Waiting.SID AS Waiting_SID,
    Waiting.SERIAL# AS Waiting_SERIAL,
    Waiting.EVENT,
    Waiting.SECONDS_IN_WAIT
FROM V$SESSION Waiting
JOIN V$SESSION Blocking
    ON Waiting.BLOCKING_SESSION = Blocking.SID
WHERE Waiting.BLOCKING_SESSION_STATUS = 'VALID';
