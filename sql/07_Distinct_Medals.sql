USE OlympicsAnalysis;
GO

/* =========================================================
   07 - DISTINCT MEDALS
   Each row in dbo.Olympics is ONE ATHLETE's medal, so a team
   gold (for example a basketball team) appears many times.
   This script counts actual MEDALS AWARDED: one per
   year / event / medal type / country.
   ========================================================= */

-- 1. View: one row per medal awarded
CREATE OR ALTER VIEW dbo.vw_Medals_Distinct
AS
SELECT DISTINCT
    Year,
    Sport,
    Discipline,
    Event,
    Event_gender,
    Medal,
    Country_Code,
    Country
FROM dbo.Olympics;
GO


-- 2. Athlete-level records vs medals awarded
SELECT
    (SELECT COUNT(*) FROM dbo.Olympics)            AS Athlete_Records,   -- expect 15,315
    (SELECT COUNT(*) FROM dbo.vw_Medals_Distinct)  AS Medals_Awarded;    -- expect about 7,130
GO


-- 3. Top 10 countries by medals awarded, compared with athlete records
WITH medals AS
(
    SELECT
        Country,
        COUNT(*) AS Medals_Awarded,
        SUM(CASE WHEN Medal = 'Gold'   THEN 1 ELSE 0 END) AS Gold,
        SUM(CASE WHEN Medal = 'Silver' THEN 1 ELSE 0 END) AS Silver,
        SUM(CASE WHEN Medal = 'Bronze' THEN 1 ELSE 0 END) AS Bronze
    FROM dbo.vw_Medals_Distinct
    GROUP BY Country
),
records AS
(
    SELECT Country, COUNT(*) AS Athlete_Records
    FROM dbo.Olympics
    GROUP BY Country
)
SELECT TOP 10
    m.Country,
    m.Medals_Awarded,
    m.Gold,
    m.Silver,
    m.Bronze,
    r.Athlete_Records,
    RANK() OVER (ORDER BY m.Medals_Awarded DESC) AS Rank_By_Medals,
    RANK() OVER (ORDER BY r.Athlete_Records DESC) AS Rank_By_Records
FROM medals m
JOIN records r
    ON m.Country = r.Country
ORDER BY m.Medals_Awarded DESC;
GO


-- 4. Top 10 sports by medals awarded, compared with athlete records
WITH medals AS
(
    SELECT Sport, COUNT(*) AS Medals_Awarded
    FROM dbo.vw_Medals_Distinct
    GROUP BY Sport
),
records AS
(
    SELECT Sport, COUNT(*) AS Athlete_Records
    FROM dbo.Olympics
    GROUP BY Sport
)
SELECT TOP 10
    m.Sport,
    m.Medals_Awarded,
    r.Athlete_Records,
    CAST(1.0 * r.Athlete_Records / m.Medals_Awarded AS DECIMAL(5,1)) AS Records_Per_Medal,
    RANK() OVER (ORDER BY m.Medals_Awarded DESC) AS Rank_By_Medals,
    RANK() OVER (ORDER BY r.Athlete_Records DESC) AS Rank_By_Records
FROM medals m
JOIN records r
    ON m.Sport = r.Sport
ORDER BY m.Medals_Awarded DESC;
GO


-- 5. Medals awarded by Olympic year, with the share of women's events
SELECT
    Year,
    COUNT(*) AS Medals_Awarded,
    SUM(CASE WHEN Event_gender = 'W' THEN 1 ELSE 0 END) AS Womens_Event_Medals,
    CAST(100.0 * SUM(CASE WHEN Event_gender = 'W' THEN 1 ELSE 0 END) / COUNT(*)
         AS DECIMAL(5,1)) AS Pct_Womens_Events
FROM dbo.vw_Medals_Distinct
GROUP BY Year
ORDER BY Year;
GO
