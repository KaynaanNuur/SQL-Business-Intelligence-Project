-- Query One

SELECT
    CustomerName,
    SUM(Quantity * Price) AS TotalSpent
FROM Orders
JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID
JOIN Products
    ON Orders.ProductID = Products.ProductID
GROUP BY CustomerName
ORDER BY TotalSpent DESC;

-- Query Two
SELECT
    ProductName,
    SUM(Quantity) AS TotalSold
FROM Orders
JOIN Products
    ON Orders.ProductID = Products.ProductID
GROUP BY ProductName
ORDER BY TotalSold DESC;

-- Query Three

SELECT
    Country,
    SUM(Quantity * Price) AS Revenue
FROM Orders
JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID
JOIN Products
    ON Orders.ProductID = Products.ProductID
GROUP BY Country
ORDER BY Revenue DESC;

-- Query Four

SELECT
    DATE_FORMAT(OrderDate, '%Y-%m') AS Month,
    SUM(Quantity * Price) AS Revenue
FROM Orders
JOIN Products
    ON Orders.ProductID = Products.ProductID
GROUP BY Month
ORDER BY Month;

-- Query Five

SELECT
    ROUND(AVG(Quantity * Price),2) AS AverageOrderValue
FROM Orders
JOIN Products
    ON Orders.ProductID = Products.ProductID;

-- Query Six

SELECT
    CustomerName,
    COUNT(*) AS NumberOfOrders
FROM Orders
JOIN Customers
    ON Orders.CustomerID = Customers.CustomerID
GROUP BY CustomerName
ORDER BY NumberOfOrders DESC;

-- Query Seven

SELECT
    ProductName,
    SUM(Quantity * Price) AS Revenue
FROM Orders
JOIN Products
    ON Orders.ProductID = Products.ProductID
GROUP BY ProductName
ORDER BY Revenue DESC;

