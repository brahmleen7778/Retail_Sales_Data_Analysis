SELECT COUNT(*) FROM orders;
SELECT * FROM orders LIMIT 10;

--Totsls revenue
SELECT SUM(sales) AS total_revenue
FROM orders;

--Revenue by category
SELECT category, SUM(sales) AS revenue
FROM orders
GROUP BY category
ORDER BY revenue DESC;

--Monthly sales trend
--DATE_TRUNC() is a PostgreSQL date function used to truncate (cut down) a date/time value to a specific level of precision — like year, month, day, hour, etc.
--This converts every date into the first day of that month.
--So PostgreSQL can group all rows from the same month together.
--Think of it as rounding a timestamp to the beginning of a time period.
--This is basically doing:
--“Group all orders by month and calculate total sales per month.”
--Without DATE_TRUNC, every individual date would be treated separately.
SELECT
DATE_TRUNC('month', order_date) AS month,
SUM(sales) AS monthly_sales
FROM orders
GROUP BY month
ORDER BY month;

--Region wise revenue
SELECT region, SUM(sales) AS revenue
FROM orders
GROUP BY region
ORDER BY revenue DESC;

--Top 10 Products
SELECT
product_name,
SUM(sales) AS total_sales
FROM orders
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

--Profit margin by category
SELECT
category,
SUM(profit) / SUM(sales) * 100 AS profit_margin
FROM orders
GROUP BY category;

--Customer repeat rate
/* SELECT
COUNT(*) FILTER (WHERE order_count > 1) * 100.0 / COUNT(*) AS repeat_customer_percentage
FROM (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    GROUP BY customer_id
) t;
*/
--We write a sub query, and a subquery needs an alias so we name a temporary table as temp_table
WITH customer_orders AS (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    GROUP BY customer_id
)
SELECT
COUNT(*) FILTER (WHERE order_count > 1) * 100.0 / COUNT(*)
AS repeat_customer_percentage
FROM customer_orders;

--CTE + Window Function
WITH product_sales AS (
    SELECT product_name, SUM(sales) AS total_sales
    FROM orders
    GROUP BY product_name
)
SELECT
product_name,
total_sales,
RANK() OVER (ORDER BY total_sales DESC) AS rank
FROM product_sales;
/* 
CTE (product-level aggregation)
WITH product_sales AS (
    SELECT product_name, SUM(sales) AS total_sales
    FROM orders
    GROUP BY product_name
)

Window function ranking
RANK() OVER (ORDER BY total_sales DESC)


This ranks products by sales without collapsing rows.
*/