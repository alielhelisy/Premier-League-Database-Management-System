UPDATE Players
SET Birth_Date =
    DATEADD(
        DAY,
        ABS(CHECKSUM(NEWID())) % 365,
        DATEADD(
            YEAR,
            ABS(CHECKSUM(NEWID())) % 12,
            '1995-01-01'
        )
    );
