-- SQL Retail Sales Analysis -Project1
-- Create Table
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

-- Data Analysis, Business Key Problems And Answers
-- A SQL query to retrieve all columns for sales made on '2022-11-05:
SELECT * FROM retail_sales WHERE sale_date = '2022-11-05';

-- A SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
SELECT * FROM retail_sales WHERE category= 'Clothing' AND 
quantiy >= 4 AND 
(sale_date BETWEEN '2022-11-01' AND '2022-11-30' );

-- A SQL query to calculate the total sales (total_sale) for each category.:
SELECT SUM(total_sale) AS TOTAL, category FROM retail_sales group by category ;

-- A SQL query to find the average age of customers who purchased items from the 'Beauty' category.:
SELECT AVG(age) AS avg_age FROM retail_sales 
WHERE category = 'Beauty';

-- A SQL query to find all transactions where the total_sale is greater than 1000.:
SELECT * FROM retail_sales WHERE total_sale > 1000;

-- A SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:
SELECT COUNT(transactionS_id) AS number_transactions , gender, category 
FROM retail_sales 
GROUP BY category, gender
ORDER BY category;

-- A SQL query to calculate the average sale for each month. Find out best selling month in each year:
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

-- A SQL query to find the top 5 customers based on the highest total sales **:
SELECT SUM(total_sale), customer_id FROM retail_sales 
GROUP BY customer_id
ORDER BY 1 DESC
LIMIT 5;

-- A SQL query to find the number of unique customers who purchased items from each category.:
SELECT count(DISTINCT customer_id), category FROM retail_sales 
group by category;

-- A SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)
SELECT COUNT(*) AS number_of_orders, 'Morning' AS shift FROM retail_sales
WHERE EXTRACT(HOUR from sale_time) < 12
UNION 
SELECT COUNT(*) AS number_of_orders, 'Afternoon' AS shift FROM retail_sales
WHERE EXTRACT(HOUR from sale_time) BETWEEN 12 AND 17
UNION
SELECT COUNT(*) AS number_of_orders, 'Evening' AS shift FROM retail_sales
WHERE EXTRACT(HOUR from sale_time) > 17;

