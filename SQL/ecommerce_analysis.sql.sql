CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;

CREATE TABLE Customer(
    Customer_ID VARCHAR(10) PRIMARY KEY,
    Customer_name VARCHAR(20),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(10),
    Region VARCHAR(20),
    SignupDate DATE
);


-- PROJECT TABLE

CREATE TABLE Products(
      Product_ID VARCHAR(20) PRIMARY KEY,
      Product_name VARCHAR(100),
      Category VARCHAR(50),
      Cost_price DECIMAL(12,2),
      Selling_price DECIMAL(12,2)
);


-- ORDER TABLE

CREATE TABLE Orders(
    Order_ID VARCHAR(20) PRIMARY KEY,
    OrderDate DATE,
    Customer_ID VARCHAR(10),
    PaymentMethod VARCHAR(30),
    OrderStatus VARCHAR(20),
    
    FOREIGN KEY (Customer_ID)
    REFERENCES Customer(Customer_ID)
);

-- ORDER DETAILS TABLE 

CREATE TABLE OrderDetails(
    OrderDetailID VARCHAR(12) PRIMARY KEY,
    OrderID VARCHAR(10),
    ProductID VARCHAR(10),
    Quantity INT,
    UnitPrice DECIMAL(12,2),
    DiscountPct DECIMAL(5,2),
    SalesAmount DECIMAL (14,2),
    Profit DECIMAL(14,2),
    
FOREIGN KEY (OrderID)
    REFERENCES Orders(Order_ID),
    
FOREIGN KEY (ProductID)
    REFERENCES Products(Product_ID)    
);

-- RETURN TABLE 

CREATE TABLE Returns(
     ReturnID VARCHAR(10) PRIMARY KEY,
     OrderID VARCHAR(10),
     ReturnDate DATE,
     ReturnReason VARCHAR(50),
     
FOREIGN KEY (OrderID)
REFERENCES Orders(Order_ID)     
);

-- TABLES CHECKING 

SHOW TABLES;

-- DESCRIPTION CHECKING 

DESCRIBE Customer;
DESCRIBE Products;
DESCRIBE Orders;
DESCRIBE OrderDetails;
DESCRIBE Returns;


SELECT * FROM Customer;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
SELECT * FROM Returns;

-- Row Count
SELECT COUNT(*) AS Total_Customer
FROM Customer;

SELECT COUNT(*) AS Total_Products
FROM Products;

SELECT COUNT(*) AS Total_Order
FROM Orders;

SELECT COUNT(*) AS Total_OrderDetails
FROM OrderDetails;

SELECT COUNT(*) AS Total_Returns
FROM Returns;

-- Showing entire data together
SELECT 'Customer' AS Table_Name, COUNT(*) AS Total_Rows
FROM Customer

UNION ALL

SELECT 'Products', COUNT(*)
FROM Products

UNION ALL

SELECT 'Orders', COUNT(*)
FROM Orders

UNION ALL

SELECT 'OrderDetails', COUNT(*)
FROM OrderDetails

UNION ALL

SELECT 'Returns', COUNT(*)
FROM Returns;


SELECT COUNT(*) as Customer
FROM Customer;

-- Duplicate Check

SELECT Customer_ID, COUNT(*) AS Duplicate_Count
from Customer
GROUP BY Customer_ID
having count(*)>1;

SELECT Product_ID, COUNT(*) AS Duplicate_Count
from Products
group by Product_ID
having count(*)>1;

SELECT Order_ID, COUNT(*) AS Duplicate_Count
from Orders
group by Order_ID 
having COUNT(*)>1;

SELECT OrderDetailID, COUNT(*) AS Duplicate_Count
from OrderDetails
group by OrderDetailID
having COUNT(*)>1;

-- NULL CHECK

SELECT
      SUM(Customer_ID is null)  AS CustomerID_Null,
      SUM(Customer_Name is null)  AS CustomerName_Null,
      SUM(Gender is null)  AS Gender_Null,
      SUM(Age is null)  AS Age_Null,
      SUM(City is null)  AS City_Null,
      SUM(Region is null)  AS Region_Null,
      SUM(SignupDate is null)  AS SignupDate_Null
FROM Customer;      
      
