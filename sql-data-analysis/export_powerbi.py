import pandas as pd
import sqlite3

# Connect to the database
conn = sqlite3.connect("sales.db")

# SQL query
query = """
WITH revenue_comparison AS (
    SELECT
        month,
        monthly_revenue,
        LAG(monthly_revenue) OVER (
            ORDER BY month
        ) AS previous_revenue
    FROM monthly_sales
)

SELECT
    month,
    monthly_revenue,
    previous_revenue,
    CASE
        WHEN month < '2011-12' THEN
            ROUND(
                (monthly_revenue - previous_revenue)
                / NULLIF(previous_revenue, 0) * 100, 2
            )
        ELSE NULL
    END AS revenue_growth_pct,
    CASE
        WHEN month = '2011-12' THEN 'Partial'
        ELSE 'Complete'
    END AS month_status
FROM revenue_comparison
ORDER BY month;
"""

# Execute the SQL query
df = pd.read_sql_query(query, conn)

# Export the results
df.to_csv("data/monthly_performance.csv", index=False)

# Close the database connection
conn.close()

print("Export successful!")
print(df)