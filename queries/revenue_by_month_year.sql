-- DONE: 
-- This query will return a table with the revenue by month and year. 
-- It will have different columns: 
--      month_no, with the month numbers going from 01 to 12; 
--      month, with the 3 first letters of each month (e.g. Jan, Feb); 
--      Year2016, with the revenue per month of 2016 (0.00 if it doesn't exist); 
--      Year2017, with the revenue per month of 2017 (0.00 if it doesn't exist) and 
--      Year2018, with the revenue per month of 2018 (0.00 if it doesn't exist).

SELECT
	STRFTIME('%m', order_delivered_customer_date) AS month_no,
	CASE STRFTIME('%m', order_delivered_customer_date)
		WHEN '01' THEN 'Jan'
		WHEN '02' THEN 'Feb'
		WHEN '03' THEN 'Mar'
		WHEN '04' THEN 'Apr'
		WHEN '05' THEN 'May'
		WHEN '06' THEN 'Jun'
		WHEN '07' THEN 'Jul'
		WHEN '08' THEN 'Aug'
		WHEN '09' THEN 'Sep'
		WHEN '10' THEN 'Oct'
		WHEN '11' THEN 'Nov'
		WHEN '12' THEN 'Dec'
	END AS month,
	SUM(CASE WHEN STRFTIME('%Y', order_delivered_customer_date) = '2016' 
		THEN payment_value ELSE 0.0 END) AS Year2016,
	SUM(CASE WHEN STRFTIME('%Y', order_delivered_customer_date) = '2017' 
		THEN payment_value ELSE 0.0 END) AS Year2017,
	SUM(CASE WHEN STRFTIME('%Y', order_delivered_customer_date) = '2018' 
		THEN payment_value ELSE 0.0 END) AS Year2018
FROM (
	SELECT 
		MIN(oop.payment_value) AS payment_value, 
		oo.order_delivered_customer_date
	FROM olist_orders oo
	JOIN olist_order_payments oop ON oo.order_id = oop.order_id
	WHERE oo.order_status = 'delivered'
      	AND oo.order_delivered_customer_date IS NOT NULL
	GROUP BY oop.order_id)
GROUP BY month_no
ORDER BY month_no;

-- HINTS:
-- 1. olist_order_payments has multiple entries for some order_id values. 
-- For this query, make sure to retain only the entry with minimal payment_value for each order_id.
-- 2. order_status == 'delivered' AND order_delivered_customer_date IS NOT NULL