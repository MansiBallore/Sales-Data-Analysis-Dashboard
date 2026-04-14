
SALES DATA ANALYSIS DASHBOARD SQL QUERIES


1. KPI Metrics
SELECT 
    SUM(Sales) AS TotalSales,
    SUM(Profit) AS TotalProfit,
    COUNT(DISTINCT [Order ID]) AS TotalOrders
FROM Superstore;


2. Monthly Sales Trend
SELECT 
    FORMAT([Order Date], 'yyyy-MM') AS MonthYear,
    SUM(Sales) AS MonthlySales
FROM Superstore
GROUP BY FORMAT([Order Date], 'yyyy-MM')
ORDER BY MonthYear;


3. Top 10 Customers
SELECT TOP 10
    [Customer Name],
    SUM(Sales) AS TotalSales
FROM Superstore
GROUP BY [Customer Name]
ORDER BY TotalSales DESC;


4. Segment-wise Sales
SELECT
    Segment,
    SUM(Sales) AS TotalSales
FROM Superstore
GROUP BY Segment;


5. Region-wise Sales
SELECT
    Region,
    SUM(Sales) AS TotalSales
FROM Superstore
GROUP BY Region;


6. Top 10 States
SELECT TOP 10
    State,
    SUM(Sales) AS TotalSales
FROM Superstore
GROUP BY State
ORDER BY TotalSales DESC;


7. Top 10 Products
SELECT TOP 10
    [Product Name],
    SUM(Sales) AS TotalSales
FROM Superstore
GROUP BY [Product Name]
ORDER BY TotalSales DESC;


8. Sub-Category Sales
SELECT
    [Sub-Category],
    SUM(Sales) AS TotalSales
FROM Superstore
GROUP BY [Sub-Category]
ORDER BY TotalSales DESC;


9. Profit by Category
SELECT
    Category,
    SUM(Profit) AS TotalProfit
FROM Superstore
GROUP BY Category;