-- SELECT `Order_Date`
-- FROM Orders
-- LIMIT 5;

SHOW CREATE TABLE Orders;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(`Order_Date` = '0000-00-00') AS Invalid_Order_Dates,
    SUM(`Ship_Date` = '0000-00-00') AS Invalid_Ship_Dates
FROM Orders;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(`Order_Date` IS NULL) AS Null_Order_Dates,
    SUM(`Ship_Date` IS NULL) AS Null_Ship_Dates
FROM Orders;

SELECT @@SESSION.sql_mode;

SELECT
    STR_TO_DATE('1-3-2023', '%c-%e-%Y') AS Order_Date,
    STR_TO_DATE('1-7-2023', '%c-%e-%Y') AS Ship_Date;


CREATE TABLE Orders_Backup AS
SELECT * FROM Orders;

SET SESSION sql_mode =
'ONLY_FULL_GROUP_BY,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

SELECT @@SESSION.sql_mode;

CREATE TABLE Orders_Backup AS
SELECT * FROM Orders;

CREATE TABLE Orders_Staging LIKE Orders;

SHOW CREATE TABLE Orders_Staging;

ALTER TABLE Orders_Staging
MODIFY Order_Date VARCHAR(20),
MODIFY Ship_Date VARCHAR(20);


LOAD DATA LOCAL INFILE
'E:/GitHub/Data Science Projects/4.Sales-Analysis-PowerBI/Dataset/Orders.csv'
INTO TABLE Orders_Staging
CHARACTER SET latin1
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


SELECT COUNT(*) AS Total_Rows
FROM Orders_Staging;


SELECT
    Order_Date,
    STR_TO_DATE(Order_Date, '%c-%e-%Y') AS Converted_Order_Date,
    Ship_Date,
    STR_TO_DATE(Ship_Date, '%c-%e-%Y') AS Converted_Ship_Date
FROM Orders_Staging
LIMIT 5;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(STR_TO_DATE(Order_Date, '%c-%e-%Y') IS NULL) AS Invalid_Order_Dates,
    SUM(STR_TO_DATE(Ship_Date, '%c-%e-%Y') IS NULL) AS Invalid_Ship_Dates
FROM Orders_Staging;

CREATE TABLE Orders_Corrected AS
SELECT
    Row_ID,
    Order_ID,
    STR_TO_DATE(Order_Date, '%c-%e-%Y') AS Order_Date,
    STR_TO_DATE(Ship_Date, '%c-%e-%Y') AS Ship_Date,
    Ship_Mode,
    Customer_ID,
    Customer_Name,
    Segment,
    Country,
    City,
    State,
    Postal_Code,
    Region,
    Product_ID,
    Category,
    Sub_Category,
    Product_Name,
    Sales,
    Quantity,
    Discount,
    Profit
FROM Orders_Staging;

SELECT
    Order_Date,
    Ship_Date
FROM Orders_Corrected
LIMIT 5;

SELECT COUNT(*) AS Total_Rows
FROM Orders_Corrected;

RENAME TABLE
    Orders TO Orders_Old,
    Orders_Corrected TO Orders;

