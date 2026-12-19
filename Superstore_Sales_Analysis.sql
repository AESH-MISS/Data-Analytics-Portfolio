
CREATE DATABASE superstore_sales;
USE superstore_sales;
SHOW TABLES;
DESCRIBE `sample - superstore`;
RENAME TABLE `sample - superstore` TO superstore;
SHOW TABLES;
DESCRIBE superstore;  
SELECT COUNT(*)AS total_records from superstore;   
SELECT *
FROM superstore
LIMIT 10;
SELECT
    MIN('Order Date') AS first_order,
    MAX('Order Date') AS last_order
FROM superstore;
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order ID`) AS unique_orders,
    COUNT(DISTINCT `Customer ID`) AS unique_customers
FROM superstore;
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN `Order ID` IS NULL OR `Order ID` = '' THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN `Customer ID` IS NULL OR `Customer ID` = '' THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN `Order Date` IS NULL OR `Order Date` = '' THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN `Product ID` IS NULL OR `Product ID` = '' THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS missing_profit
FROM superstore;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Row ID`) AS unique_row_ids
FROM superstore;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT `Row ID`) AS unique_row_ids,
    COUNT(*) - COUNT(DISTINCT `Row ID`) AS duplicate_row_ids
FROM superstore;
SELECT
    `Order ID`,
    COUNT(*) AS order_count
FROM superstore
GROUP BY `Order ID`
HAVING COUNT(*) > 1
ORDER BY order_count DESC
LIMIT 10;
SELECT
    `Customer ID`,
    `Product ID`,
    COUNT(*) AS occurrence_count
FROM superstore
GROUP BY `Customer ID`, `Product ID`
HAVING COUNT(*) > 1
LIMIT 10;
SELECT
    `Order Date`,
    `Ship Date`
FROM superstore
LIMIT 10;
SELECT
    COUNT(*) AS total_records,
    SUM(
        CASE
            WHEN STR_TO_DATE(`Order Date`, '%m/%d/%Y') IS NULL
            THEN 1 ELSE 0
        END
    ) AS invalid_order_dates,
    SUM(
        CASE
            WHEN STR_TO_DATE(`Ship Date`, '%m/%d/%Y') IS NULL
            THEN 1 ELSE 0
        END
    ) AS invalid_ship_dates
FROM superstore;
DESCRIBE superstore;   
SELECT
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity) AS total_quantity,
    ROUND(AVG(Discount), 2) AS average_discount
FROM superstore;
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC; 
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;
SELECT
    MONTH(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS month_number,
    ROUND(SUM(Sales), 2) AS monthly_sales,
    ROUND(SUM(Profit), 2) AS monthly_profit
FROM superstore
GROUP BY month_number
ORDER BY month_number; 
SELECT
    `Customer ID`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY `Customer ID`
ORDER BY total_sales DESC
LIMIT 10; 
SELECT
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY `Sub-Category`
ORDER BY total_profit DESC;
SELECT
    `Ship Mode`,
    COUNT(*) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY `Ship Mode`
ORDER BY total_sales DESC;
SELECT
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order ID`), 2
    ) AS average_order_value
FROM superstore; 
SELECT
    DATE_FORMAT(
        STR_TO_DATE(`Order Date`, '%m/%d/%Y'),
        '%Y-%m'
    ) AS sales_month,
    ROUND(SUM(Sales), 2) AS monthly_sales,
    ROUND(SUM(Profit), 2) AS monthly_profit
FROM superstore
GROUP BY sales_month
ORDER BY sales_month; 
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(
        (SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100, 2
    ) AS profit_margin_percentage
FROM superstore
GROUP BY Category
ORDER BY profit_margin_percentage DESC; 
SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY `Product Name`
ORDER BY total_revenue DESC
LIMIT 10;  
SELECT
    `Product Name`,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY `Product Name`
ORDER BY total_profit DESC
LIMIT 10;
SELECT
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY State
ORDER BY total_sales DESC
LIMIT 10;
SELECT
    State,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY State
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;
SELECT
    Discount,
    COUNT(*) AS total_records,
    ROUND(AVG(Sales), 2) AS average_sales,
    ROUND(AVG(Profit), 2) AS average_profit
FROM superstore
GROUP BY Discount
ORDER BY Discount; 
SELECT
    `Customer ID`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    RANK() OVER (ORDER BY SUM(Profit) DESC) AS profit_rank
FROM superstore
GROUP BY `Customer ID`
LIMIT 20; 
SELECT
    YEAR(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS sales_year,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY sales_year
ORDER BY sales_year;
WITH yearly_sales AS (
    SELECT
        YEAR(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) AS sales_year,
        SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY sales_year
)
SELECT
    sales_year,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(
        (total_sales - LAG(total_sales) OVER (ORDER BY sales_year))
        / NULLIF(LAG(total_sales) OVER (ORDER BY sales_year), 0) * 100,
        2
    ) AS growth_percentage
FROM yearly_sales
ORDER BY sales_year;
SELECT
    `Customer ID`,
    ROUND(SUM(Sales), 2) AS customer_sales
FROM superstore
GROUP BY `Customer ID`
HAVING SUM(Sales) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(Sales) AS customer_total
        FROM superstore
        GROUP BY `Customer ID`
    ) AS customer_average
)
ORDER BY customer_sales DESC;  
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS category_sales,
    ROUND(
        SUM(Sales) * 100 / SUM(SUM(Sales)) OVER (),
        2
    ) AS sales_contribution_percentage
FROM superstore
GROUP BY Category
ORDER BY category_sales DESC; 
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    CASE
        WHEN SUM(Profit) > 0 THEN 'Profitable'
        WHEN SUM(Profit) < 0 THEN 'Loss Making'
        ELSE 'Break Even'
    END AS business_status
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;