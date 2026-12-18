"""Loads the raw usability-test CSVs into a SQLite database, so the same
results can be queried with SQL (queries.sql) instead of only recomputed
with Python (usability_analysis.py).

Usage:
    python3 analysis/build_db.py
    sqlite3 analysis/usability.db < analysis/queries.sql
"""

import csv
import sqlite3
from pathlib import Path

DIR = Path(__file__).parent
DB_PATH = DIR / "usability.db"


def load_csv(name):
    with (DIR / name).open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def main():
    DB_PATH.unlink(missing_ok=True)
    conn = sqlite3.connect(DB_PATH)
    conn.executescript((DIR / "schema.sql").read_text())

    sessions = load_csv("sessions.csv")
    conn.executemany(
        "INSERT INTO sessions VALUES (?,?,?,?,?,?,?,?,?,?,?)",
        [
            (
                r["session"], r["date"], r["included"], r["order"],
                r["device"], r["viewport"], int(r["would_use_1_5"]),
                r["best_feature"], r["needs_work_most"], r["change"],
                r["open_feedback"],
            )
            for r in sessions
        ],
    )

    tasks = load_csv("tasks.csv")
    conn.executemany(
        "INSERT INTO tasks VALUES (?,?,?,?,?,?,?,?,?,?,?,?)",
        [
            (
                r["session"], r["included"], r["task"], int(r["position"]),
                int(r["completed"]), int(r["gave_up"]), int(r["marked_done"]),
                float(r["total_seconds"]), int(r["total_taps"]),
                int(r["ease_1_7"]), int(r["visited_profile"]), r["comment"],
            )
            for r in tasks
        ],
    )

    steps = load_csv("steps.csv")
    conn.executemany(
        "INSERT INTO steps VALUES (?,?,?,?,?,?,?,?,?)",
        [
            (
                r["session"], r["included"], r["task"], int(r["step_no"]),
                r["step"], int(r["reached"]), int(r["inferred"]),
                float(r["seconds"]), int(r["taps"]),
            )
            for r in steps
        ],
    )

    conn.commit()
    conn.close()
    print(f"Built {DB_PATH.name} from sessions.csv, tasks.csv and steps.csv.")


if __name__ == "__main__":
    main()
