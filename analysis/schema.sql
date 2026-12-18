-- Schema for the usability-test results, loaded from sessions.csv,
-- tasks.csv and steps.csv by build_db.py.

CREATE TABLE sessions (
    session          TEXT PRIMARY KEY,
    test_date        TEXT,
    included         TEXT,    -- 'Y' / 'N' — see analysis/README.md for why
    task_order       TEXT,    -- e.g. 't1>t2': which task this tester did first
    device           TEXT,
    viewport         TEXT,
    would_use_1_5    INTEGER,
    best_feature     TEXT,
    needs_work_most  TEXT,
    change_wanted    TEXT,
    open_feedback    TEXT
);

CREATE TABLE tasks (
    session         TEXT,
    included        TEXT,
    task            TEXT,
    position        INTEGER,
    completed       INTEGER,  -- 1/0
    gave_up         INTEGER,  -- 1/0
    marked_done     INTEGER,  -- 1 if self-marked done without completing
    total_seconds   REAL,
    total_taps      INTEGER,
    ease_1_7        INTEGER,  -- 1 = very difficult, 7 = very easy, self-reported
    visited_profile INTEGER,  -- 1 if Profile appeared in this task's screens
    comment         TEXT,
    FOREIGN KEY (session) REFERENCES sessions(session)
);

CREATE TABLE steps (
    session   TEXT,
    included  TEXT,
    task      TEXT,
    step_no   INTEGER,
    step      TEXT,
    reached   INTEGER,  -- 1/0
    inferred  INTEGER,  -- 1 if closed by a later step, so not timed on its own
    seconds   REAL,
    taps      INTEGER,
    FOREIGN KEY (session) REFERENCES sessions(session)
);
