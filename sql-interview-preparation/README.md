# SQL Interview Preparation (PostgreSQL)

A hands-on PostgreSQL practice repository created as part of my preparation for Data Analyst and SQL Developer interviews. This project demonstrates SQL fundamentals, analytical problem-solving, window functions, Common Table Expressions (CTEs), and basic query optimization concepts using a simulated data warehouse environment.

## Project Overview

This repository contains sample datasets and SQL exercises commonly encountered in technical interviews. The scripts cover essential SQL concepts ranging from joins and aggregations to execution plans and indexing.

The exercises were developed and executed using PostgreSQL to strengthen practical SQL skills and reinforce understanding of how queries perform in real-world scenarios.

## Environment

* Database: PostgreSQL
* Tool: pgAdmin
* Schema: `warehouse`

```sql
SET search_path TO warehouse;
```

## Repository Contents

```text
sql-interview-preparation/
│
├── 01_create_tables.sql
├── 02_insert_sample_data.sql
├── 03_sql_practice_queries.sql
├── README.md
```

## Dataset

The project uses four sample tables:

### Customers

Stores customer information.

| Column        | Description                |
| ------------- | -------------------------- |
| customer_id   | Unique customer identifier |
| customer_name | Customer name              |
| city          | Customer city              |

### Orders

Stores customer order transactions.

| Column      | Description             |
| ----------- | ----------------------- |
| order_id    | Unique order identifier |
| customer_id | Customer reference      |
| order_date  | Date of order           |
| amount      | Order amount            |

### Employees

Stores employee salary information.

| Column        | Description                |
| ------------- | -------------------------- |
| employee_id   | Unique employee identifier |
| employee_name | Employee name              |
| department    | Department name            |
| salary        | Employee salary            |

### Monthly Sales

Stores monthly revenue figures.

| Column    | Description     |
| --------- | --------------- |
| month_num | Month sequence  |
| month     | Month name      |
| revenue   | Monthly revenue |

## Topics Covered

### SQL Fundamentals

* SELECT statements
* Aliases
* Filtering

### Joins

* INNER JOIN
* LEFT JOIN

### Aggregations

* SUM()
* COUNT()
* GROUP BY
* HAVING

### Common Table Expressions (CTEs)

Used to simplify complex queries and improve readability.

Example:

```sql
WITH customer_totals AS (
    SELECT customer_id,
           SUM(amount) AS total
    FROM orders
    GROUP BY customer_id
)
SELECT *
FROM customer_totals;
```

### Window Functions

* ROW_NUMBER()
* RANK()
* DENSE_RANK()
* LAG()
* Running Totals using SUM() OVER()

### Analytical Scenarios

* Customer spending analysis
* Identifying high-value customers
* Finding customers without orders
* Duplicate detection
* Salary ranking
* Revenue trend analysis

### Query Optimization Concepts

* Understanding execution plans
* Using EXPLAIN
* Using EXPLAIN ANALYZE
* Creating indexes
* Basic indexing principles

## Practice Exercises Included

### Customer and Order Analysis

* Show all customers and their orders
* Calculate total amount spent by each customer
* Identify customers who spent more than a specified amount
* Find customers who never placed an order

### Employee Analysis

* Find the second highest salary
* Rank employees by salary
* Assign row numbers within departments
* Detect duplicate salaries

### Revenue Analysis

* Compare monthly revenue with the previous month using LAG()
* Calculate running total revenue

### Performance and Optimization

* Create indexes to improve query performance

```sql
CREATE INDEX idx_orders_customer
ON orders(customer_id);
```

* Examine execution plans

```sql
EXPLAIN
SELECT customer_id
FROM customers
WHERE customer_id = 1;
```

* Analyze actual query performance

```sql
EXPLAIN ANALYZE
SELECT *
FROM customers
WHERE customer_id = 1;
```

## Key Learnings

Through this project, I strengthened my understanding of:

* Writing clean and efficient SQL queries
* Solving analytical problems using SQL
* Applying window functions to real-world scenarios
* Structuring queries using CTEs
* Understanding the impact of indexes
* Interpreting PostgreSQL execution plans
* Developing interview-ready SQL skills

## About Me

I am a Data Analyst and IT Professional with experience in banking systems support, SQL-based investigations, and operational reporting. I have hands-on experience with SQL, Python, Power BI, Tableau, and Advanced Excel, and I enjoy transforming data into actionable insights that support business decision-making.

GitHub: https://github.com/leoloujeffreydev

---

*This repository reflects my continuous learning journey and commitment to improving my SQL and analytical skills through practical, hands-on exercises.*