-- FOREIGN KEY VALIDATION
SELECT o.Order_Id, o.Customer_ID
FROM Orders o
LEFT JOIN Customer c
ON o.Customer_Id = c.Customer_ID
WHERE c.Customer_ID IS NULL;
      
-- Order Details Validation
select od.OrderID
from OrderDetails od
left join Orders o
    ON od.OrderID = o.Order_ID
where  o.Order_ID IS Null;     

select od.OrderID
from OrderDetails od
left join Products p
on  od.ProductID = p.Product_ID
where p.Product_ID is null;

-- Basic Business Data check table
SELECT 
      MIN(OrderDate) AS FirstOrderDate,
      MAX(OrderDate) AS LastOrderDate,
      COUNT(Distinct Customer_ID) AS UniqueCustomers
from orders;      




-- Database select 
Use ecommerce_analytics;

-- Total Customers
SELECT COUNT(*) as Total_Custometr from customer;

-- Total Orders
SELECT COUNT(*) AS Total_Orders FROM Orders;

-- Order Status Analysis
SELECT  orderstatus,
     COUNT(*) AS Total_Orders
FROM Orders
Group by orderstatus;     

-- Delivered Orders
SELECT COUNT(*) as delivered_orders
from orders
where orderstatus = 'delivered'; 

-- Total Revenue
SELECT sum(od.salesAmount) as Total_Revenue
from orders o
join orderdetails od
on o.Order_ID = od.OrderID
where o.orderstatus = 'delivered';

-- Total Profit
SELECT sum(od.profit) as Total_Profit
from orders o
join orderdetails od
on o.Order_ID = od.OrderID
where o.orderstatus = 'delivered';

-- Revenue + Total Profit Together
SELECT 
      SUM(od.SalesAmount) AS Total_Revenue,
      SUM(od.Profit) as Total_Profit
FROM Orders o
JOIN OrderDetails od
ON o.Order_ID = od.OrderID
where o.orderstatus = 'delivered';
      
-- Average Order value
SELECT ROUND(SUM(od.SalesAmount) / COUNT(DISTINCT o.Order_ID), 2) AS AOV
FROM Orders o
JOIN OrderDetails od ON o.Order_ID = od.OrderID
WHERE o.OrderStatus = 'Delivered';

-- Category Wise Revenue
SELECT
    p.category,
    SUM(od.SalesAmount) AS Revenue
FROM Orders o
JOIN OrderDetails od
    ON o.Order_ID = od.OrderID
JOIN Products p
    ON od.ProductID = p.Product_ID
WHERE o.OrderStatus = 'Delivered'    
GROUP BY p.category
ORDER BY Revenue DESC;
     
-- Category Wise Profit
SELECT
    p.category,
    SUM(od.Profit) AS Profit
FROM Orders o
JOIN OrderDetails od
    ON o.Order_ID = od.OrderID
JOIN Products p
    ON od.ProductID = p.Product_ID
WHERE o.OrderStatus = 'Delivered'    
GROUP BY p.category
ORDER BY Profit DESC;     

-- Category Revenue + Profit
SELECT
    p.category,
    SUM(od.SalesAmount) AS Revenue,
    SUM(od.Profit) AS Profit,
    SUM(od.Profit) / SUM(od.SalesAmount) * 100 AS ProfitMarginPct
FROM Orders o
JOIN OrderDetails od
    ON o.Order_ID = od.OrderID
JOIN Products p
    ON od.ProductID = p.Product_ID
WHERE o.OrderStatus = 'Delivered'    
GROUP BY p.category
ORDER BY Revenue DESC;
    
-- Monthly Sales Trends
SELECT 
      YEAR(o.OrderDate) AS SalesYear,
      MONTH(o.OrderDate) AS SalesMonth,
      SUM(od.SalesAmount)
FROM Orders o
JOIN OrderDetails od
     ON od.OrderID = o.Order_ID
WHERE o.OrderStatus = 'Delivered'
GROUP BY 
      YEAR(o.OrderDate),
      MONTH(o.OrderDate)
ORDER BY 
       SalesYear,
       SalesMonth;
       
       
-- Region wise revenue 
SELECT 
      c.Region,
      SUM(od.SalesAmount) AS Revenue,
      SUM(od.Profit) AS Profit
