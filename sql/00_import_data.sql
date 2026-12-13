-- Task 0 - Data ingestion

-- Install and load Excel extension
INSTALL excel;
LOAD excel;

-- Import Table 3 from Excel
CREATE OR REPLACE TABLE main.applications AS
SELECT *
FROM read_xlsx(
    'data/resultat_2025.xlsx',
    sheet = 'Tabell 3',
    range = 'A7:AB1191',
    header = true,
    stop_at_empty = false
)
WHERE "Diarienummer" IS NOT NULL;

-- Show available tables
SHOW TABLES;

-- Inspect table structure
DESC main.applications;

-- Preview imported data
SELECT *
FROM main.applications
LIMIT 5;

-- Verify imported applications
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "Diarienummer") AS unique_applications
FROM main.applications;

-- Inspect education areas
SELECT DISTINCT "Utbildningsområde"
FROM main.applications;

-- Inspect data quality
SUMMARIZE main.applications;