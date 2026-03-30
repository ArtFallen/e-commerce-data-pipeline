-- DONE: 
-- This query will return a table with two columns: order_status and Amount. 
-- The first one will have the different order status classes 
-- and the second one the total amount of each.

SELECT 
      oo.order_status AS order_status,
      COUNT(order_status) AS Amount
FROM olist_orders oo 
GROUP BY order_status;
