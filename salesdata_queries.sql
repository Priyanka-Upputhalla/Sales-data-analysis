-- Superstore SQL Analysis Questions

-- 1. Total Sales by Region
SELECT 
    region,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY region
ORDER BY total_sales DESC;

-- 2. Top 10 Customers by Sales
SELECT 
    customer_name,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 3. Sales by Category
SELECT 
    category,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY category
ORDER BY total_sales DESC;

-- 4. Top 5 Most Sold Products
SELECT 
    product_name,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 5;

-- 5. Monthly Sales Trend
SELECT 
    DATE_FORMAT(order_date,'%Y-%m') AS month,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY month
ORDER BY month;

-- 6. Sales by Segment
SELECT 
    segment,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY segment
ORDER BY total_sales DESC;

-- 7. Average Sales per Order
SELECT 
    AVG(sales) AS avg_sales
FROM sample_superstore;

-- 8. Top States by Sales
SELECT 
    state,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;

-- 9. Sales by Ship Mode
SELECT 
    ship_mode,
    SUM(sales) AS total_sales
FROM sample_superstore
GROUP BY ship_mode
ORDER BY total_sales DESC;

-- 10. Running Total of Sales
SELECT 
    order_date,
    SUM(sales) OVER (ORDER BY order_date) AS running_total_sales
FROM sample_superstore;