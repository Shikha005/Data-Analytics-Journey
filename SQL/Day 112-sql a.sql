--Display each product category and its total sales amount. Show the highest-selling category first.

SELECT
    p.Category,
    SUM(o.Amount) AS Total_Revenue
FROM product__ p
JOIN order__ o
    ON p.ProductID = o.ProductID
GROUP BY p.Category
ORDER BY Total_Revenue DESC;

--Display customer names, order IDs, and amounts for customers whose orders are still pending.

SELECT
    c.CustomerName,
    o.OrderID,
    o.Amount,
    o.Status
FROM customer__ c
JOIN order__ o
    ON c.CustomerID = o.CustomerID
WHERE o.Status = 'Pending';
