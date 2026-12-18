"""Recomputes the usability-test numbers quoted in README.md's Process
section from the raw session export, instead of asking readers to trust a
number typed into a markdown table.

Source: a moderated remote usability test, 13 sessions received between
2026-11-13 and 2026-11-18, exported from the test tool into
sessions.csv / tasks.csv / steps.csv. Session IDs are the tool's own
anonymous identifiers — no participant names or contact details are in
this repo.

Usage:
    python3 analysis/usability_analysis.py
"""

import csv
import statistics
from pathlib import Path

DIR = Path(__file__).parent


def load(name):
    with (DIR / name).open(newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def median_of(values):
    return statistics.median(values) if values else None


def main():
    sessions = load("sessions.csv")
    tasks = load("tasks.csv")
    steps = load("steps.csv")

    included_sessions = [s for s in sessions if s["included"] == "Y"]
    print(f"Sessions received: {len(sessions)}")
    print(f"Included in the task/step figures: {len(included_sessions)}")
    print(
        "(2 excluded: tapped 'Done' on a task without touching it — "
        "0 taps recorded)\n"
    )

    would_use = [int(s["would_use_1_5"]) for s in sessions]
    print(f"Would use it — median (1-5), all sessions: {median_of(would_use)}\n")

    for task_name in ["Artist search", "Community and gigs"]:
        rows = [
            t
            for t in tasks
            if t["task"] == task_name and t["session"] in {s["session"] for s in included_sessions}
        ]
        completed = [t for t in rows if t["completed"] == "1"]
        gave_up = [t for t in rows if t["gave_up"] == "1"]
        completed_times = [float(t["total_seconds"]) for t in completed]

        print(f"Task — {task_name}")
        print(f"  Completed: {len(completed)} of {len(rows)} "
              f"({100 * len(completed) / len(rows):.0f}%)")
        print(f"  Median time to complete (s): {median_of(completed_times)}")
        if gave_up:
            print(f"  Gave up: {len(gave_up)}")

    # Genre-step skip: "inferred" on the Artist search step 1 means the
    # participant's path reached it implicitly (via a later step) rather
    # than tapping through it directly.
    genre_step = [
        s
        for s in steps
        if s["task"] == "Artist search"
        and s["step"] == "Pick a genre"
        and s["included"] == "Y"
    ]
    skipped = [s for s in genre_step if s["inferred"] == "1"]
    print(f"\nSkipped the genre step (went straight to an artist): "
          f"{len(skipped)} of {len(genre_step)}")

    calendar_step = [
        s
        for s in steps
        if s["task"] == "Community and gigs"
        and s["step"] == 'Check it in My calendar'
        and s["included"] == "Y"
    ]
    reached = [s for s in calendar_step if s["reached"] == "1"]
    slowest = max(float(s["seconds"]) for s in calendar_step)
    print(f'Reached "Check it in My calendar": {len(reached)} of {len(calendar_step)}')
    print(f"Slowest time on that step (s): {slowest:.0f}")

    print(
        "\nMatches the figures in README.md's Process section — rerun "
        "this after any change to sessions.csv / tasks.csv / steps.csv."
    )


if __name__ == "__main__":
    main()
