/*Triggers.sql*/

--------------------------------------------------
-- TRIGGER 1: Only GK players can be inserted into Goalkeeper_Statistics
--------------------------------------------------
IF OBJECT_ID('dbo.TRG_Check_Goalkeeper_Position', 'TR') IS NOT NULL
    DROP TRIGGER dbo.TRG_Check_Goalkeeper_Position;
GO

CREATE TRIGGER dbo.TRG_Check_Goalkeeper_Position
ON dbo.Goalkeeper_Statistics
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- If any inserted player is NOT GK => block
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN dbo.Players p ON i.Player_ID = p.Player_ID
        WHERE ISNULL(p.Position,'') <> 'GK'
    )
    BEGIN
        RAISERROR ('Only players with position GK can be inserted into Goalkeeper_Statistics.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- Otherwise insert normally
    INSERT INTO dbo.Goalkeeper_Statistics
    (
        Player_ID, Club_ID, Competition_ID,
        Matches_Played, Saves, Clean_Sheets, Goals_Conceded,
        Yellow_Cards, Red_Cards
    )
    SELECT
        Player_ID, Club_ID, Competition_ID,
        Matches_Played, Saves, Clean_Sheets, Goals_Conceded,
        Yellow_Cards, Red_Cards
    FROM inserted;
END;
GO


--------------------------------------------------
-- TRIGGER 2: Prevent a club from playing against itself (Home = Away)
--------------------------------------------------
IF OBJECT_ID('dbo.TRG_Check_Match_Clubs', 'TR') IS NOT NULL
    DROP TRIGGER dbo.TRG_Check_Match_Clubs;
GO

CREATE TRIGGER dbo.TRG_Check_Match_Clubs
ON dbo.Matches
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Block if Home = Away
    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE Home_Club_ID = Away_Club_ID
    )
    BEGIN
        RAISERROR ('Home club and Away club cannot be the same.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- Insert if valid
    INSERT INTO dbo.Matches
    (
        Match_Date, Home_Club_ID, Away_Club_ID,
        Stadium_ID, Referee_ID, Competition_ID
    )
    SELECT
        Match_Date, Home_Club_ID, Away_Club_ID,
        Stadium_ID, Referee_ID, Competition_ID
    FROM inserted;
END;
GO
