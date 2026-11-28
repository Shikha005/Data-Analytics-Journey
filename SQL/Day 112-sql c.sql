--Display product names and categories of products that have never been purchased.

SELECT
    p.ProductName,
    p.Category
FROM product__ p
LEFT JOIN order__ o
    ON p.ProductID = o.ProductID
WHERE o.ProductID IS NULL;