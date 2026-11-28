--Display customer name and total orders for customers who have placed more than one order.

SELECT
    c.CustomerName,
    COUNT(o.OrderID) AS Total_Orders
FROM customer__ c
JOIN order__ o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(o.OrderID) > 1;