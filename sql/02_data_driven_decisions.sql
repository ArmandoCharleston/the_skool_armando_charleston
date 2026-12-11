-- Task 2: Data-driven decisions
-- The Skool

-- ==========================================
-- Vilka utbildningsnamn har flest beviljade ansökningar inom respektive utbildningsområde?
-- Varför är frågan relevant?
-- The Skool kan använda resultatet för att identifiera vilka utbildningar som oftast får sina ansökningar beviljade inom olika utbildningsområden.

-- Det kan hjälpa företaget att undersöka potentiella utbildningsinriktningar inför framtida ansökningar.

-- 2a. Window Functions
WITH education_counts AS (
    SELECT
        "Utbildningsområde",
        LOWER(TRIM("Utbildningsnamn")) AS "Utbildningsnamn",
        COUNT(*) AS granted_applications
    FROM
        main.applications
    WHERE
        "Beslut" = 'Beviljad'
    GROUP BY
        "Utbildningsområde",
        LOWER(TRIM("Utbildningsnamn"))
        )

SELECT
    *,
    DENSE_RANK() OVER (
        PARTITION BY "Utbildningsområde"
        ORDER BY granted_applications DESC
    ) AS education_rank
FROM
    education_counts
ORDER BY
    "Utbildningsområde" ASC ,
    education_rank ASC
;


-- Vilka utbildningsnamn inom Data/IT har fått minst en beviljad ansökan men inga avslagna ansökningar?
-- Varför är frågan relevant för The Skool?
-- The Skool kan använda resultatet för att identifiera utbildningsinriktningar som endast har fått positiva beslut i det analyserade materialet.

-- Det kan vara ett intressant underlag inför framtida utbildningsansökningar. Det garanterar däremot inte att framtida ansökningar kommer att beviljas.
-- 2b. Set Operations

SELECT
    LOWER(TRIM("Utbildningsnamn")) AS education_name
FROM
    main.applications
WHERE
    "Beslut" = 'Beviljad'
    AND "Utbildningsområde" = 'Data/IT'

EXCEPT

SELECT
    LOWER(TRIM("Utbildningsnamn")) AS education_name
FROM
    main.applications
WHERE
    "Beslut" = 'Avslag'
    AND "Utbildningsområde" = 'Data/IT'

ORDER BY
    education_name ASC
;





-- Hur många beviljade och avslagna ansökningar inom Data/IT är relaterade till IT-säkerhet och cybersäkerhet?
-- Varför är frågan relevant för The Skool?
-- Genom att analysera utbildningar inom IT-säkerhet kan The Skool undersöka hur många ansökningar som har beviljats respektive avslagits inom detta område.
-- 2c. Regular Expressions

SELECT
    LOWER(TRIM("Utbildningsnamn")) AS education_name,

    COUNT(*) AS total_applications,

    COUNT(*) FILTER (
        WHERE "Beslut" = 'Beviljad'
    ) AS granted_applications,

    COUNT(*) FILTER (
        WHERE "Beslut" = 'Avslag'
    ) AS rejected_applications

FROM
    main.applications

WHERE
    "Utbildningsområde" = 'Data/IT'
    AND regexp_matches(        
       "Utbildningsnamn",
        'cyber|security|säkerhet',
         'i'
        )   

GROUP BY
    LOWER(TRIM("Utbildningsnamn"))

ORDER BY
    total_applications DESC;