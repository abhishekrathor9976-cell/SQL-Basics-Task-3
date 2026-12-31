
-- =====================================================
-- PROJECT: SUPERSTORE SALES SQL ANALYSIS
-- DATABASE: SQLite
-- TABLE: superstore_sales
-- TOTAL QUERIES: 15
-- =====================================================


-- QUERY 1: Display First 10 Records
SELECT *
FROM superstore_sales
LIMIT 10;


-- QUERY 2: Find West Region Orders in 2017
SELECT
    "Order ID",
    "Order Date",
    "Customer Name",
    Region,
    Category,
    Sales
FROM superstore_sales
WHERE Region = 'West'
AND "Order Date" BETWEEN '01-01-2017' AND '31-12-2017'
ORDER BY "Order Date";


-- QUERY 3: Find Top 10 Orders by Total Sales
SELECT
    "Order ID",
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_sales
GROUP BY "Order ID"
ORDER BY Total_Sales DESC
LIMIT 10;


-- QUERY 4: Display Technology Category Sales
SELECT
    "Order ID",
    "Product Name",
    Region,
    Sales
FROM superstore_sales
WHERE Category = 'Technology'
ORDER BY Sales DESC;


-- QUERY 5: Display Unique Regions
SELECT DISTINCT Region
FROM superstore_sales
ORDER BY Region;


-- QUERY 6: Find Sales Between 100 and 500
SELECT
    "Order ID",
    "Product Name",
    Category,
    Region,
    Sales
FROM superstore_sales
WHERE Sales BETWEEN 100 AND 500
ORDER BY Sales DESC;


-- QUERY 7: Find Products Starting with A
SELECT
    "Product Name",
    Category,
    "Sub-Category",
    Sales
FROM superstore_sales
WHERE "Product Name" LIKE 'A%'
ORDER BY "Product Name";


-- QUERY 8: Find Orders from East and West Regions
SELECT
    "Order ID",
    "Customer Name",
    Region,
    Category,
    Sales
FROM superstore_sales
WHERE Region IN ('East', 'West')
ORDER BY Region, Sales DESC;


-- QUERY 9: Display Unique Product Categories
SELECT DISTINCT Category
FROM superstore_sales
ORDER BY Category;


-- QUERY 10: Find Sales Greater Than 1000
SELECT
    "Order ID",
    "Customer Name",
    "Product Name",
    Region,
    Sales
FROM superstore_sales
WHERE Sales > 1000
ORDER BY Sales DESC;


-- QUERY 11: Calculate Total Sales by Category
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_sales
GROUP BY Category
ORDER BY Total_Sales DESC;


-- QUERY 12: Calculate Average Sales by Region
SELECT
    Region,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM superstore_sales
GROUP BY Region
ORDER BY Average_Sales DESC;


-- QUERY 13: Count Records by Category
SELECT
    Category,
    COUNT(*) AS Total_Records
FROM superstore_sales
GROUP BY Category
ORDER BY Total_Records DESC;


-- QUERY 14: Categories with Total Sales Above 700000
SELECT
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM superstore_sales
GROUP BY Category
HAVING SUM(Sales) > 700000
ORDER BY Total_Sales DESC;


-- QUERY 15: Find Highest Individual Sales Record
SELECT
    "Order ID",
    "Customer Name",
    "Product Name",
    Category,
    Region,
    Sales
FROM superstore_sales
WHERE Sales = (
    SELECT MAX(Sales)
    FROM superstore_sales
);


-- =====================================================
-- END OF SUPERSTORE SALES SQL
-- TOTAL: 15 QUERIES
-- =====================================================
