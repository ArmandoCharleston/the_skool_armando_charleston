import duckdb

# Connect to the existing DuckDB database
con = duckdb.connect("database/the_skool.duckdb")

# Check the existing tables
con.sql("SHOW TABLES").show()

# Enable Excel support
con.execute("INSTALL excel")
con.execute("LOAD excel")

# Create a permanent table from Table 4
con.execute("""
    CREATE OR REPLACE TABLE main.municipalities AS
    SELECT *
    FROM read_xlsx(
        'data/resultat_2025.xlsx',
        sheet = 'Tabell 4',
        range = 'A7:I843',
        header = true
    )
    WHERE "Diarienummer" IS NOT NULL
""")

print("Municipalities table created successfully.")

# Verify that both tables exist
con.sql("SHOW TABLES").show()

# Inspect the new table structure
con.sql("DESCRIBE main.municipalities").show()

# Count imported rows
con.sql("""
    SELECT COUNT(*) AS total_rows
    FROM main.municipalities
""").show()

# Preview imported data
con.sql("""
    SELECT *
    FROM main.municipalities
    LIMIT 5
""").show()

# Close the database connection
con.close()