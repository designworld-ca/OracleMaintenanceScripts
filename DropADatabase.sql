-- 2026-12-20 v2: Replace automatic deletion with a read-only identity check and a separate manual runbook.
-- SQL*Plus preview only. Never paste an unreviewed drop command into a live session.
SELECT name, dbid, database_role, open_mode FROM v$database;
-- 1. Verify DBID and SID against the approved retirement record. Test a separate restore.
-- 2. In an authorized maintenance window, isolate the instance and mount exclusively
--    in restricted mode. Verify DBID again from a new administrative session.
-- 3. In RMAN, verify the target and issue DROP DATABASE only after explicit confirmation.
--    Keep backups. Do not suppress the RMAN prompt.
-- 4. Check dependent services separately before retiring any Windows service or directory.
