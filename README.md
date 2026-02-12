# Retail Sales Data Analysis Project

## Project Overview

This project demonstrates an end-to-end **Data Analytics workflow** using **PostgreSQL and Power BI**.
The goal of the project is to analyze retail sales data to extract meaningful business insights such as revenue trends, product performance, and regional sales distribution.

The project simulates a real-world analyst workflow:

* Importing raw data
* Creating database tables
* Writing SQL queries for analysis
* Exporting cleaned data
* Building dashboards in Power BI

---

## Tech Stack

* PostgreSQL
* SQL
* Power BI
* CSV Dataset

---

## Dataset Description

The dataset contains retail order records with the following fields:

* order_id
* customer_id
* order_date
* region
* category
* product_name
* sales
* profit

The dataset represents multi-year transactional sales data across different regions and product categories.

---

## Project Workflow

### Step 1: Database Setup

A table named `orders` is created in PostgreSQL.

File:
setup.sql

```sql
CREATE TABLE orders (
    order_id INT,
    customer_id VARCHAR(20),
    order_date DATE,
    region VARCHAR(20),
    category VARCHAR(50),
    product_name VARCHAR(100),
    sales NUMERIC,
    profit NUMERIC
);
```

---

### Step 2: Data Import

The CSV dataset is imported into PostgreSQL using the import wizard or COPY command.

Example:

```sql
SELECT COUNT(*) FROM orders;
```

---

### Step 3: SQL Analysis

Business analysis queries were written to understand sales performance.

File:
analysis.sql

Examples include:

#### Total Revenue

```sql
SELECT SUM(sales) AS total_revenue
FROM orders;
```

#### Revenue by Category

```sql
SELECT category, SUM(sales) AS revenue
FROM orders
GROUP BY category
ORDER BY revenue DESC;
```

#### Monthly Sales Trend

```sql
SELECT DATE_TRUNC('month', order_date) AS month,
       SUM(sales) AS revenue
FROM orders
GROUP BY month
ORDER BY month;
```

#### Product Sales Ranking (Window Function)

```sql
WITH product_sales AS (
    SELECT product_name, SUM(sales) AS total_sales
    FROM orders
    GROUP BY product_name
)
SELECT product_name,
       total_sales,
       RANK() OVER (ORDER BY total_sales DESC) AS rank
FROM product_sales;
```

---

## Power BI Dashboard

The exported dataset was used to build a **Retail Sales Dashboard** in Power BI.

Dashboard Pages:

1. Executive Overview
2. Product Performance
3. Regional Sales
4. Monthly Trends

Key visuals include:

* KPI cards (Total Revenue, Total Profit)
* Bar charts for category performance
* Regional sales comparison
* Monthly revenue trend line chart

---

## Project Outcomes

This project demonstrates the ability to:

* Design database tables
* Perform SQL aggregation and window functions
* Clean and export data
* Build interactive dashboards
* Generate business insights from raw data

---

## How to Run This Project

1. Create a PostgreSQL database
2. Run `setup.sql`
3. Import the CSV dataset into the `orders` table
4. Run queries from `analysis.sql`
5. Load the exported CSV into Power BI
6. Open the `.pbix` dashboard file

---

## Author

Data Analyst Portfolio Project
