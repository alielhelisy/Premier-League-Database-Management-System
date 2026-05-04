UPDATE Player_Statistics
SET Minutes_Played =
    CASE
        WHEN Matches_Played IS NULL THEN 0
        ELSE (Matches_Played * (60 + (Player_ID % 31)))  -- 60..90 دقيقة/ماتش
    END;
