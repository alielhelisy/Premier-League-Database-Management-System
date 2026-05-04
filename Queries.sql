/* ============================
   Queries.sql
   Data Analysis Queries
   ============================ */

--------------------------------------------------
-- Q1) Top 10 Scorers (Goals)
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    ps.Goals
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
ORDER BY ps.Goals DESC, ps.Assists DESC;

--------------------------------------------------
-- Q2) Top 10 Assists
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    ps.Assists
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
ORDER BY ps.Assists DESC, ps.Goals DESC;

--------------------------------------------------
-- Q3) Most Saves (Goalkeepers)
--------------------------------------------------
SELECT TOP 10
    p.Full_Name AS Goalkeeper,
    c.Club_Name,
    gk.Saves
FROM Goalkeeper_Statistics gk
JOIN Players p ON gk.Player_ID = p.Player_ID
JOIN Clubs c ON gk.Club_ID = c.Club_ID
ORDER BY gk.Saves DESC;

--------------------------------------------------
-- Q4) Most Clean Sheets (Goalkeepers)
--------------------------------------------------
SELECT TOP 10
    p.Full_Name AS Goalkeeper,
    c.Club_Name,
    gk.Clean_Sheets
FROM Goalkeeper_Statistics gk
JOIN Players p ON gk.Player_ID = p.Player_ID
JOIN Clubs c ON gk.Club_ID = c.Club_ID
ORDER BY gk.Clean_Sheets DESC, gk.Saves DESC;

--------------------------------------------------
-- Q5) Most Yellow Cards
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    ps.Yellow_Cards
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
ORDER BY ps.Yellow_Cards DESC;

--------------------------------------------------
-- Q6) Most Red Cards
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    ps.Red_Cards
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
ORDER BY ps.Red_Cards DESC, ps.Yellow_Cards DESC;

--------------------------------------------------
-- Q7) Own Goals Leaders
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    ps.Own_Goals
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
WHERE ps.Own_Goals > 0
ORDER BY ps.Own_Goals DESC;

--------------------------------------------------
-- Q8) Best Coaches by Win Percentage
--------------------------------------------------
SELECT
    co.Full_Name AS Coach,
    cl.Club_Name,
    cs.Matches_Played, cs.Wins, cs.Draws, cs.Losses,
    cs.Win_Percentage
FROM Coach_Statistics cs
JOIN Coaches co ON cs.Coach_ID = co.Coach_ID
JOIN Clubs cl ON co.Club_ID = cl.Club_ID
ORDER BY cs.Win_Percentage DESC;

--------------------------------------------------
-- Q9) Average Goals per Club
--------------------------------------------------
SELECT
    c.Club_Name,
    SUM(ps.Goals) AS Total_Goals,
    CAST(AVG(CAST(ps.Goals AS FLOAT)) AS DECIMAL(10,2)) AS Avg_Goals_Per_Player
FROM Player_Statistics ps
JOIN Clubs c ON ps.Club_ID = c.Club_ID
GROUP BY c.Club_Name
ORDER BY Total_Goals DESC;

--------------------------------------------------
-- Q10) Average Stamina per Club
--------------------------------------------------
SELECT
    c.Club_Name,
    CAST(AVG(CAST(st.Endurance AS FLOAT)) AS DECIMAL(10,2)) AS Avg_Endurance,
    CAST(AVG(CAST(st.Match_Fitness AS FLOAT)) AS DECIMAL(10,2)) AS Avg_MatchFitness
FROM Player_Stamina st
JOIN Players p ON st.Player_ID = p.Player_ID
JOIN Clubs c ON p.Club_ID = c.Club_ID
GROUP BY c.Club_Name
ORDER BY Avg_Endurance DESC;

--------------------------------------------------
-- Q11) Top 10 Players by Endurance
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    st.Endurance,
    st.Match_Fitness
FROM Player_Stamina st
JOIN Players p ON st.Player_ID = p.Player_ID
JOIN Clubs c ON p.Club_ID = c.Club_ID
ORDER BY st.Endurance DESC, st.Match_Fitness DESC;

--------------------------------------------------
-- Q12) Top 10 Players by Sprint Speed
--------------------------------------------------
SELECT TOP 10
    p.Full_Name,
    c.Club_Name,
    st.Sprint_Speed
FROM Player_Stamina st
JOIN Players p ON st.Player_ID = p.Player_ID
JOIN Clubs c ON p.Club_ID = c.Club_ID
ORDER BY st.Sprint_Speed DESC;

--------------------------------------------------
-- Q13) Match count per Stadium
--------------------------------------------------
SELECT
    s.Stadium_Name,
    COUNT(*) AS Matches_Played
FROM Matches m
JOIN Stadiums s ON m.Stadium_ID = s.Stadium_ID
GROUP BY s.Stadium_Name
ORDER BY Matches_Played DESC;

--------------------------------------------------
-- Q14) Referees with most matches
--------------------------------------------------
SELECT
    r.Full_Name AS Referee,
    COUNT(*) AS Matches_Officiated
FROM Matches m
JOIN Referees r ON m.Referee_ID = r.Referee_ID
GROUP BY r.Full_Name
ORDER BY Matches_Officiated DESC;

--------------------------------------------------
-- Q15) Players with high performance (Goals >= 15 OR Assists >= 10)
--------------------------------------------------
SELECT
    p.Full_Name,
    c.Club_Name,
    ps.Goals,
    ps.Assists
FROM Player_Statistics ps
JOIN Players p ON ps.Player_ID = p.Player_ID
JOIN Clubs c ON ps.Club_ID = c.Club_ID
WHERE ps.Goals >= 15 OR ps.Assists >= 10
ORDER BY ps.Goals DESC, ps.Assists DESC;
--------------------------------------------------
-- Q16) Teams that win with minimum effort (1-0)
--------------------------------------------------
SELECT TOP 10
    c.Club_Name,
    COUNT(*) AS OneZero_Wins
FROM Match_Results r
JOIN Matches m ON r.Match_ID = m.Match_ID
JOIN Clubs c ON m.Home_Club_ID = c.Club_ID
WHERE r.Home_Goals = 1 AND r.Away_Goals = 0
GROUP BY c.Club_Name
ORDER BY OneZero_Wins DESC;
