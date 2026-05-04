/* ============================
   SetTheory.sql
   UNION / INTERSECT / EXCEPT
   ============================ */

--------------------------------------------------
-- S1) UNION: Players who are either Top Scorers OR Top Assisters
-- (Goals >= 15) UNION (Assists >= 10)
--------------------------------------------------
SELECT p.Player_ID, p.Full_Name, c.Club_Name, 'Top Scorer' AS Category
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
WHERE ps.Goals >= 15

UNION

SELECT p.Player_ID, p.Full_Name, c.Club_Name, 'Top Assister' AS Category
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
WHERE ps.Assists >= 10;

--------------------------------------------------
-- S2) INTERSECT: Players who are BOTH Top Scorers AND Top Assisters
-- (Goals >= 15) INTERSECT (Assists >= 10)
--------------------------------------------------
SELECT p.Player_ID, p.Full_Name
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
WHERE ps.Goals >= 15

INTERSECT

SELECT p.Player_ID, p.Full_Name
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
WHERE ps.Assists >= 10;

--------------------------------------------------
-- S3) EXCEPT: Players who are Top Scorers but NOT Top Assisters
-- (Goals >= 15) EXCEPT (Assists >= 10)
--------------------------------------------------
SELECT p.Player_ID, p.Full_Name
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
WHERE ps.Goals >= 15

EXCEPT

SELECT p.Player_ID, p.Full_Name
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
WHERE ps.Assists >= 10;

--------------------------------------------------
-- S4) EXCEPT: Goalkeepers with Clean Sheets but NOT in Top 10 Saves
--------------------------------------------------
SELECT Player_ID, Full_Name
FROM (
    SELECT
        p.Player_ID,
        p.Full_Name
    FROM Goalkeeper_Statistics gk
    JOIN Players p ON gk.Player_ID = p.Player_ID
    WHERE gk.Clean_Sheets >= 12
) AS CleanSheetGKs

EXCEPT

SELECT Player_ID, Full_Name
FROM (
    SELECT TOP 10
        p.Player_ID,
        p.Full_Name
    FROM Goalkeeper_Statistics gk
    JOIN Players p ON gk.Player_ID = p.Player_ID
    ORDER BY gk.Saves DESC
) AS TopSaveGKs;
