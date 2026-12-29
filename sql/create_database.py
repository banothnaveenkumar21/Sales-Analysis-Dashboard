
import pandas as pd
import sqlite3

# Load cleaned dataset
df = pd.read_csv("dataset/superstore_cleaned.csv")

# Create SQLite database
connection = sqlite3.connect("sql/sales.db")

# Import dataset into database
df.to_sql(
    "sales",
    connection,
    if_exists="replace",
    index=False
)

print("Database created successfully!")

# Check total records
result = pd.read_sql_query(
    "SELECT COUNT(*) AS total_records FROM sales",
    connection
)

print(result)

connection.close()
