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
    "Utbildningsområde" ASC  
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
    AND "Utbildningsområde" = 'Data/it'

ORDER BY
    education_name ASC
LIMIT 10;






-- 2c. Regular Expressions