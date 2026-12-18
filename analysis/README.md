# Analysis

The usability-test numbers quoted in the **Process** section of
[`README.md`](../README.md), recomputed from the raw session CSVs in plain
SQL, so they aren't just typed into a markdown table and trusted.

```bash
cd analysis
sqlite3 < load.sql
sqlite3 usability.db < queries.sql
```

`load.sql` creates the schema (`schema.sql`) and imports the three CSVs
straight into it using the `sqlite3` CLI's own CSV import — no other
language involved. `queries.sql` holds the actual analysis queries,
including the ORDER BY / LIMIT / OFFSET pattern SQLite needs for a median,
since it has no `MEDIAN()` aggregate. `usability.db` is a build artifact,
not committed.

## The data

Exported from the in-app results decoder described in
[`usability-test/README.md`](../usability-test/README.md) — each tester's
session posts an encoded result to a Google Form; the app's own "View
collected results" screen parses the sheet back into three tables.

| File | What it is |
|---|---|
| `sessions.csv` | One row per tester: device, viewport, overall rating, free-text feedback |
| `tasks.csv` | One row per tester per task: completed, gave up, time, taps, self-reported ease |
| `steps.csv` | One row per tester per task-step: reached, time, taps |
| `comments.csv` | The free-text comments, pulled out separately for quoting |

## Schema

Three tables (`schema.sql`), joined on `session`:

- **`sessions`** — one row per tester (13): device, viewport, overall rating, free-text feedback
- **`tasks`** — one row per tester per task (26): completed, gave up, time, taps, self-reported ease
- **`steps`** — one row per tester per task step (117): reached, time, taps

`sessions` 1 : `tasks` many : `steps` many. `queries.sql` filters each by
`task` / `step` name and keeps only `included = 'Y'` rows before aggregating.

Session IDs are the test tool's own anonymous identifiers — no participant
names or contact details are in this repo. Two of the 13 received sessions
are flagged `included = N`: the tester tapped "Done" on a task without
touching anything (0 taps), so their timings aren't meaningful — `queries.sql`
leaves them out of the task and step figures, keeping them only for the
overall rating.
