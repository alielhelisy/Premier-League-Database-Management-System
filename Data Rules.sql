/* ============================
   CONSTRAINTS.sql (SAFE)
   ============================ */

-- Helper pattern: IF NOT EXISTS ... ADD CONSTRAINT

-- Player_Stamina: Match_Fitness 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_MatchFitness'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_MatchFitness
    CHECK (Match_Fitness BETWEEN 0 AND 100);
END;

-- Endurance 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_Endurance'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_Endurance
    CHECK (Endurance BETWEEN 0 AND 100);
END;

-- Sprint_Speed 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_SprintSpeed'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_SprintSpeed
    CHECK (Sprint_Speed BETWEEN 0 AND 100);
END;

-- Passing 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_Passing'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_Passing
    CHECK (Passing BETWEEN 0 AND 100);
END;

-- Shooting 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_Shooting'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_Shooting
    CHECK (Shooting BETWEEN 0 AND 100);
END;

-- Dribbling 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_Dribbling'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_Dribbling
    CHECK (Dribbling BETWEEN 0 AND 100);
END;

-- Strength 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_Strength'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_Strength
    CHECK (Strength BETWEEN 0 AND 100);
END;

-- Tactical_Awareness 0..100
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStamina_TacticalAwareness'
)
BEGIN
    ALTER TABLE Player_Stamina
    ADD CONSTRAINT CK_PlayerStamina_TacticalAwareness
    CHECK (Tactical_Awareness BETWEEN 0 AND 100);
END;

-- Players: Shirt_Number 1..99 (or NULL)
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_Players_ShirtNumber'
)
BEGIN
    ALTER TABLE Players
    ADD CONSTRAINT CK_Players_ShirtNumber
    CHECK (Shirt_Number IS NULL OR (Shirt_Number BETWEEN 1 AND 99));
END;

-- Coach_Statistics: Wins+Draws+Losses = Matches_Played
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_CoachStats_MatchesConsistency'
)
BEGIN
    ALTER TABLE Coach_Statistics
    ADD CONSTRAINT CK_CoachStats_MatchesConsistency
    CHECK (Matches_Played = Wins + Draws + Losses);
END;

-- Player_Statistics: non-negative
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_PlayerStats_NonNegative'
)
BEGIN
    ALTER TABLE Player_Statistics
    ADD CONSTRAINT CK_PlayerStats_NonNegative
    CHECK (
        Matches_Played >= 0 AND Goals >= 0 AND Assists >= 0 AND Own_Goals >= 0
        AND Yellow_Cards >= 0 AND Red_Cards >= 0
    );
END;

-- Goalkeeper_Statistics: non-negative
IF NOT EXISTS (
    SELECT 1 FROM sys.check_constraints 
    WHERE name = 'CK_GKStats_NonNegative'
)
BEGIN
    ALTER TABLE Goalkeeper_Statistics
    ADD CONSTRAINT CK_GKStats_NonNegative
    CHECK (
        Matches_Played >= 0 AND Saves >= 0 AND Clean_Sheets >= 0 AND Goals_Conceded >= 0
        AND Yellow_Cards >= 0 AND Red_Cards >= 0
    );
END;
