-- 1) Add License_ID (nullable for existing data)
ALTER TABLE Players
ADD License_ID NVARCHAR(20) NULL;

-- 2) Populate License_ID for existing players
UPDATE Players
SET License_ID = CONCAT('LIC-', RIGHT('000000' + CAST(Player_ID AS VARCHAR(10)), 6))
WHERE License_ID IS NULL;

-- 3) Enforce NOT NULL
ALTER TABLE Players
ALTER COLUMN License_ID NVARCHAR(20) NOT NULL;

-- 4) Enforce uniqueness (Natural Key)
ALTER TABLE Players
ADD CONSTRAINT UQ_Players_LicenseID UNIQUE (License_ID);
