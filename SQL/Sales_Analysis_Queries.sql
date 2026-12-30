
-- ============================================
-- SALES ANALYSIS PROJECT
-- SQL BUSINESS ANALYSIS QUERIES
-- Database: sales_analysis
-- Tables: Orders, Returns, People
-- ============================================

-- CREATE DATABASE sales_analysis;

-- USE sales_analysis;

-- SELECT DATABASE();

-- CREATE ORDERS TABLE --  
CREATE TABLE Orders (
    Row_ID INT,
    Order_ID VARCHAR(50),
    Order_Date DATE,
    Ship_Date DATE,
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(50),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    Postal_Code VARCHAR(20),
    Region VARCHAR(50),
    Product_ID VARCHAR(50),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(255),
    Sales DECIMAL(12,2),
    Quantity INT,
    Discount DECIMAL(5,2),
    Profit DECIMAL(12,2)
);

-- CREATE TABLE RETURNS --  
CREATE TABLE Returns (
    Returned VARCHAR(10),
    Order_ID VARCHAR(50)
);

-- CREATE TABLE PEOPLE --
CREATE TABLE People (
    Person VARCHAR(100),
    Region VARCHAR(50)
); 


-- FOR VERIFY DATA IMPORTED SUCCESSFULLY OR NOT -- 
SELECT 'Orders' AS Table_Name, COUNT(*) AS Total_Rows FROM Orders
UNION ALL
SELECT 'Returns', COUNT(*) FROM Returns
UNION ALL
SELECT 'People', COUNT(*) FROM People;


-- For Tables DATA Verify -- 
SELECT *
FROM Orders
LIMIT 5;

SELECT *
FROM Returns
LIMIT 5;

SELECT *
FROM People;


-- FOR USING DATABASE -- 
USE sales_analysis;


-- Total Sales, Total Profit aur Total Orders -- 
SELECT
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT `Order_ID`) AS Total_Orders
FROM Orders;


-- Sales & Profit by Category --
 SELECT 
	Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders
GROUP BY Category
ORDER BY Total_Sales DESC;


-- Sales & Profit by Region --
 SELECT 
	Region,
	ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
 FROM Orders
 GROUP BY Region
 ORDER BY Total_Sales DESC;
 
 
 -- Sales & Profit by Customer Segment --
 SELECT
	Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders
GROUP BY Segment
ORDER BY Total_Sales DESC;


-- Monthly Sales Trend -- 
SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Order_Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales,
    ROUND(SUM(Profit), 2) AS Monthly_Profit
FROM Orders
GROUP BY Order_Month
ORDER BY Order_Month;


-- Top 10 Customers by Sales --
SELECT
	Customer_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;


-- Profit Margin by Category --
SELECT
	Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(
		(SUM(Profit) / SUM(Sales)) * 100,
		 2 ) AS Profit_Margin_Percentage
FROM Orders
GROUP BY Category
ORDER BY Profit_Margin_Percentage DESC;


-- Sales & Profit by Sub-Category --
SELECT
	Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;


-- Return Rate Analysis -- 
SELECT
	COUNT(DISTINCT O.Order_ID) AS Total_Orders,
    COUNT(DISTINCT R.Order_ID) AS Returned_Orders,
    ROUND(
		COUNT(DISTINCT R.Order_ID) * 100.0 / COUNT(DISTINCT O.Order_ID), 2)
        AS Return_Rate_Percentage
FROM orders O
LEFT JOIN returns R
	ON O.Order_ID = R.Order_ID;


-- Return Rate by Region -- 
SELECT
	Region,
    COUNT(DISTINCT O.Order_ID) As Total_Orders,
    COUNT(DISTINCT R.Order_ID) AS Returned_Orders,
    ROUND(
		COUNT(DISTINCT R.Order_ID) * 100.0 / COUNT(DISTINCT O.Order_ID), 2)
        AS Return_Rate_Percentage
FROM orders O
LEFT JOIN returns R
	ON O.Order_ID = R.Order_ID
GROUP BY O.Region
ORDER BY Return_Rate_Percentage DESC;


-- Average Shipping Time Analysis -- 
SELECT
    Ship_Mode,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(AVG(DATEDIFF(Ship_Date, Order_Date)), 2 ) AS Avg_Shipping_Days
FROM Orders
GROUP BY Ship_Mode
ORDER BY Avg_Shipping_Days;


-- Discount Impact on Profit --
SELECT
	Discount,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity  
FROM orders
GROUP BY Discount
ORDER BY Discount;


-- State-wise Sales Performance --
SELECT
	State,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM orders
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;


-- Customer Segment-wise Order Count -- 
SELECT
	Segment,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM orders
GROUP BY Segment
ORDER BY Total_Orders DESC;


-- Year-wise Sales & Profit Analysis -- 
SELECT
	YEAR(Order_Date) AS Order_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM orders
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;


-- Loss-Making Products Analysis -- 
SELECT
	Product_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 10;


-- Customer-wise Profitability Analysis --
SELECT
	Customer_ID,
    Customer_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Customer_ID, Customer_Name
ORDER BY Total_Profit DESC
LIMIT 10;


-- People Table JOIN Analysis -- 
SELECT
	P.Person AS Regional_Manager,
    O.Region,
    ROUND(SUM(O.Sales), 2) AS Total_Sales,
    ROUND(SUM(O.Profit), 2) AS Total_Profit
FROM orders O
INNER JOIN people P
	ON P.Region = O.Region
GROUP BY P.Person, O.Region
ORDER BY Total_Sales DESC;


-- High-Value Orders Analysis -- 
--  SALES > 1000
SELECT
	Order_ID, Order_Date, Customer_Name, Region,
    ROUND(SUM(Sales), 2) AS Order_Value,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM orders
GROUP BY Order_ID, Order_Date, Customer_Name, Region
HAVING SUM(Sales) > 1000
ORDER BY Order_Value DESC;


-- Average Order Value (AOV) Analysis -- 
SELECT
	COUNT(DISTINCT Order_ID) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS Average_Order_Value
FROM orders;


-- Repeat vs One-Time Customers Analysis -- 
SELECT
	Customer_Type,
    COUNT(*) AS Total_Customers
FROM
(SELECT
		Customer_ID,
        CASE
			WHEN COUNT(DISTINCT Order_ID) = 1
				THEN 'One-Time Customer'
			ELSE 'Repeat Customer'
		END AS Customer_Type
	FROM orders
    GROUP BY Customer_ID
) AS Customer_Analysis
GROUP BY Customer_Type;  


-- Final Orders Table Validation -- 
SELECT
	COUNT(*) AS Total_Rows,
    MIN(Order_Date) AS First_Order_Date,
    MAX(Order_Date) AS Last_Order_Date,
    SUM(Order_Date IS NULL) AS Null_Dates
FROM orders;
