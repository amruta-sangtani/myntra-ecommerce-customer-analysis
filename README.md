# Myntra E-Commerce Data Analysis Using MySQL

## Project overview
This project explores Myntra e-commerce product data using MySQL 8.0 and MySQL Workbench. The SQL script covers data exploration, brand and product analysis, pricing and discounts, customer ratings, data-quality checks, subqueries, CTEs, window functions, views, and stored procedures.

## Dataset profile
- CSV records: 10
- Columns: 59
- Important attributes: Product ID, Product Name, Brand, List Price, Sale Price, Discount Percentage, Average Rating, Total Number Of Ratings, Gender, Color, Availability, and product categories.
- Note: the source data contains size variants. Row count should not be interpreted as the number of unique products; use `COUNT(DISTINCT \`Product Id\`)` to count distinct product IDs.

## Tools
- MySQL 8.0
- MySQL Workbench 8.0
- SQL
- CSV

## SQL topics demonstrated
- SELECT, DISTINCT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- CASE expressions
- Subqueries and CTEs
- Window functions (RANK and DENSE_RANK)
- NULL and duplicate checks
- Views
- Stored procedures

## Repository contents
- `Myntra_Ecommerce_Analysis.sql` — SQL script supplied for the project.
- `dataset/` — local copy of the CSV dataset. **Do not publish this file until its source license/terms explicitly permit redistribution.**
- `screenshots/` — add genuine screenshots captured from MySQL Workbench after running the queries.
- `visualizations/` — charts generated from the supplied CSV for presentation.

## How to run
1. Install MySQL 8.0 and open MySQL Workbench.
2. Import the CSV into a database named `myntra_ecommerce` and a table named `myntra_products`.
3. Open `Myntra_Ecommerce_Analysis.sql`.
4. Confirm the database and table names match your import.
5. Execute the script in sections and review each result grid.

## Dataset source and attribution
The original download URL and license have not yet been provided or independently confirmed. Before making this repository public, replace this section with the original dataset page URL, author/uploader attribution, and license terms. If redistribution is not permitted or unclear, remove the CSV from the public repository and retain only this source note.

## Limitations
This is a small sample (10 rows), not a representative measure of the entire Myntra catalogue or customer base. Some rows represent size variants of the same product. Findings should be described as observations about this supplied sample only, not as conclusions about all Myntra customers or products.

## Screenshots
Add authentic MySQL Workbench screenshots to `screenshots/`. Generated charts in `visualizations/` are supporting visuals and are not screenshots of SQL execution.

## Author
Add your name and relevant course/program details here if you wish.
