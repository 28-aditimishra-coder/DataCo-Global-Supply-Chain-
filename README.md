SUPPLY CHAIN DELIVERY PERFORMANCE ANALYSIS 

Database: Supply_Chain_SQL_Database.db
SQL query file: Supply_Chain_SQL_Queries.sql
Query output workbook: Supply_Chain_SQL_Query_Results.xlsx
Python export example: Run_SQL_Queries_in_Python.py

Tables:
- orders: one record per distinct order_id
- customers: one record per distinct customer_id
- order_items: order-item-level data from the cleaned dataset

Rows:
- orders: 65,752
- customers: 20,652
- order_items: 180,519

The SQL file contains 12 queries. Q8 and Q10 use INNER JOIN; Q9 uses LEFT JOIN.
The Excel workbook contains the output of each query and a query register.

To run:
1. Open Supply_Chain_SQL_Database.db using DB Browser for SQLite.
2. Open the Execute SQL tab.
3. Open/copy the contents of Supply_Chain_SQL_Queries.sql.
4. Run the queries and inspect the results.

Important:
The orders and customers tables are derived from the original single cleaned dataset
to demonstrate relational joins for the assignment. They are not independently
collected source tables. Review the results and write your final interpretations
in your own words before submission.

