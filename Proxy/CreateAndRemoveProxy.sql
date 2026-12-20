-- 2026-12-20 v2: Match grant, revoke and verification. Preview by default.
-- SQL*Plus as a DBA. Use simple account names. Test the proxy in a separate session.
SET VERIFY OFF
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
ACCEPT target CHAR PROMPT 'Client account: '
ACCEPT acting CHAR PROMPT 'Proxy account: '
ACCEPT operation CHAR DEFAULT PREVIEW PROMPT 'PREVIEW (default), GRANT or REVOKE: '
DECLARE
  client_name VARCHAR2(128) := dbms_assert.simple_sql_name(upper(trim('&target')));
  proxy_name VARCHAR2(128) := dbms_assert.simple_sql_name(upper(trim('&acting')));
  op VARCHAR2(10) := upper(trim('&operation'));
BEGIN
  IF op IN ('GRANT','REVOKE') THEN
    EXECUTE IMMEDIATE 'ALTER USER ' || client_name || ' ' || op || ' CONNECT THROUGH ' || proxy_name;
  ELSIF op <> 'PREVIEW' THEN
    raise_application_error(-20001,'Invalid operation');
  END IF;
END;
/
SELECT proxy, client FROM proxy_users
 WHERE client = upper(trim('&target')) AND proxy = upper(trim('&acting'));
UNDEFINE target
UNDEFINE acting
UNDEFINE operation
