# Retail Sales Analysis SQL Project

## Project Overview

**Project Title**: Retail Sales Analysis  
**Level**: Beginner  
**Database**: `retail_sales_clean`

This project is designed to demonstrate SQL skills and techniques typically used by data analysts to explore, clean, and analyze retail sales data. The project involves setting up a retail sales database, performing exploratory data analysis (EDA), and answering specific business questions through SQL queries. This project is ideal for those who are starting their journey in data analysis and want to build a solid foundation in SQL.

## Objectives

1. **Set up a retail sales database**: Create and populate a retail sales database with the provided sales data.
2. **Data Cleaning**: Identify and remove any records with missing or null values.
3. **Exploratory Data Analysis (EDA)**: Perform basic exploratory data analysis to understand the dataset.
4. **Business Analysis**: Use SQL to answer specific business questions and derive insights from the sales data.

## Project Structure

### 1. Database Setup

- **Database Creation**: The project starts by creating a database named `retail_sales_clean`.
- **Table Creation**: A table named `retail_sales_clean` is created to store the sales data. The table structure includes columns for transaction ID, sale date, sale time, customer ID, gender, age, product category, quantity sold, price per unit, cost of goods sold (COGS), and total sale amount.

```sql
CREATE DATABASE p1_retail_db;

CREATE TABLE retail_sales(
	transactions_id INT PRIMARY KEY,
	sale_date DATE,
    sale_time TIME,
    customer_id	INT,
    gender VARCHAR(15),
    age	INT,
    category VARCHAR(15),	
    quantiy	INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);
```

### 2. Data Exploration & Cleaning

- **Record Count**: Determine the total number of records in the dataset.
- **Customer Count**: Find out how many unique customers are in the dataset.
- **Category Count**: Identify all unique product categories in the dataset.
- **Null Value Check**: Check for any null values in the dataset and delete records with missing data.

```sql
SELECT * FROM retail_sales ;

SELECT * FROM retail_sales 
LIMIT 10;

SELECT COUNT(*) FROM retail_sales;

-- Data Cleaning 
-- Checking If There Is Any Null Values 
SELECT COUNT(*) FROM retail_sales WHERE transactions_id IS NULL;

SELECT COUNT(*) FROM retail_sales WHERE sale_date IS NULL;

SELECT COUNT(*) FROM retail_sales WHERE sale_time IS NULL;

SELECT * FROM retail_sales 
WHERE customer_id IS NULL 
OR gender IS NULL
OR age IS NULL
OR category IS NULL
OR quantiy IS NULL
OR price_per_unit IS NULL
OR cogs IS NULL
OR total_sale IS NULL;

-- Data Exploration
-- how many sales we have ?
SELECT COUNT(*) AS total_sail FROM retail_sales;

-- how many customers we have ? 
SELECT COUNT(*) FROM(
	SELECT COUNT(customer_id) AS TOTAL FROM retail_sales group by customer_id ) AS num_customers;
    
-- how many unique category we have ?
SELECT COUNT(DISTINCT category) AS total_category FROM retail_sales ; 
SELECT DISTINCT category FROM retail_sales ; 


```

### 3. Data Analysis & Findings

The following SQL queries were developed to answer specific business questions:

1. **Write a SQL query to retrieve all columns for sales made on '2022-11-05**:
```sql
SELECT * FROM retail_sales WHERE sale_date = '2022-11-05';
```

2. **Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022**:
```sql
SELECT * FROM retail_sales WHERE category= 'Clothing' AND 
quantiy >= 4 AND 
(sale_date BETWEEN '2022-11-01' AND '2022-11-30' );

```

3. **Write a SQL query to calculate the total sales (total_sale) for each category.**:
```sql
SELECT SUM(total_sale) AS TOTAL, category FROM retail_sales group by category ;
```

4. **Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.**:
```sql
SELECT AVG(age) AS avg_age FROM retail_sales 
WHERE category = 'Beauty';

```

5. **Write a SQL query to find all transactions where the total_sale is greater than 1000.**:
```sql
SELECT * FROM retail_sales WHERE total_sale > 1000;
```

6. **Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.**:
```sql
SELECT COUNT(transactionS_id) AS number_transactions , gender, category 
FROM retail_sales 
GROUP BY category, gender
ORDER BY category;

```

7. **Write a SQL query to calculate the average sale for each month. Find out best selling month in each year**:
```sql
WITH cte_1 AS (
    SELECT 
        ROUND(AVG(total_sale)) AS avg_sale,
        EXTRACT(MONTH FROM sale_date) AS month,
        EXTRACT(YEAR FROM sale_date) AS year
    FROM retail_sales
    GROUP BY `year`, `month`
)

SELECT `year`, `month`, avg_sale AS max_avg_sale
FROM cte_1 c1
WHERE avg_sale = (
    SELECT MAX(c2.avg_sale)
    FROM cte_1 c2
    WHERE c2.year = c1.year
);
```

8. **Write a SQL query to find the top 5 customers based on the highest total sales **:
```sql
SELECT SUM(total_sale), customer_id FROM retail_sales 
GROUP BY customer_id
ORDER BY 1 DESC
LIMIT 5;
```

9. **Write a SQL query to find the number of unique customers who purchased items from each category.**:
```sql
SELECT count(DISTINCT customer_id), category FROM retail_sales 
group by category;

```

10. **Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)**:
```sql
SELECT COUNT(*) AS number_of_orders, 'Morning' AS shift FROM retail_sales
WHERE EXTRACT(HOUR from sale_time) < 12
UNION 
SELECT COUNT(*) AS number_of_orders, 'Afternoon' AS shift FROM retail_sales
WHERE EXTRACT(HOUR from sale_time) BETWEEN 12 AND 17
UNION
SELECT COUNT(*) AS number_of_orders, 'Evening' AS shift FROM retail_sales
WHERE EXTRACT(HOUR from sale_time) > 17;

```

## Findings

- **Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
- **High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
- **Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
- **Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

## Reports

- **Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
- **Trend Analysis**: Insights into sales trends across different months and shifts.
- **Customer Insights**: Reports on top customers and unique customer counts per category.

## Conclusion

This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.

## Author - Ikram Oudada
