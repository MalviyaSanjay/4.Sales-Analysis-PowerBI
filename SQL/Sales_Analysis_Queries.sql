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
	DATE_FORMAT(STR_TO_DATE(`Order_Date`, '%m%d%Y'), '%Y-%m') AS Order_Month,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM Orders
GROUP BY Order_Month
ORDER BY Order_Month;



