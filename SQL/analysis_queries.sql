USE ecommerce_analytics;
-- Query 1 — KPI overview
-- Overall sales, profit, unique orders, unique customers and profit margin
SELECT 
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Percentage
FROM superstore;
-- Query 2 — Category performance
-- Compare category sales, profit and profit margin
SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;
-- Query 3 — Subcategory profitability
-- Identify profit-leading and loss-making subcategories
SELECT 
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;
-- Query 4 — Regional performance
-- Compare sales, profit and orders across regions
SELECT 
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;
-- Query 5 — Monthly sales trend
-- Analyse sales and profit by month and year
SELECT 
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM superstore
GROUP BY YEAR(Order_Date), MONTH(Order_Date), DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Order_Year, Order_Month;
-- Query 6 — Top 10 customers
-- Identify customers with the highest total sales
SELECT 
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;
-- Query 7 — Discount analysis
-- Compare business results across discount buckets
SELECT 
    CASE 
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.10 THEN 'Low Discount'
        WHEN Discount <= 0.20 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS Discount_Bucket,
    ROUND(AVG(Discount) * 100, 2) AS Avg_Discount_Percentage,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(Profit), 2) AS Avg_Profit
FROM superstore
GROUP BY Discount_Bucket
ORDER BY Avg_Discount_Percentage;

-- Query 8 — Customer segments
-- Compare customer segment sales, profit, customers and orders
SELECT 
    Segment,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY Segment
ORDER BY Total_Profit DESC;

-- Query 9 — Average order value
-- Calculate average sales per unique order
SELECT 
    ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS Average_Order_Value
FROM superstore;

-- Query 10 — Rank products by profit
-- Use a window function to rank products by profit
SELECT 
    Product_Name,
    Total_Profit,
    RANK() OVER (ORDER BY Total_Profit DESC) AS Profit_Rank
FROM (
    SELECT Product_Name, SUM(Profit) AS Total_Profit
    FROM superstore
    GROUP BY Product_Name
) AS product_summary
LIMIT 10;