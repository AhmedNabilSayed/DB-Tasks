--- This query retrieves the SalesOrderID, OrderDate, TotalDue, and the TotalDue of the previous order for each sales order in the SalesOrderHeader table. The LAG function is used to access the TotalDue value of the previous row based on the OrderDate ordering.
SELECT
    SalesOrderID,
    OrderDate,
    TotalDue,
    LAG(TotalDue) OVER(
        ORDER BY OrderDate
    ) AS PreviousOrderValue
FROM Sales.SalesOrderHeader;

--- This query retrieves the SalesOrderID, OrderDate, TotalDue, and the TotalDue of the previous order for each sales order in the SalesOrderHeader table. The LAG function is used to access the TotalDue value of the previous row based on the OrderDate ordering.
SELECT
    SalesOrderID,
    OrderDate,
    TotalDue,
    LEAD(TotalDue) OVER(
        ORDER BY OrderDate
    ) AS NextOrderValue
FROM Sales.SalesOrderHeader;


--- This query retrieves the top 3 sales orders with the highest TotalDue for each customer. The ROW_NUMBER function is used to assign a unique sequential integer to rows within a partition of a result set, ordered by TotalDue in descending order. The outer query then filters to include only the top 3 orders for each customer.

WITH RankedOrders AS
(
SELECT
    CustomerID,
    SalesOrderID,
    TotalDue,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY TotalDue DESC
    ) AS rn
FROM Sales.SalesOrderHeader
)

SELECT *
FROM RankedOrders
WHERE rn <= 3;


---- This query retrieves the total sales for each product and ranks them within their respective categories. The RANK function is used to assign a rank to each product based on the total sales, partitioned by category. The products with the same total sales will receive the same rank, and the next rank will be skipped accordingly.
SELECT 
    pc.Name AS CategoryName,
    p.Name AS ProductName,
    SUM(sod.LineTotal) AS TotalSales,
    RANK() OVER(
        PARTITION BY pc.Name
        ORDER BY SUM(sod.LineTotal) DESC
    ) AS SalesRank
FROM Sales.SalesOrderDetail sod
JOIN Production.Product p 
    ON sod.ProductID = p.ProductID
JOIN Production.ProductSubcategory ps 
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
JOIN Production.ProductCategory pc 
    ON ps.ProductCategoryID = pc.ProductCategoryID
GROUP BY pc.Name, p.Name;

--- This query retrieves the most recent order for each customer. The ROW_NUMBER function is used to assign a unique sequential integer to rows within a partition of a result set, ordered by OrderDate in descending order. The outer query then filters to include only the most recent order for each customer (where rn = 1).

WITH Orders AS
(
SELECT
    CustomerID,
    SalesOrderID,
    OrderDate,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY OrderDate DESC
    ) AS rn
FROM Sales.SalesOrderHeader
)

SELECT *
FROM Orders
WHERE rn = 1;

