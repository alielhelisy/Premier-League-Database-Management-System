INSERT INTO Match_Results (Match_ID, Home_Goals, Away_Goals)
SELECT
    m.Match_ID,
    (m.Match_ID % 4),                 -- 0..3
    ((m.Match_ID + 1) % 4)            -- 0..3
FROM Matches m;
