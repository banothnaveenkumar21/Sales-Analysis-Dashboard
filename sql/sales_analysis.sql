SELECT SUM(Sales) AS Total_Sales
FROM sales;
SELECT SUM(Profit) AS Total_Profit
FROM sales;
SELECT COUNT(DISTINCT "Order ID") AS Total_Orders
FROM sales;
SELECT COUNT(DISTINCT "Customer ID") AS Total_Customers
FROM sales;
SELECT
    Category,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Category
ORDER BY Total_Sales DESC;
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY Region
ORDER BY Total_Sales DESC;
SELECT
    "Customer Name",
    SUM(Sales) AS Total_Sales
FROM sales
GROUP BY "Customer Name"
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    "Product Name",
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY "Product Name"
ORDER BY Total_Profit DESC
LIMIT 10;
SELECT
    strftime('%Y-%m', "Order Date") AS Month,
    SUM(Sales) AS Monthly_Sales
FROM sales
GROUP BY Month
ORDER BY Month;
SELECT
    "Product Name",
    SUM(Profit) AS Total_Profit
FROM sales
GROUP BY "Product Name"
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC;