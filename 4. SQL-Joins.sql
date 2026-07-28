-- SQL Joins

-- Types

-- 1. CROSS JOIN

	SELECT * FROM sql_cx_live.membership t1
	CROSS JOIN sql_cx_live.groups t2

-- 2. INNER JOIN

	SELECT * FROM sql_cx_live.membership t1
	INNER JOIN sql_cx_live.users t2
    ON t1.user_id = t2.user_id

-- 3. RIGHT JOIN

	SELECT * FROM sql_cx_live.membership t1
	RIGHT JOIN sql_cx_live.users t2
    ON t1.user_id = t2.user_id

-- 3. LEFT JOIN

	SELECT * FROM sql_cx_live.membership t1
	LEFT JOIN sql_cx_live.users t2
    ON t1.user_id = t2.user_id
    
-- 4a. FULL OUTER JOIN
	SELECT * FROM sql_cx_live.membership t1
	FULL OUTER JOIN sql_cx_live.users t2
	ON t1.user_id = t2.user_id

-- 4b. FULL OUTER JOIN for MySQL

	SELECT * FROM sql_cx_live.membership t1
	RIGHT JOIN sql_cx_live.users t2
    ON t1.user_id = t2.user_id
	UNION
	SELECT * FROM sql_cx_live.membership t1
	LEFT JOIN sql_cx_live.users t2
    ON t1.user_id = t2.user_id

-- 5. SET Operations
	
	-- UNION

	SELECT * FROM sql_cx_live.person1
	UNION
	SELECT * FROM sql_cx_live.person2
	
	-- UNION ALL

	SELECT * FROM sql_cx_live.person1
	UNION ALL
	SELECT * FROM sql_cx_live.person2

	-- INTERSECT

	SELECT * FROM sql_cx_live.person1
	INTERSECT
	SELECT * FROM sql_cx_live.person2

	-- EXCEPT

	SELECT * FROM sql_cx_live.person1
	EXCEPT
	SELECT * FROM sql_cx_live.person2

-- 6. SELF JOIN

	SELECT * FROM sql_cx_live.users t1
	JOIN sql_cx_live.users t2
	ON t1.emergency_contact = t2.user_id

-- 7. Joining on the basis of more than one columns
	select * from sql_cx_live.students t1
	JOIN sql_cx_live.class t2
	on t1.class_id = t2.class_id 
	AND t1.enrollment_year = t2.class_year

-- 8. Joining more than 2 tables

-- Joining Order details with user table so as there is no common column we join order_details --> orders --> users

	SELECT * FROM flipkart.order_details t1
	join flipkart.orders t2
	on t1.order_id = t2.order_id
	join flipkart.users t3
	on t3.user_id = t2.user_id

-- 9. Filtering the columns of table

-- Find order_id, and product category by joining order_details and category Filtering Rows 

	SELECT t2.order_id, t3.name, t3.city FROM flipkart.orders t2
	join flipkart.users t3
	on t3.user_id = t2.user_id

-- Find all the orders placed in Pune 

	SELECT t2.order_id FROM flipkart.orders t2
	join flipkart.users t3
	on t3.user_id = t2.user_id
    where t3.city = 'Pune'

-- Find all orders under the Chairs category 

	SELECT t1.order_id FROM flipkart.orders t1
    join flipkart.order_details t2
    on t1.order_id = t2.order_id
	join flipkart.category t3
	on t3.category_id = t2.category_id
    where t3.vertical = 'Chairs'
