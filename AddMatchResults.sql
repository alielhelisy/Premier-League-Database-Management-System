CREATE TABLE Match_Results (
    Match_ID INT PRIMARY KEY,
    Home_Goals INT NOT NULL CHECK (Home_Goals >= 0 AND Home_Goals <= 20),
    Away_Goals INT NOT NULL CHECK (Away_Goals >= 0 AND Away_Goals <= 20),
    FOREIGN KEY (Match_ID) REFERENCES Matches(Match_ID)
);
