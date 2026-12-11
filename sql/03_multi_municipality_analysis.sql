import duckdb

# Connect to the existing DuckDB database
con = duckdb.connect("database/the_skool.duckdb")

# Check the existing tables
con.sql("SHOW TABLES").show()

# Close the database connection
con.close()