--total Revenue
SELECT SUM(Amount) AS total_revenue
FROM data;

--total Orders
SELECT COUNT(DISTINCT `Order ID`) AS total_orders
FROM data;

--Top 5 Categories by Revenue
SELECT Category, SUM(Amount) AS revenue
FROM data
GROUP BY Category
ORDER BY revenue DESC
LIMIT 5;

--Top 5 States by Sales
SELECT `ship-state`, SUM(Amount) AS total_sales
FROM data
GROUP BY `ship-state`
ORDER BY total_sales DESC
LIMIT 5;

--Order Status Distribution
SELECT Status, COUNT(*) AS total_orders
FROM data
GROUP BY Status
ORDER BY total_orders DESC;

--Fulfilment analysis
SELECT Fulfilment, COUNT(*) AS total_orders, SUM(Amount) AS revenue
FROM data
GROUP BY Fulfilment
ORDER BY revenue DESC;

--Sales Channel Analysis
SELECT `Sales Channel `, SUM(Amount) AS revenue
FROM data
GROUP BY `Sales Channel `
ORDER BY revenue DESC;

-- Monthly Revenue Trend
SELECT DATE_FORMAT(STR_TO_DATE(Date, '%m-%d-%Y'), '%Y-%m') AS month,
       SUM(Amount) AS monthly_revenue
FROM data
GROUP BY month
ORDER BY month;

-- Top 10 Cities by Revenue
SELECT `ship-city`, SUM(Amount) AS revenue
FROM data
GROUP BY `ship-city`
ORDER BY revenue DESC
LIMIT 10;

-- B2B vs Non-B2B Sales
SELECT B2B, SUM(Amount) AS revenue, COUNT(*) AS orders
FROM data
GROUP BY B2B;