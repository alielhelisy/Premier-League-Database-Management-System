--------------------------------------------------
-- 1) STADIUMS
--------------------------------------------------
CREATE TABLE Stadiums (
    Stadium_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Stadium_Name NVARCHAR(100) NOT NULL,
    City         NVARCHAR(100) NOT NULL,
    Capacity     INT
);

--------------------------------------------------
-- 2) CLUBS
--------------------------------------------------
CREATE TABLE Clubs (
    Club_ID      INT IDENTITY(1,1) PRIMARY KEY,
    Club_Name    NVARCHAR(100) NOT NULL,
    City         NVARCHAR(100) NOT NULL,
    Founded_Year INT,
    Stadium_ID   INT,
    FOREIGN KEY (Stadium_ID) REFERENCES Stadiums(Stadium_ID)
);

--------------------------------------------------
-- 3) COMPETITIONS
--------------------------------------------------
CREATE TABLE Competitions (
    Competition_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Competition_Name NVARCHAR(100) NOT NULL,
    Season           NVARCHAR(20),   -- e.g. '2024/2025'
    Competition_Type NVARCHAR(50)    -- e.g. 'League'
);

--------------------------------------------------
-- 4) REFEREES
--------------------------------------------------
CREATE TABLE Referees (
    Referee_ID       INT IDENTITY(1,1) PRIMARY KEY,
    Full_Name        NVARCHAR(100) NOT NULL,
    Nationality      NVARCHAR(50),
    Experience_Years INT,
    Grade            NVARCHAR(50)  -- e.g. 'National', 'FIFA'
);

--------------------------------------------------
-- 5) PLAYERS
--------------------------------------------------
CREATE TABLE Players (
    Player_ID     INT IDENTITY(1,1) PRIMARY KEY,
    Full_Name     NVARCHAR(100) NOT NULL,
    Position      NVARCHAR(10),    -- GK / DF / MF / FW
    Nationality   NVARCHAR(50),
    Birth_Date    DATE,
    Club_ID       INT NOT NULL,
    Shirt_Number  INT,
    FOREIGN KEY (Club_ID) REFERENCES Clubs(Club_ID)
);

--------------------------------------------------
-- 6) PLAYER_STAMINA  (1–1 with Players)
--------------------------------------------------
CREATE TABLE Player_Stamina (
    Stamina_ID         INT IDENTITY(1,1) PRIMARY KEY,
    Player_ID          INT NOT NULL UNIQUE,  -- one-to-one
    Match_Fitness      INT,   -- 0–100
    Endurance          INT,
    Sprint_Speed       INT,
    Passing            INT,
    Shooting           INT,
    Dribbling          INT,
    Strength           INT,
    Tactical_Awareness INT,
    FOREIGN KEY (Player_ID) REFERENCES Players(Player_ID)
);

--------------------------------------------------
-- 7) COACHES
--------------------------------------------------
CREATE TABLE Coaches (
    Coach_ID    INT IDENTITY(1,1) PRIMARY KEY,
    Full_Name   NVARCHAR(100) NOT NULL,
    Nationality NVARCHAR(50),
    Club_ID     INT,          -- current club
    Start_Date  DATE,
    End_Date    DATE,         -- nullable
    FOREIGN KEY (Club_ID) REFERENCES Clubs(Club_ID)
);

--------------------------------------------------
-- 8) MATCHES
--------------------------------------------------
CREATE TABLE Matches (
    Match_ID       INT IDENTITY(1,1) PRIMARY KEY,
    Match_Date     DATETIME,
    Home_Club_ID   INT NOT NULL,
    Away_Club_ID   INT NOT NULL,
    Stadium_ID     INT,
    Referee_ID     INT,
    Competition_ID INT,
    FOREIGN KEY (Home_Club_ID)   REFERENCES Clubs(Club_ID),
    FOREIGN KEY (Away_Club_ID)   REFERENCES Clubs(Club_ID),
    FOREIGN KEY (Stadium_ID)     REFERENCES Stadiums(Stadium_ID),
    FOREIGN KEY (Referee_ID)     REFERENCES Referees(Referee_ID),
    FOREIGN KEY (Competition_ID) REFERENCES Competitions(Competition_ID)
);

--------------------------------------------------
-- 9) PLAYER_STATISTICS
--------------------------------------------------
CREATE TABLE Player_Statistics (
    PStat_ID       INT IDENTITY(1,1) PRIMARY KEY,
    Player_ID      INT NOT NULL,
    Club_ID        INT NOT NULL,
    Competition_ID INT NOT NULL,
    Matches_Played INT DEFAULT 0,
    Goals          INT DEFAULT 0,
    Assists        INT DEFAULT 0,
    Own_Goals      INT DEFAULT 0,
    Yellow_Cards   INT DEFAULT 0,
    Red_Cards      INT DEFAULT 0,
    FOREIGN KEY (Player_ID)      REFERENCES Players(Player_ID),
    FOREIGN KEY (Club_ID)        REFERENCES Clubs(Club_ID),
    FOREIGN KEY (Competition_ID) REFERENCES Competitions(Competition_ID)
);

--------------------------------------------------
-- 10) GOALKEEPER_STATISTICS
--------------------------------------------------
CREATE TABLE Goalkeeper_Statistics (
    GKStat_ID      INT IDENTITY(1,1) PRIMARY KEY,
    Player_ID      INT NOT NULL,  -- GK in Players.Position
    Club_ID        INT NOT NULL,
    Competition_ID INT NOT NULL,
    Matches_Played INT DEFAULT 0,
    Saves          INT DEFAULT 0,
    Clean_Sheets   INT DEFAULT 0,
    Goals_Conceded INT DEFAULT 0,
    Yellow_Cards   INT DEFAULT 0,
    Red_Cards      INT DEFAULT 0,
    FOREIGN KEY (Player_ID)      REFERENCES Players(Player_ID),
    FOREIGN KEY (Club_ID)        REFERENCES Clubs(Club_ID),
    FOREIGN KEY (Competition_ID) REFERENCES Competitions(Competition_ID)
);

--------------------------------------------------
-- 11) COACH_STATISTICS
--------------------------------------------------
CREATE TABLE Coach_Statistics (
    CoachStat_ID   INT IDENTITY(1,1) PRIMARY KEY,
    Coach_ID       INT NOT NULL,
    Competition_ID INT NOT NULL,
    Matches_Played INT DEFAULT 0,
    Wins           INT DEFAULT 0,
    Draws          INT DEFAULT 0,
    Losses         INT DEFAULT 0,
    Win_Percentage DECIMAL(5,2),  -- can be calculated in queries
    FOREIGN KEY (Coach_ID)       REFERENCES Coaches(Coach_ID),
    FOREIGN KEY (Competition_ID) REFERENCES Competitions(Competition_ID)
);
