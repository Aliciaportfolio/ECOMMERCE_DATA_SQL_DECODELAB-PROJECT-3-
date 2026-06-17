CREATE DATABASE DecodeLab;
USE decodelab;
SELECT * FROM `e-commerce dataset`;

RENAME TABLE  `e-commerce dataset` TO Ecommerce_data;

SELECT count(*) AS Total_orders
FROM  Ecommerce_data;

-- PAYMENT METHODS BREAK DOWN
SELECT count(*) 
FROM   Ecommerce_data
WHERE PaymentMethod = 'Online';

SELECT count(*) 
FROM   Ecommerce_data
WHERE PaymentMethod = 'Cash';

SELECT count(*) 
FROM   Ecommerce_data
WHERE PaymentMethod = 'Credit card';

SELECT count(*) 
FROM   Ecommerce_data
WHERE PaymentMethod = 'Debit card';

SELECT count(*) 
FROM   Ecommerce_data
WHERE PaymentMethod = 'Gift card';

-- PRODUCT SUMMARY GROUP BY
SELECT Product, COUNT(*) AS Orders, ROUND(AVG(UnitPrice * Quantity), 2) AS AvgOrderValue
FROM Ecommerce_data
GROUP BY Product
ORDER BY AvgOrderValue DESC;

-- Show all high-value phone orders from 2024
SELECT `ï»¿OrderID` AS OrderID, Date, CustomerID, Product, UnitPrice * Quantity AS TotalPrice
FROM Ecommerce_data
WHERE Product= 'Phone' 
AND YEAR(Date)= 2024 
AND UnitPrice * Quantity>1000
ORDER BY TotalPrice DESC;

-- MINMAX_TOTALREVEUNE_BY PRODUCT
SELECT Product,
MIN(UnitPrice * Quantity) AS MinOrder,
Max(UnitPrice * Quantity) AS MaxOrder,
ROUND(SUM(UnitPrice * Quantity), 2) AS TotalRevenue
FROM  Ecommerce_data
GROUP BY Product;

-- FLAG PRODUCT WITH EXTREME PRICE RANGE
SELECT Product,
MAX(UnitPrice * Quantity) - MIN(UnitPrice * Quantity) AS PriceRange,
ROUND(AVG(UnitPrice * Quantity), 2) AS AVGPrice
FROM  Ecommerce_data
GROUP BY Product
HAVING PriceRange > 1000
ORDER BY PriceRange DESC;

SHOW COLUMNS FROM Ecommerce_data;

ALTER TABLE Ecommerce_data
RENAME COLUMN `ï»¿OrderID` TO OrderID;

SELECT round((UnitPrice * Quantity), 2) AS MeanPrice
FROM Ecommerce_data;

-- FILTER_HIGHVALUE_PHONE_2024
SELECT `OrderID`, Product, UnitPrice * Quantity AS TotalPrice
FROM Ecommerce_data
WHERE Product = 'Phone' AND YEAR(Date) = 2024 AND UnitPrice * Quantity > 1000
ORDER BY TotalPrice DESC;


-- DESCRIPTIVE_STATS_PHONE_WITH_MEDIAN 
SELECT 
    'Phone' AS Product,
    COUNT(*) AS OrderCount,
    ROUND(AVG(UnitPrice * Quantity), 2) AS AvgOrderValue,
    ROUND(MIN(UnitPrice * Quantity), 2) AS MinOrder,
    ROUND(MAX(UnitPrice * Quantity), 2) AS MaxOrder,
    ROUND(SUM(UnitPrice * Quantity), 2) AS TotalRevenue
FROM Ecommerce_data 
WHERE Product = 'Phone';

-- OUTLIER_FLAG_HAVING_PRICERANGE
SELECT `OrderID`, Product, UnitPrice * Quantity AS TotalPrice,
CASE WHEN UnitPrice * Quantity > 3000 THEN 'High Outlier' ELSE 'Normal' END AS OutlierStatus
FROM Ecommerce_data
WHERE Product = 'Phone'
ORDER BY TotalPrice DESC;