FROM Customer c
JOIN Orders o 
     ON c.Customer_ID = o.Customer_ID
JOIN OrderDetails od
     ON o.Order_ID = od.OrderID   
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.Region
ORDER BY Revenue DESC;     
  
-- Top 10 Customners
SELECT 
      c.Customer_ID,
      c.Customer_Name,
      SUM(od.SalesAmount) AS Revenue,
      SUM(od.Profit) AS Profit
FROM Customer c 
JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
JOIN OrderDetails od
    ON o.Order_ID = od.OrderID
WHERE o.orderstatus = 'Delivered'
GROUP BY 
      c.Customer_ID,
      c.Customer_Name
ORDER BY Revenue DESC
LIMIT 10;      

-- Top 10 Products 



-- Top 10 Products

SELECT
    p.Product_ID,
    p.Product_name,
    p.Category,
    SUM(od.Quantity) AS UnitSold,
    SUM(od.SalesAmount) AS Revenue,
    SUM(od.Profit) AS Profit
FROM Products p
JOIN OrderDetails od
    ON p.Product_ID = od.ProductID
JOIN Orders o
    ON od.OrderID = o.Order_ID
WHERE o.OrderStatus = 'Delivered'
GROUP BY
    p.Product_ID,
    p.Product_name,
    p.Category
ORDER BY Revenue DESC
LIMIT 10;

-- Payment Method Analysis

SELECT 
    PaymentMethod, COUNT(*) AS Total_Orders
FROM
    Orders
WHERE
    OrderStatus = 'Delivered'
GROUP BY PaymentMethod
ORDER BY Total_Orders DESC;

-- Return Analysis 
SELECT 
      r.ReturnReason, COUNT(*) AS TotalReturns
FROM Returns r
GROUP BY r.ReturnReason
ORDER BY TotalReturns DESC;     

-- Return Rate 
SELECT 
    COUNT(DISTINCT r.OrderID) AS ReturnOrders,
    COUNT(DISTINCT o.Order_ID) AS TotalOrders,
    COUNT(DISTINCT r.OrderID) / COUNT(DISTINCT o.Order_ID) * 100 AS ReturnRatePct
FROM
    Orders o
        LEFT JOIN
    Returns r ON o.Order_ID = r.OrderID;     
      
      
      
-- Discount aur Profit ka rishta. Ye seedha Hypothesis Testing ka setup hai:
SELECT CASE WHEN DiscountPct = 0 THEN '0%'
            WHEN DiscountPct <= 10 THEN '1-10%'
            WHEN DiscountPct <= 20 THEN '11-20%'
            ELSE '21-25%' END AS DiscountBucket,
       COUNT(*) AS LineItems,
       ROUND(SUM(Profit)/SUM(SalesAmount)*100, 2) AS MarginPct,
       SUM(Profit < 0) AS LossMakingLines
FROM OrderDetails od JOIN Orders o ON o.Order_ID = od.OrderID
WHERE o.OrderStatus = 'Delivered'
GROUP BY DiscountBucket ORDER BY MIN(DiscountPct);


-- Month-over-Month growth
WITH monthly AS (
  SELECT DATE_FORMAT(o.OrderDate,'%Y-%m') AS year_months, SUM(od.SalesAmount) AS revenue
  FROM Orders o JOIN OrderDetails od ON o.Order_ID = od.OrderID
  WHERE o.OrderStatus = 'Delivered' GROUP BY year_months)
SELECT year_months, revenue,
       ROUND((revenue - LAG(revenue) OVER (ORDER BY year_months)) / LAG(revenue) OVER (ORDER BY year_months) * 100, 2) AS MoM_Pct
FROM monthly ORDER BY year_months;


-- Repeat vs one-time customers: 
  SELECT CASE WHEN cnt = 1 THEN 'One-time' ELSE 'Repeat' END AS CustomerType, COUNT(*) AS Customers
FROM (SELECT Customer_ID, COUNT(*) AS cnt FROM Orders
      WHERE OrderStatus = 'Delivered' GROUP BY Customer_ID) t
GROUP BY CustomerType;




USE ecommerce_analytics;

SELECT *
FROM Customer
WHERE Customer_ID LIKE 'P%';

      
      