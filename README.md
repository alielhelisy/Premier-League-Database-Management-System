# Premier League Database Management System

A Microsoft SQL Server database project that models a Premier League season. The project includes database schema design, generated sample data, business rules, triggers, analytical queries, set theory queries, UML documentation, and project report PDFs.

## Project Overview

This database stores and analyzes football league information for clubs, players, coaches, referees, stadiums, matches, player statistics, goalkeeper statistics, coach statistics, and match results.

The project demonstrates:

- Relational database schema design
- Primary key and foreign key relationships
- One-to-one and one-to-many relationships
- Data insertion using T-SQL scripts
- Check constraints and business rules
- Triggers for data validation
- Analytical SQL queries
- Set theory operations using `UNION`, `INTERSECT`, and `EXCEPT`
- UML/database diagram documentation

## Database Entities

The main database tables are:

- `Stadiums`
- `Clubs`
- `Competitions`
- `Referees`
- `Players`
- `Player_Stamina`
- `Coaches`
- `Matches`
- `Player_Statistics`
- `Goalkeeper_Statistics`
- `Coach_Statistics`
- `Match_Results`

## Files

| File | Description |
| --- | --- |
| `CreateTables.sql` | Creates the core database tables and relationships. |
| `Adding Data.sql` | Inserts generated sample data for clubs, players, matches, statistics, coaches, referees, and stadiums. |
| `Data Rules.sql` | Adds check constraints for data validation and consistency. |
| `Triggers.sql` | Adds triggers to enforce goalkeeper-only goalkeeper statistics and prevent a club from playing itself. |
| `AddMatchResults.sql` | Creates the `Match_Results` table. |
| `Match Results.sql` | Inserts match result records. |
| `Queries.sql` | Contains analytical queries such as top scorers, top assists, clean sheets, cards, coach performance, and club averages. |
| `Set Theory.sql` | Demonstrates `UNION`, `INTERSECT`, and `EXCEPT` queries. |
| `Insert Data Check.sql` | Checks row counts after inserting data. |
| `Add Player License ID.sql` | Adds a player license ID field. |
| `Add Minutes Played To Player Stats.sql` | Adds minutes played support to player statistics. |
| `Calculate Minutes Played.sql` | Calculates or updates minutes played values. |
| `Update Birth Date.sql` | Updates player birth date information. |
| `Nationalities.sql` | Updates or manages nationality data. |
| `UML.png` | UML/database diagram image. |
| `Premier league.pdf` | Main project report/documentation. |
| `Premier league Problems and Solutions.pdf` | Problems and solutions documentation. |

## How to Run

Use Microsoft SQL Server Management Studio, Azure Data Studio, or another SQL Server-compatible tool.

Recommended execution order:

1. Create a new SQL Server database.
2. Run `CreateTables.sql`.
3. Run `Data Rules.sql`.
4. Run `Triggers.sql`.
5. Run `Adding Data.sql`.
6. Run `AddMatchResults.sql`.
7. Run `Match Results.sql`.
8. Run optional update scripts, such as player license IDs, birth dates, nationalities, and minutes played.
9. Run `Insert Data Check.sql` to verify inserted row counts.
10. Run `Queries.sql` and `Set Theory.sql` to analyze the data.

## Example Analysis Queries

The project includes queries for:

- Top 10 goal scorers
- Top 10 assist providers
- Goalkeepers with the most saves
- Goalkeepers with the most clean sheets
- Players with the most yellow or red cards
- Own goal leaders
- Best coaches by win percentage
- Average goals per club
- Average stamina per club
- Match count per stadium
- Referees with the most matches
- High-performance players
- Teams with 1-0 wins

## Business Rules

The database includes constraints and triggers to protect data quality, including:

- Player stamina attributes must be between 0 and 100.
- Shirt numbers must be between 1 and 99 when provided.
- Player, goalkeeper, and coach statistics must remain non-negative.
- Coach wins, draws, and losses must equal matches played.
- Only players with position `GK` can be inserted into `Goalkeeper_Statistics`.
- A club cannot play a match against itself.

## Author

Ali Elhelisy

