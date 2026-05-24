SELECT TOP (1000) [order_id]
      ,[date]
      ,[time]
  FROM [PizzaDB].[dbo].[orders]

  -- 11 Retrieve the total number of orders placed.  
  SELECT 
  COUNT(*) AS Total_Orders_placed
  FROM [PizzaDB].[dbo].[orders];

  -- 2 Total revenue Generated from pizza sales
SELECT 
ROUND(SUM(quantity * price) ,2) AS total_revenue
FROM [order_details] od
JOIN [pizzas] p
ON od.pizza_id = p.pizza_id;


  -- 3 Identify the highest-priced pizza.
SELECT
MAX(price) AS hightest_price
FROM [PizzaDB].[dbo].[pizzas];

---Name of the Hihest pizza Price.
SELECT TOP 1
pizza_id,
price
FROM [PizzaDB].[dbo].[pizzas]
ORDER BY price DESC;

-- Top  3 most Ordered Pizza Types Based on Revenue

SELECT TOP 3
    pt.name,
    ROUND(SUM(od.quantity * p.price),2) AS Revenue
FROM [PizzaDB].[dbo].[order_details] od
JOIN [PizzaDB].[dbo].[pizzas] p
    ON od.pizza_id = p.pizza_id
JOIN [PizzaDB].[dbo].[pizza_types] pt
    ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name
ORDER BY Revenue DESC;

SELECT 
ROUND(SUM(quantity * price) ,2) AS total_revenue
FROM [order_details] od
JOIN [pizzas] p
ON od.pizza_id = p.pizza_id;


--5 Analyse the cumulative revenue generated over time.

WITH cte1 AS (
SELECT
    o.date,
    ROUND(SUM(od.quantity * p.price),2) AS Revenue
FROM [PizzaDB].[dbo].[order_details] od
JOIN [PizzaDB].[dbo].[pizzas] p
    ON od.pizza_id = p.pizza_id
JOIN [PizzaDB].[dbo].[orders] o
    ON od.order_id = o.order_id
GROUP BY o.date
-- ORDER BY o.date ASC

)
SELECT date,Revenue,
SUM(Revenue) OVER(ORDER BY date) AS CUM_total
FROM cte1













  