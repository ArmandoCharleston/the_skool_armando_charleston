# The Skool – Dataanalys 2025

## Om projektet

Välkommen till mitt projekt! Här analyserar jag MYH:s ansökningsresultat från 2025 för att hjälpa The Skool att fatta bättre beslut inför framtida utbildningsansökningar.

## Datakälla

Datan kommer från Myndigheten för yrkeshögskolans (MYH) ansökningsomgång 2025.

- **Tabell 3:** Utbildningar, ansökningar, beslut och studieformer.
- **Tabell 4:** Detaljerad kommuninformation för ansökningar som omfattar flera kommuner.

## Innehåll

- **Uppgift 0:** Import och verifiering av Excel-data i DuckDB.
- **Uppgift 1:** Analys av utbildningsområden, ansökningar och studieformer.
- **Uppgift 2:** Egna frågeställningar med Window Functions, Set Operations och Regular Expressions.
- **Uppgift 3:** Analys av utbildningsanordnare, kommuner och beslut med Python och SQL (VG).

## Verktyg

DuckDB, SQL, Python, UV, VS Code och GitHub.

## Resultat

Analysresultat och screenshots finns i projektets mappar. Nedan visas några exempel från mina analyser.

### Ansökningar per utbildningsområde

![Ansökningar per utbildningsområde](screenshots/01a_applications_per_area.png)

Här analyserar jag antalet ansökningar inom respektive utbildningsområde med hjälp av COUNT och GROUP BY.

### Distansutbildningar och bundna utbildningar

![Studieformer](screenshots/01h_study_form_percentage.png)

Här beräknar jag procentandelen distansutbildningar och bundna utbildningar inom varje utbildningsområde.

### Window Functions

![Window Functions](screenshots/02a_window_functions.png)

Med DENSE_RANK rangordnar jag utbildningsnamnen utifrån antalet beviljade ansökningar inom respektive utbildningsområde.

### Set Operations

![Set Operations](screenshots/02b_set_operations.png)

Med EXCEPT identifierar jag utbildningsnamn inom Data/IT som har fått minst en beviljad ansökan men inga avslag.

### Regular Expressions

![Regular Expressions](screenshots/02c_regular_expressions.png)

Med Regex identifierar jag utbildningsnamn relaterade till IT-säkerhet och analyserar deras beslut.

### Kommunanalys – VG

![Ansökningar i flera kommuner](screenshots/03_04_multi_municipality_count.png)


Med LEFT JOIN, COALESCE och COUNT DISTINCT identifierar jag utbildningsanordnarna med störst geografisk spridning bland sina ansökningar.

## Lärdomar

Genom projektet har jag utvecklat mina kunskaper inom SQL, DuckDB och Python. Jag har även lärt mig att kombinera tabeller, kontrollera datakvalitet, felsöka och använda data som underlag för beslut.

## AI-användning

ChatGPT har använts som stöd och förståelse av SQL 

## Slutsats

Projektet visar hur rådata kan omvandlas till användbar information och hjälpa The Skool att fatta mer välgrundade beslut inför framtida utbildningsansökningar.

## Presentation och länkar

- [Presentation – PDF](presentation/the_skool_visual.pdf)
- [Videoinspelning – Google Drive](https://drive.google.com/file/d/1QBVQjVyihf9MnFAmWF8o2VDicw9NXLHE/view?usp=sharing)
- [GitHub Repository](https://github.com/ArmandoCharleston/the_skool_armando_charleston)

