# Analysis

A Python script that recomputes the usability-test numbers quoted in the
**Process** section of [`README.md`](../README.md), from the raw session
export, instead of asking readers to trust a number typed into a markdown
table.

```bash
python3 analysis/usability_analysis.py
```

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

Session IDs are the test tool's own anonymous identifiers — no participant
names or contact details are in this repo. Two of the 13 received sessions
are flagged `included = N`: the tester tapped "Done" on a task without
touching anything (0 taps), so their timings aren't meaningful — they're
kept in `sessions.csv` for the overall rating but left out of the task and
step figures, exactly as `usability_analysis.py` does.

No external packages — the script uses only the Python standard library
(`csv`, `statistics`), in keeping with the rest of this repo: nothing to
install, just run.
