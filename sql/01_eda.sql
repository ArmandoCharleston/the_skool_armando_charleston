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


-- 1i. Education names containing the word AI