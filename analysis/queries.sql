-- Recomputes the numbers in README.md's Process section with SQL instead
-- of Python. Run against the database build_db.py produces:
--
--   python3 analysis/build_db.py
--   sqlite3 analysis/usability.db < analysis/queries.sql
--
-- SQLite has no MEDIAN() aggregate, so each median below uses the usual
-- ORDER BY / LIMIT / OFFSET trick: sort the values, then take the middle
-- one (odd count) or average the two middle ones (even count).

.headers on
.mode column

-- Sessions received vs. included in the task/step figures
SELECT
    COUNT(*)                                   AS sessions_received,
    SUM(CASE WHEN included = 'Y' THEN 1 ELSE 0 END) AS sessions_included
FROM sessions;

-- Would use it, median (1-5), all sessions
SELECT AVG(would_use_1_5) AS would_use_median
FROM (
    SELECT would_use_1_5 FROM sessions
    ORDER BY would_use_1_5
    LIMIT 2 - (SELECT COUNT(*) FROM sessions) % 2
    OFFSET (SELECT (COUNT(*) - 1) / 2 FROM sessions)
);

-- Task 1 — Artist search: completion rate and median time to complete
SELECT
    COUNT(*)                                      AS attempted,
    SUM(completed)                                AS completed,
    ROUND(100.0 * SUM(completed) / COUNT(*))      AS completed_pct
FROM tasks
WHERE included = 'Y' AND task = 'Artist search';

SELECT AVG(total_seconds) AS artist_search_median_seconds
FROM (
    SELECT total_seconds FROM tasks
    WHERE included = 'Y' AND task = 'Artist search' AND completed = 1
    ORDER BY total_seconds
    LIMIT 2 - (
        SELECT COUNT(*) FROM tasks
        WHERE included = 'Y' AND task = 'Artist search' AND completed = 1
    ) % 2
    OFFSET (
        SELECT (COUNT(*) - 1) / 2 FROM tasks
        WHERE included = 'Y' AND task = 'Artist search' AND completed = 1
    )
);

-- Task 2 — Community and gigs: completion rate, gave-up count, median time
SELECT
    COUNT(*)                                      AS attempted,
    SUM(completed)                                AS completed,
    ROUND(100.0 * SUM(completed) / COUNT(*))      AS completed_pct,
    SUM(gave_up)                                  AS gave_up
FROM tasks
WHERE included = 'Y' AND task = 'Community and gigs';

SELECT AVG(total_seconds) AS community_median_seconds
FROM (
    SELECT total_seconds FROM tasks
    WHERE included = 'Y' AND task = 'Community and gigs' AND completed = 1
    ORDER BY total_seconds
    LIMIT 2 - (
        SELECT COUNT(*) FROM tasks
        WHERE included = 'Y' AND task = 'Community and gigs' AND completed = 1
    ) % 2
    OFFSET (
        SELECT (COUNT(*) - 1) / 2 FROM tasks
        WHERE included = 'Y' AND task = 'Community and gigs' AND completed = 1
    )
);

-- Skipped the genre step entirely (reached an artist without tapping
-- through "Pick a genre" — inferred = 1 means it was closed by a later step)
SELECT
    SUM(inferred) AS skipped_genre_step,
    COUNT(*)      AS attempted
FROM steps
WHERE included = 'Y' AND task = 'Artist search' AND step = 'Pick a genre';

-- Reached "Check it in My calendar", and the slowest single attempt at it
SELECT
    SUM(reached)     AS reached_calendar,
    COUNT(*)         AS attempted,
    MAX(seconds)     AS slowest_seconds
FROM steps
WHERE included = 'Y' AND task = 'Community and gigs'
  AND step = 'Check it in My calendar';

-- How many testers opened Profile while looking for the calendar
SELECT SUM(visited_profile) AS opened_profile
FROM tasks
WHERE included = 'Y' AND task = 'Community and gigs';
