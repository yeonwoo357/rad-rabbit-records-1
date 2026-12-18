-- Builds usability.db from the raw CSVs, using only the sqlite3 CLI's own
-- CSV import — no other language involved.
--
-- Run from inside analysis/:
--   sqlite3 < load.sql
--
-- .import matches columns by position, not by CSV header name, so each
-- table below is declared in the same column order as its CSV (see
-- schema.sql's comments for where a name was changed to dodge a SQL
-- reserved word, e.g. order -> task_order).

.open usability.db

.read schema.sql

.mode csv
.import --skip 1 sessions.csv sessions
.import --skip 1 tasks.csv tasks
.import --skip 1 steps.csv steps
