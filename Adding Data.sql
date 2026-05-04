/* ============================
   InsertData.sql (ONE SHOT)
   Everything in one script
   No hard-coded IDs
   Transaction: all-or-nothing
   ============================ */

SET NOCOUNT ON;
SET XACT_ABORT ON;

BEGIN TRY
    BEGIN TRAN;

    --------------------------------------------------
    -- 1) CLEAN (delete in FK order)
    --------------------------------------------------
    DELETE FROM dbo.Coach_Statistics;
    DELETE FROM dbo.Goalkeeper_Statistics;
    DELETE FROM dbo.Player_Statistics;
    DELETE FROM dbo.Player_Stamina;
    DELETE FROM dbo.Matches;
    DELETE FROM dbo.Coaches;
    DELETE FROM dbo.Players;
    DELETE FROM dbo.Referees;
    DELETE FROM dbo.Competitions;
    DELETE FROM dbo.Clubs;
    DELETE FROM dbo.Stadiums;

    -- Reseed identities (safe even if empty)
    DBCC CHECKIDENT ('dbo.Coach_Statistics', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Goalkeeper_Statistics', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Player_Statistics', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Player_Stamina', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Matches', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Coaches', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Players', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Referees', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Competitions', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Clubs', RESEED, 0);
    DBCC CHECKIDENT ('dbo.Stadiums', RESEED, 0);

    --------------------------------------------------
    -- 2) STADIUMS (20) + map real IDs
    --------------------------------------------------
    DECLARE @StadiumMap TABLE (RowNo INT IDENTITY(1,1), Stadium_ID INT);

    DECLARE @i INT = 1;
    WHILE @i <= 20
    BEGIN
        INSERT INTO dbo.Stadiums (Stadium_Name, City, Capacity)
        VALUES (CONCAT('Stadium_', @i), CONCAT('City_', ((@i-1)%6)+1), 30000 + (@i*1200));

        INSERT INTO @StadiumMap (Stadium_ID) VALUES (SCOPE_IDENTITY());
        SET @i += 1;
    END;

    --------------------------------------------------
    -- 3) CLUBS (20) + map real IDs
    --------------------------------------------------
    DECLARE @ClubMap TABLE (RowNo INT IDENTITY(1,1), Club_ID INT);

    SET @i = 1;
    WHILE @i <= 20
    BEGIN
        DECLARE @stadId INT = (SELECT Stadium_ID FROM @StadiumMap WHERE RowNo = @i);

        INSERT INTO dbo.Clubs (Club_Name, City, Founded_Year, Stadium_ID)
        VALUES (CONCAT('Club_', @i), CONCAT('City_', ((@i-1)%6)+1), 1900 + (@i%100), @stadId);

        INSERT INTO @ClubMap (Club_ID) VALUES (SCOPE_IDENTITY());
        SET @i += 1;
    END;

    --------------------------------------------------
    -- 4) COMPETITION (1) capture ID
    --------------------------------------------------
    DECLARE @CompID INT;

    INSERT INTO dbo.Competitions (Competition_Name, Season, Competition_Type)
    VALUES ('Premier League', '2024/2025', 'League');

    SET @CompID = SCOPE_IDENTITY();

    --------------------------------------------------
    -- 5) REFEREES (30)
    --------------------------------------------------
    SET @i = 1;
    WHILE @i <= 30
    BEGIN
        INSERT INTO dbo.Referees (Full_Name, Nationality, Experience_Years, Grade)
        VALUES (CONCAT('Referee_', @i), 'England', 5 + (@i%16), CASE WHEN @i%5=0 THEN 'FIFA' ELSE 'National' END);
        SET @i += 1;
    END;

    --------------------------------------------------
    -- 6) COACHES (20) one per club
    --------------------------------------------------
    SET @i = 1;
    WHILE @i <= 20
    BEGIN
        DECLARE @clubId INT = (SELECT Club_ID FROM @ClubMap WHERE RowNo = @i);

        INSERT INTO dbo.Coaches (Full_Name, Nationality, Club_ID, Start_Date, End_Date)
        VALUES (CONCAT('Coach_Club_', @i), 'England', @clubId, '2023-07-01', NULL);

        SET @i += 1;
    END;

    --------------------------------------------------
    -- 7) PLAYERS (500) per club (3 GK, 8 DF, 7 MF, 7 FW)
    --------------------------------------------------
    DECLARE @row INT = 1;
    WHILE @row <= 20
    BEGIN
        DECLARE @clubId2 INT = (SELECT Club_ID FROM @ClubMap WHERE RowNo = @row);

        -- 3 GK
        DECLARE @n INT = 1;
        WHILE @n <= 3
        BEGIN
            INSERT INTO dbo.Players (Full_Name, Position, Nationality, Birth_Date, Club_ID, Shirt_Number)
            VALUES (CONCAT('GK_Club', @row, '_', @n), 'GK', 'Test', '1998-01-01', @clubId2, @n);
            SET @n += 1;
        END;

        -- 8 DF
        SET @n = 1;
        WHILE @n <= 8
        BEGIN
            INSERT INTO dbo.Players (Full_Name, Position, Nationality, Birth_Date, Club_ID, Shirt_Number)
            VALUES (CONCAT('DF_Club', @row, '_', @n), 'DF', 'Test', '2000-01-01', @clubId2, 10 + @n);
            SET @n += 1;
        END;

        -- 7 MF
        SET @n = 1;
        WHILE @n <= 7
        BEGIN
            INSERT INTO dbo.Players (Full_Name, Position, Nationality, Birth_Date, Club_ID, Shirt_Number)
            VALUES (CONCAT('MF_Club', @row, '_', @n), 'MF', 'Test', '2001-01-01', @clubId2, 30 + @n);
            SET @n += 1;
        END;

        -- 7 FW
        SET @n = 1;
        WHILE @n <= 7
        BEGIN
            INSERT INTO dbo.Players (Full_Name, Position, Nationality, Birth_Date, Club_ID, Shirt_Number)
            VALUES (CONCAT('FW_Club', @row, '_', @n), 'FW', 'Test', '2002-01-01', @clubId2, 50 + @n);
            SET @n += 1;
        END;

        SET @row += 1;
    END;

    --------------------------------------------------
    -- 8) PLAYER_STAMINA (1-1 لكل لاعب)
    --------------------------------------------------
    INSERT INTO dbo.Player_Stamina
    (Player_ID, Match_Fitness, Endurance, Sprint_Speed, Passing, Shooting, Dribbling, Strength, Tactical_Awareness)
    SELECT
        p.Player_ID,
        60 + (p.Player_ID % 41),
        50 + (p.Player_ID % 51),
        40 + (p.Player_ID % 61),
        30 + (p.Player_ID % 71),
        30 + (p.Player_ID % 71),
        35 + (p.Player_ID % 66),
        45 + (p.Player_ID % 56),
        40 + (p.Player_ID % 61)
    FROM dbo.Players p;

    --------------------------------------------------
    -- 9) MATCHES (380) using real IDs + triggers safe
    --------------------------------------------------
    DECLARE @m INT = 1;
    WHILE @m <= 380
    BEGIN
        DECLARE @homeRow INT = ((@m - 1) % 20) + 1;
        DECLARE @awayRow INT = ((@m + 3) % 20) + 1;

        DECLARE @homeClub INT = (SELECT Club_ID FROM @ClubMap WHERE RowNo = @homeRow);
        DECLARE @awayClub INT = (SELECT Club_ID FROM @ClubMap WHERE RowNo = @awayRow);

        IF (@homeClub = @awayClub)
        BEGIN
            SET @awayRow = ((@awayRow) % 20) + 1;
            SET @awayClub = (SELECT Club_ID FROM @ClubMap WHERE RowNo = @awayRow);
        END;

        DECLARE @homeStadium INT = (SELECT Stadium_ID FROM dbo.Clubs WHERE Club_ID = @homeClub);

        INSERT INTO dbo.Matches (Match_Date, Home_Club_ID, Away_Club_ID, Stadium_ID, Referee_ID, Competition_ID)
        VALUES (
            DATEADD(DAY, @m, '2024-08-01'),
            @homeClub,
            @awayClub,
            @homeStadium,
            ((@m - 1) % 30) + 1,
            @CompID
        );

        SET @m += 1;
    END;

    --------------------------------------------------
    -- 10) PLAYER_STATISTICS (500 rows)
    --------------------------------------------------
    INSERT INTO dbo.Player_Statistics
    (Player_ID, Club_ID, Competition_ID, Matches_Played, Goals, Assists, Own_Goals, Yellow_Cards, Red_Cards)
    SELECT
        p.Player_ID,
        p.Club_ID,
        @CompID,
        30 + (p.Player_ID % 9),
        CASE 
            WHEN p.Position = 'FW' THEN 5 + (p.Player_ID % 21)
            WHEN p.Position = 'MF' THEN 1 + (p.Player_ID % 10)
            ELSE (p.Player_ID % 3)
        END,
        CASE
            WHEN p.Position = 'MF' THEN 3 + (p.Player_ID % 16)
            WHEN p.Position = 'FW' THEN 1 + (p.Player_ID % 8)
            ELSE (p.Player_ID % 2)
        END,
        CASE WHEN p.Position='DF' AND p.Player_ID % 50 = 0 THEN 2 ELSE 0 END,
        (p.Player_ID % 8),
        CASE WHEN p.Player_ID % 120 = 0 THEN 1 ELSE 0 END
    FROM dbo.Players p;

    --------------------------------------------------
    -- 11) GOALKEEPER_STATISTICS (60 rows) Trigger enforces GK
    --------------------------------------------------
    INSERT INTO dbo.Goalkeeper_Statistics
    (Player_ID, Club_ID, Competition_ID, Matches_Played, Saves, Clean_Sheets, Goals_Conceded, Yellow_Cards, Red_Cards)
    SELECT
        p.Player_ID,
        p.Club_ID,
        @CompID,
        35,
        60 + (p.Player_ID % 121),
        5 + (p.Player_ID % 16),
        20 + (p.Player_ID % 31),
        (p.Player_ID % 3),
        CASE WHEN p.Player_ID % 200 = 0 THEN 1 ELSE 0 END
    FROM dbo.Players p
    WHERE p.Position = 'GK';

    --------------------------------------------------
    -- 12) COACH_STATISTICS (20 rows) Must satisfy constraint
    --------------------------------------------------
    INSERT INTO dbo.Coach_Statistics
    (Coach_ID, Competition_ID, Matches_Played, Wins, Draws, Losses, Win_Percentage)
    SELECT
        c.Coach_ID,
        @CompID,
        38,
        10 + (c.Coach_ID % 16),
        5 + (c.Coach_ID % 6),
        38 - (10 + (c.Coach_ID % 16)) - (5 + (c.Coach_ID % 6)),
        NULL
    FROM dbo.Coaches c;

    UPDATE dbo.Coach_Statistics
    SET Win_Percentage =
        CAST(Wins * 100.0 / NULLIF(Matches_Played,0) AS DECIMAL(5,2));

    COMMIT;

END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK;

    SELECT
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage,
        ERROR_LINE() AS ErrorLine;
END CATCH;
