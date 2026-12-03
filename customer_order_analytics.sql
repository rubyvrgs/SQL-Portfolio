
-- Customer and Order Analytics
-- This project analyzes customer and sales data using
-- multiple tables to evaluate order volume, product
-- performance, revenue, and regional purchasing trends.


-- 1. How many orders were placed in January?

SELECT COUNT(DISTINCT orderid) AS total_orders
FROM BIT_DB.JanSales;


-- 2. How many of those orders were for an iPhone?

SELECT COUNT(DISTINCT orderid) AS iphone_orders
FROM BIT_DB.JanSales
WHERE Product = 'iPhone';


-- 3. Identify customer account numbers for orders
-- placed in February.

SELECT DISTINCT cust.acctnum
FROM BIT_DB.customers AS cust
INNER JOIN BIT_DB.FebSales AS feb
    ON cust.order_id = feb.orderid;


-- 4. Which product was the cheapest one sold in
-- January, and what was its price?

SELECT DISTINCT
    Product,
    price
FROM BIT_DB.JanSales
WHERE price = (
    SELECT MIN(price)
    FROM BIT_DB.JanSales
);


-- 5. What is the total revenue for each product
-- sold in January?

SELECT
    Product,
    ROUND(SUM(quantity * price), 2) AS total_revenue
FROM BIT_DB.JanSales
GROUP BY Product
ORDER BY total_revenue DESC;


-- 6. List all products sold in Los Angeles in
-- February and the quantity sold for each product.

SELECT
    Product,
    SUM(Quantity) AS total_units_sold
FROM BIT_DB.FebSales
WHERE locatin LIKE '%Los Angeles%'
GROUP BY Product
ORDER BY total_units_sold DESC;


/*
Business Applications

This project uses SQL to analyze customer and sales
data from January and February. The objective is to
understand order volume, product performance, revenue,
customer activity, and purchasing trends by location.

By analyzing order volume and product sales, businesses
can better understand customer demand and make informed
inventory decisions.

Calculating total revenue by product helps identify
which products contribute the most to sales. This
information can support pricing decisions, inventory
planning, and promotional strategies.

Joining customer and order tables allows businesses
to identify customers who placed orders during a
specific period, supporting further customer analysis
and marketing efforts.

Analyzing product sales by location provides insight
into regional demand and can help businesses improve
inventory distribution and local marketing strategies.
*/
