-- Join applications and municipalities using the application reference number
SELECT
    a."Diarienummer",
    a."Utbildningsnamn",
    a."Utbildningsanordnare administrativ enhet",
    a."Beslut" AS application_decision,
    m."Beslut" AS municipality_decision,
    m."Län",
    m."Kommun"
FROM
    main.applications AS a
INNER JOIN
    main.municipalities AS m
ON
    a."Diarienummer" = m."Diarienummer";



-- Analyze decisions across municipalities
-- Count municipalities and unique decisions per application
SELECT
    "Diarienummer",
    COUNT(DISTINCT "Kommun") AS municipality_count,
    COUNT(DISTINCT "Beslut") AS decision_count
FROM
    main.municipalities
GROUP BY
    "Diarienummer"
ORDER BY
    decision_count DESC;

---- Identify applications with different decisions
SELECT
    "Diarienummer",
    COUNT(DISTINCT "Beslut") AS decision_count
FROM
    main.municipalities
GROUP BY
    "Diarienummer"
HAVING
    COUNT(DISTINCT "Beslut") > 1;

-- Check for missing decisions
SELECT
    COUNT(*) AS missing_decisions
FROM
    main.municipalities
WHERE
    "Beslut" IS NULL;

----------------------------------------------------
-- Check decision consistency between both tables
SELECT
    a."Diarienummer",
    a."Beslut" AS application_decision,
    m."Beslut" AS municipality_decision
FROM main.applications AS a
INNER JOIN main.municipalities AS m
    ON a."Diarienummer" = m."Diarienummer"
WHERE a."Beslut" IS DISTINCT FROM m."Beslut";


-- Count applications by number of municipalities
SELECT
    "Antal kommuner",
    COUNT(*) AS total_applications
FROM
    main.applications
GROUP BY
    "Antal kommuner"
ORDER BY
    "Antal kommuner" ASC;



-- Count applications covering multiple municipalities
SELECT
    COUNT(DISTINCT "Diarienummer")
        AS multi_municipality_applications
FROM
    main.applications
WHERE
    "Antal kommuner" > 1;

--------------------------------------------------------------

-- Identify providers with the most municipalities

-- Combine municipality information from both tables
SELECT
    a."Diarienummer",
    a."Utbildningsanordnare administrativ enhet",
    a."Beslut",
    COALESCE(m."Kommun", a."Kommun") AS municipality,
    COALESCE(m."Län", a."Län") AS county
FROM
    main.applications AS a
LEFT JOIN
    main.municipalities AS m
ON
    a."Diarienummer" = m."Diarienummer";

-- Count unique municipalities per education provider

SELECT
    a."Utbildningsanordnare administrativ enhet"
        AS education_provider,

    COUNT(DISTINCT COALESCE(m."Kommun", a."Kommun"))
        AS municipality_count

FROM
    main.applications AS a

LEFT JOIN
    main.municipalities AS m
ON
    a."Diarienummer" = m."Diarienummer"

WHERE
    COALESCE(m."Kommun", a."Kommun") <> 'Flera kommuner'

GROUP BY
    a."Utbildningsanordnare administrativ enhet"

ORDER BY
    municipality_count DESC
LIMIT 5;