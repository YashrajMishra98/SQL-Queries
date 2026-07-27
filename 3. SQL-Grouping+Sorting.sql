*************************************************************************************************************

-- Sorting Data  

-- 1. Find top 5 samsung phones with biggest screen size

	SELECT model, screen_size FROM campusx.smartphones
   	WHERE brand_name = 'samsung'
	ORDER BY screen_size DESC LIMIT 5 -- By Default it's in ASC (Ascending Order)

-- 2. Sort all the phone with in descending order of number of total cameras

	SELECT brand_name, 
	num_front_cameras + num_rear_cameras AS total_cameras
	FROM campusx.smartphones
	ORDER BY total_cameras 

-- 3. Sort data on the basis of ppi in decreasing order

	SELECT brand_name, model,
	ROUND(sqrt(resolution_width*resolution_width + resolution_height*resolution_height)/screen_size, 2) AS ppi
	FROM campusx.smartphones
	ORDER BY ppi DESC 

-- 4. Find the phone with 2nd largest battery
	
	-- When You only need to select the 2nd largest 
	SELECT model, brand_name, battery_capacity FROM campusx.smartphones
	ORDER BY battery_capacity DESC LIMIT 1,1

	-- Similarly for 2nd lowest
	SELECT model, brand_name, battery_capacity FROM campusx.smartphones
	ORDER BY battery_capacity ASC LIMIT 1,1

	-- If I want to get the data from ith highest to jth highest then only use LIMIT i, j-i (Starting Index, values required)
	SELECT model, brand_name, battery_capacity FROM campusx.smartphones
	ORDER BY battery_capacity DESC LIMIT i, j-i

	-- Similarly if I want to get the data from ith highest to jth highest then only use LIMIT i, j-i (Starting Index, values required)
	SELECT model, brand_name, battery_capacity FROM campusx.smartphones
	ORDER BY battery_capacity ASC LIMIT i, j-i

-- 5. Find the name and rating of the worst rated apple phone
	
	SELECT brand_name, model, rating 
	FROM campusx.smartphones
	WHERE brand_name = 'apple'
	ORDER BY rating ASC LIMIT 1

-- 6. Sort phones alphabetically and then on the basic of rating in desc order

	SELECT brand_name, model, rating 
	FROM campusx.smartphones
	ORDER BY brand_name, rating DESC 

-- 7. Sort phones alphabetically and then on the basic of price in asc order

	SELECT model, brand_name, price 
	FROM campusx.smartphones
	ORDER BY brand_name, price 

*************************************************************************************************************

-- Grouping Data

-- 1. Group smartphones by brand and get the count, average price, max rating, avg screen size and avg battery capacity --> Group By Animation
	
  SELECT brand_name, COUNT(*) AS num_phones,
  AVG(price), MAX(rating), AVG(screen_size), 	AVG(battery_capacity)
	FROM campusx.smartphones
	GROUP BY brand_name
  ORDER BY num_phones DESC

-- 2. Group smartphones by whether they have an NFC and get the average price and rating
	
  SELECT has_nfc, AVG(price) AS avg_price, 		AVG(rating) AS avg_rating
	FROM campusx.smartphones
	GROUP BY has_nfc

-- 3. Group smartphones by the extended memory available and get the average price  

	SELECT extended_memory_available, 
  AVG(price) AS avg_price
	FROM campusx.smartphones
	GROUP BY extended_memory_available
		

-- 4. Group smartphones by the brand and processor brand and get the count of models and the average primary camera resolution (rear)  

	SELECT brand_name, processor_brand,
  COUNT(*) as num_phones,
	ROUND(AVG(num_rear_cameras), 2) AS avg_primary_camera
	FROM campusx.smartphones
	GROUP BY brand_name, processor_brand

-- 5. Find top 5 most costly phone brands  

	SELECT brand_name, AVG(price) AS 'avg_price'
	FROM campusx.smartphones
	GROUP BY brand_name
	ORDER BY avg_price DESC LIMIT 5

-- 6. Which brand makes the smallest screen smartphones

	SELECT brand_name, AVG(screen_size) AS 'avg_screen_size'
	FROM campusx.smartphones
	GROUP BY brand_name
	ORDER BY avg_screen_size ASC LIMIT 1

-- 7. Avg price of 5g phones vs avg price of non 5g phones

	SELECT has_5g, AVG(price) AS 'avg_screen_size'
	FROM campusx.smartphones
	GROUP BY has_5g

-- 8. Group smartphones by the brand, and find the brand with the Highest number of models that have both NFC and an IR blaster

	SELECT brand_name, COUNT(*) AS 'num_models'
	FROM campusx.smartphones
	WHERE has_nfc = 'True' AND has_ir_blaster = 'True'
	GROUP BY brand_name
	ORDER BY num_models DESC LIMIT 1

-- 9. Find all Samsung 5g enabled smartphones and find out the avg price for NFC and Non-NFC phones

	SELECT has_nfc,
  AVG(price) AS 'avg_price'
	FROM campusx.smartphones
  WHERE has_5g = 'True' AND brand_name = 'samsung'
	GROUP BY has_nfc

-- 10. Find the phone name, price of the costliest phone
	
  SELECT model, brand_name, price
	FROM campusx.smartphones
  ORDER BY price DESC LIMIT 1

*************************************************************************************************************

Having clause  

-- 1. Find the avg rating of smartphone brands which have more than 20 phones  

	SELECT brand_name, 
  COUNT(*) AS num_phones, 
  AVG(rating) AS avg_rating
	FROM campusx.smartphones
	GROUP BY brand_name 
	HAVING num_phones > 20 

-- 2. Find the top 3 brands with the highest avg ram that have a refresh rate of at least 90 Hz and fast charging available and don't consider brands which have less than 10 phones

	SELECT brand_name, 
	AVG(ram_capacity) AS avg_ram,
	COUNT(*) AS num_phones,
  AVG(rating) AS avg_rating
	FROM campusx.smartphones
	WHERE refresh_rate > 90 AND fast_charging_available = 1
	GROUP BY brand_name
  HAVING num_phones >= 10 
  ORDER BY 'avg_ram' LIMIT 3

-- 3. Find the avg price of all the phone brands with avg rating > 70 and num_phones more than 10 among all 5g enabled phones

	SELECT brand_name, 
	AVG(price) AS avg_price
	FROM campusx.smartphones
	WHERE has_5g = 'True'
	GROUP BY brand_name
  HAVING COUNT(*) > 10 AND AVG(rating) > 70

*************************************************************************************************************

-- Practice  

-- 1. Find the top 5 batsman in IPL  

-- 2.  Find the 2nd highest 6 hitter in IPL  

-- 3. Find Virat Kohli's performance against all IPL teams  

-- 4. Find top 10 batsman with centuries in IPL  

-- 5. Find the top 5 batsman with highest strike rate who have played a min of 1000 balls
