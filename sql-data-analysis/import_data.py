import pandas as pd
import sqlite3

# 1. Load the CSV dataset
df = pd.read_csv("data/online_retail.csv")

# 2. Create and connect to the database
conn = sqlite3.connect("sales.db")

# 3. Store the dataframe as a SQL table
df.to_sql("sales", conn, if_exists="replace", index=False)

# 4. Close the database connection
conn.close()

print("Database created successfully!")
print("Rows imported:", len(df))

from pathlib import Path

print("Database location:", Path("sales.db").resolve())
print("Database exists:", Path("sales.db").exists())