-- 1) Add Minutes_Played column
ALTER TABLE Player_Statistics
ADD Minutes_Played INT NOT NULL DEFAULT 0;

-- 2) Add CHECK constraint on Minutes_Played
ALTER TABLE Player_Statistics
ADD CONSTRAINT CK_PlayerStats_Minutes
CHECK (Minutes_Played >= 0 AND Minutes_Played <= 5000);
