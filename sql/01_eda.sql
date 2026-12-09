-- ==========================================
-- Task 1 - Exploratory Data Analysis
-- ==========================================

-- 1a. Number of applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS "Antal ansökningar"
FROM
    main.applications
GROUP BY
    "Utbildningsområde"
ORDER BY
    "Antal ansökningar" DESC;



-- 1b. Granted applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS "Utbildningar"
FROM
    main.applications
WHERE
    "Beslut" = "Beviljad"
GROUP BY
    "Utbildningsområde"
ORDER BY
    "Utbildningar" DESC;



-- 1c. Rejected applications per education area
SELECT
    "Utbildningsområde",
    COUNT(*) AS "Avslagna_ansökningar"
FROM
    main.applications
WHERE
    "Beslut" = "Avslag"
GROUP BY
    "Utbildningsområde"
ORDER BY
    "Avslagna_ansökningar" DESC;



-- 1d. Granted applications by education name in Data/IT
SELECT 
  "Utbildningsnamn",
  COUNT(*) AS granted_applications
FROM 
  main.applications
WHERE 
  "Utbildningsområde" = 'Data/IT'
AND
  "Beslut" = 'Beviljad'
GROUP BY
  "Utbildningsnamn"
ORDER BY
  granted_applications DESC;



-- 1e. Rejected applications by education name in Data/IT
SELECT 
  "Utbildningsnamn",
  COUNT(*) AS "rejected_applications"
FROM 
  main.applications
WHERE 
  "Utbildningsområde" = 'Data/IT'
AND
  "Beslut" = 'Avslag'
GROUP BY 
  "Utbildningsnamn" 
ORDER BY
"rejected_applications" DESC;



-- 1f. Granted applications by provider and education name
SELECT 
  "Utbildningsanordnare administrativ enhet",
  "Utbildningsnamn",
  COUNT(*) AS granted_applications
FROM
  main.applications
WHERE
  "Beslut" = 'Beviljad'
  AND
  "Utbildningsområde" = 'Data/IT'
GROUP BY
  "Utbildningsanordnare administrativ enhet",
  "Utbildningsnamn"
ORDER BY
  granted_applications DESC 
  ;



-- 1g. Top 5 counties by granted applications

SELECT 
  "Län",
  COUNT(*) AS granted_applications
FROM 
  main.applications
WHERE NOT 
  "Län" = 'Flera kommuner'
AND
  "Beslut" = 'Beviljad'
GROUP BY 
  "län"
ORDER BY
  granted_applications DESC
LIMIT 5;


-- 1h. Share of distance and on-site education

SELECT
    "Utbildningsområde",

    COUNT(*) AS total_applications,

    COUNT(*) FILTER (
        WHERE "Studieform" = 'Distans'
    ) AS distance_applications,

    COUNT(*) FILTER (
        WHERE "Studieform" = 'Bunden'
    ) AS onsite_applications,

    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE "Studieform" = 'Distans'
        ) / COUNT(*), 2
    ) AS distance_percentage,
FROM
    main.applications
GROUP BY
    "Utbildningsområde"
ORDER BY
    total_applications DESC 
;


-- 1i. Education names containing the word AI
SELECT
  "Utbildningsnamn",
  COUNT(*) AS applications
FROM
  main.applications
WHERE
  "Utbildningsnamn" LIKE '%AI%'
  AND
  "Beslut" = 'Beviljad'
    GROUP BY
  "Utbildningsnamn"
ORDER BY
  applications DESC
;

--1i.2. Education names containing the word AI using regex
SELECT
    COUNT(*) AS ai_applications
FROM
    main.applications
WHERE
    regexp_matches("Utbildningsnamn", '\bAI\b', 'i')
ORDER BY 
  ai_applications DESC
;