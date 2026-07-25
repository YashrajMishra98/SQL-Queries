-- SQL DML Configuration

-- 1. Create a Database
	CREATE DATABASE campusx;

-- 2. Create a Table 
	CREATE TABLE Users(
    		user_id INTEGER PRIMARY KEY AUTO_INCREMENT,
    		name VARCHAR(255) NOT NULL,
    		email VARCHAR(255) NOT NULL UNIQUE,
    		password VARCHAR(255) NOT NULL
	);

-- 3. CRUD Operations
-- a. Insert (Create)
	INSERT INTO campusx.users (user_id, name, email, password)
	VALUES (NULL, 'Raj', 'raj@test.com', '1234')

	Insert into campusx.users (name, email, password)
	values ('Ashu', 'ashu@test.com', '1234'),
	('Man', 'man@test.com', '1234')

	INSERT INTO campusx.users
	VALUES (NULL, 'Yash', 'yash@test.com', '1234')

-- b. Import (Read)

	-- Select All
	SELECT * FROM campusx.smartphones WHERE 1 

	-- Filter Columns
		SELECT model, price, rating FROM campusx.smartphones WHERE 1 

		-- Alias -> Renaming Cols
		SELECT os AS 'Operating System', model, price, battery_capacity as 'MAh' FROM campusx.smartphones WHERE 1

		-- Creating Mathematical Expressions using Cols
		SELECT model, 
		SQRT(resolution_width*resolution_width + resolution_height*resolution_height)/screen_size AS 'PPI'
		FROM campusx.smartphones;

		-- Constants - Here a new Column labeled as type with smartphones as value is created
		SELECT model, 'smartphones' AS 'type' FROM campusx.smartphones

		-- Distinct(Unique) Values of a Column
		SELECT DISTINCT(brand_name) as All_Brand
		FROM campusx.smartphones
	
		-- Distinct(Unique) Combinations
		SELECT DISTINCT brand_name, processor_brand FROM campusx.smartphones

	-- Filter Rows using WHERE Clause
		SELECT * FROM campusx.smartphones
		WHERE brand_name = 'apple'

		SELECT * FROM campusx.smartphones
		WHERE price > (
			SELECT AVG(price) FROM campusx.smartphones
		)

		SELECT * FROM campusx.smartphones
		WHERE price BETWEEN 50000 AND 100000

		SELECT * FROM campusx.smartphones
		WHERE price < 25000 AND rating > 80 

		SELECT * FROM campusx.smartphones
		WHERE brand_name = 'samsung' AND ram_capacity >= 8
		
		SELECT DISTINCT(brand_name)
		FROM campusx.smartphones
		WHERE price > 50000

		SELECT brand_name FROM campusx.smartphones
		WHERE processor_brand IN ('snapdragon', 'exynos', 'bionic')

		SELECT brand_name FROM campusx.smartphones
		WHERE processor_brand NOT IN ('snapdragon', 'exynos', 'bionic')

-- c. Update

	UPDATE campusx.smartphones
	SET processor_brand = 'mediatek'
	WHERE processor_brand = 'dimensity'
	
	UPDATE campusx.users
        SET email = 'itsraj@test.com', password = 1233
        WHERE email = 'raj@test.com'

-- d. Delete
	DELETE FROM campusx.smartphones
	WHERE price > 200000;
	
-- 4. Functions
	a. SELECT MIN(price) FROM campusx.smartphones WHERE brand_name = 'samsung'
	b. SELECT MAX(price) FROM campusx.smartphones WHERE brand_name = 'samsung'
	c. SELECT AVG(rating) FROM campusx.smartphones WHERE brand_name = 'apple'
	d. SELECT SUM(price) FROM campusx.smartphones WHERE brand_name = 'apple'
	e. SELECT COUNT(*) FROM campusx.smartphones WHERE brand_name = 'oneplus'
	f. SELECT COUNT(DISTINCT(brand_name)) FROM campusx.smartphones
	g. SELECT STD(screen_size) FROM campusx.smartphones WHERE brand_name = 'samsung'
	h. SELECT ABS(price - 25000) FROM campusx.smartphones WHERE brand_name = 'samsung'
    	i. SELECT ROUND(screen_size, 2) FROM campusx.smartphones
	j. SELECT CEIL(screen_size) FROM campusx.smartphones
	k. SELECT FLOOR(screen_size) FROM campusx.smartphones;

