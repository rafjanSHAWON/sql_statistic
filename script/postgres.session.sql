--===========================================================================================
/*
This PostgreSQL project demonstrates how to explore and analyze real-world data using SQL.
The analysis covers statistical methods, a basic overview of the dataset
 (total rows, missing values, unique records),
 and key descriptive insights to understand data distribution and quality.
*/
--============================================================================================
--============================================================================================

--                             Create Table           
--============================================================================================

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    product_id INT,
    sale_date DATE,
    sales_rep VARCHAR(50),
    region VARCHAR(50),
    sales_amount NUMERIC(10,2),
    quantity_sold INT,
    product_category VARCHAR(50),
    unit_cost NUMERIC(10,2),
    unit_price NUMERIC(10,2),
    customer_type VARCHAR(20),
    discount NUMERIC(5,2),
    payment_method VARCHAR(30),
    sales_channel VARCHAR(30),
    region_and_sales_rep VARCHAR(100)
);

SELECT * FROM sales;
--==========================================================================================
--==========================================================================================
-- Insert Data in the table

COPY sales
FROM 'F:\SQL_EDA2\sales_data.csv'
DELIMITER ',' CSV HEADER;

--===========================================================================================
-- Get Basic statistic
-- Use simple aggregates to understand your data's spread.
--===========================================================================================
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS unique_rows,
    MIN(sales_amount) AS min_amount,
    MAX(sales_amount) AS max_amount,
    AVG(sales_amount) AS avg_amount,
    STDDEV(sales_amount) AS stddev_amount,
    VARIANCE(sales_amount) AS variance_amount
FROM
    sales;

-- ===========================================================================================
-- Month-by- Month AVG, Variance & StdDev(Most Common)
--============================================================================================
SELECT
    DATE_TRUNC('MONTH', sale_date)::DATE AS month_sale,
    COUNT(*) AS total_order,
    ROUND(AVG(sales_amount),2) AS avg_sales,
    ROUND(VAR_POP(sales_amount),2) AS variance_sale_amount,
    ROUND(STDDEV_POP(sales_amount),2)AS stddev_sales
FROM
    sales
WHERE
    sale_date IS NOT NULL
GROUP BY
    DATE_TRUNC('MONTH', sale_date)::DATE
ORDER BY
    DATE_TRUNC('MONTH', sale_date)::DATE;

--============================================================================================
-- Full summary Table using Statistic
--============================================================================================
SELECT
    COUNT(*) AS total_orders,
    AVG(sales_amount) AS avg_mean,
    MODE() WITHIN GROUP(ORDER BY sales_amount) AS modes,
    MIN(sales_amount)AS min_value,
    MAX(sales_amount)AS max_value,
    VAR_POP(sales_amount)AS variance_amounts,
    STDDEV_POP(sales_amount)AS stddev_amounts,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY sales_amount)AS median

FROM    
    sales
--============================================================================================
-- Get Basic Overview (Data Health Check)
--============================================================================================
-- total_rows, missing values, unique customers

SELECT  
    COUNT(*) AS total_records,
    COUNT(DISTINCT product_id) AS total_product,
    COUNT(DISTINCT product_category)AS total_category,
    COUNT(DISTINCT customer_type)AS total_customer
FROM 
    sales;
--============================================================================================
-- Then Check for Nulls:
SELECT
    SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END)AS missing_date,
    SUM(CASE WHEN sales_amount IS NULL THEN 1 ELSE 0 END )AS missing_amount
FROM 
    sales;
-- there is no null value, if there null in data then useing this query we can get nulls
--============================================================================================

----------------------------------------------------------------------------------------------
-- Key Descriptive Statistic
SELECT
    MIN(sale_date)AS first_sale_date,
    MAX(sale_date)AS last_sale_date,
    AVG(sales_amount)AS avg_sale,
    STDDEV(sales_amount)AS sales_stddev,
    SUM(sales_amount)AS total_revenue
FROM 
    sales;

--============================================================================================

--Product insights
--============================================================================================
SELECT 
    DISTINCT(product_category),
    COUNT(quantity_sold)AS total_quantity_sold,
    SUM(sales_amount)AS total_sold
FROM 
    sales
GROUP BY    
    DISTINCT(product_category)
ORDER BY
    total_sold DESC;
--===========================================================================================
-- Regional analysis
--===========================================================================================
SELECT
    DISTINCT(region),
    COUNT(quantity_sold)AS total_quanity,
    SUM(sales_amount)AS total_sale
FROM
    sales
GROUP BY
     DISTINCT(region);
--===========================================================================================

