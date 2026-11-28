--Display the top 3 customers who have spent the highest amount on products.

SELECT TOP 3
    c.CustomerName,
    SUM(o.Amount) AS Total_Purchases
FROM customer__ c
JOIN order__ o
    ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY Total_Purchases DESC;