-- Total Sales
SELECT SUM(Sales) FROM sales;

-- Top Customers
SELECT Customer_Name, SUM(Sales) as total
FROM sales
GROUP BY Customer_Name
ORDER BY total DESC
LIMIT 5;

-- Repeat Customers
SELECT Customer_Name, COUNT(*) as orders
FROM sales
GROUP BY Customer_Name
HAVING COUNT(*) > 1;