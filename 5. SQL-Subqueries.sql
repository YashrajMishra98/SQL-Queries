-- 1. Find the movie with highest profit(vs order by)

	-- Method 1 
	
	SELECT name, gross - budget as 'profit' 
	FROM sql_subqueries.movies
	ORDER BY profit DESC LIMIT 1

	-- Method 2

	SELECT name, gross - budget as 'profit' 
	FROM sql_subqueries.movies
	WHERE (gross - budget) = (
		SELECT max(gross - budget) 
		FROM sql_subqueries.movies
	)

-- 2. Find how many movies have a rating > the avg of all the movie ratings(Find the count of above average movies)
	
	SELECT name, score FROM sql_subqueries.movies
	WHERE score >= (
		SELECT ROUND(AVG(score), 1) 
		FROM sql_subqueries.movies
	)
  ORDER BY score DESC

-- 3. Find the highest rated movie of 1981

	SELECT * FROM sql_subqueries.movies
	WHERE year = 1981 AND score = (
		SELECT MAX(score)
		FROM sql_subqueries.movies
		WHERE year = 1981
	)
    
-- 4. Find the highest rated movie among all movies whose number of votes are > the dataset avg votes

	SELECT * FROM sql_subqueries.movies
	WHERE score = (
		SELECT MAX(score)
		FROM sql_subqueries.movies
		WHERE votes > (
			SELECT AVG(votes)
            FROM sql_subqueries.movies
        )
	)
    
-- 5. Find all users who never ordered

	SELECT user_id FROM sql_subqueries.users
	WHERE user_id NOT IN (
		SELECT DISTINCT(user_id) FROM sql_subqueries.orders
	);


-- 6. Find all the movies made by top 3 directors(in terms of total gross income)

	WITH top_dir AS (
		SELECT director FROM sql_subqueries.movies
		GROUP BY director
		ORDER BY sum(gross) LIMIT 3
    )
    
    SELECT * FROM sql_subqueries.movies
    WHERE director IN (
		SELECT * FROM top_dir
    )

-- 7. Find all movies of all those actors whose filmography's avg rating > 8.5(take 25000 votes as cutoff)

	SELECT * FROM sql_subqueries.movies 
    WHERE star IN (
		SELECT star FROM sql_subqueries.movies
        WHERE votes > 25000 AND score > 8.5
    )

-- 8. Find the most profitable movie of each year

	SELECT * FROM sql_subqueries.movies
    WHERE (year, gross - budget) IN (
		SELECT year, MAX(gross-budget) 
        FROM sql_subqueries.movies
        GROUP BY year
	)

-- 9. Find the highest rated movie of each genre votes cutoff of 25000

    SELECT * FROM sql_subqueries.movies
    WHERE (genre, score) IN (
		SELECT genre, MAX(score) 
        FROM sql_subqueries.movies
        WHERE votes > 25000
        GROUP BY genre
	)

-- 10. Find the highest grossing movies of top 5 actor/director combo in terms of total gross income

	WITH tab AS(
		SELECT star, director, MAX(gross)
        FROM sql_subqueries.movies
        GROUP BY star, director
        ORDER BY SUM(gross) DESC LIMIT 5
	)
    SELECT * FROM sql_subqueries.movies
    WHERE (star, director, gross) IN (
		SELECT * FROM tab
    )

-- 11. Find all the movies that have a rating higher than the average rating of movies in the same genre.[Animation]

  	SELECT * FROM sql_subqueries.movies m1
  	WHERE score > (
    		SELECT AVG(score) FROM sql_subqueries.movies m2
    		WHERE m2.genre = m1.genre
  	)

-- 12. Get the percentage of votes for each movie compared to the total number of votes.

	  SELECT name, 
    votes*100/(SELECT SUM(votes) FROM sql_subqueries.movies)
    AS 'percent' FROM sql_subqueries.movies

-- 13. Display all movie names ,genre, score and avg(score) of genre

    SELECT name, genre, score, (
        SELECT AVG(score) FROM sql_subqueries.movies m2
        WHERE m2.genre = m1.genre
    ) 
    AS 'avg_score' FROM sql_subqueries.movies m1

-- 14. Find genres having avg score > avg score of all the movies

    SELECT genre, AVG(score) FROM sql_subqueries.movies m1
    GROUP BY genre HAVING AVG(score) > 
    (SELECT AVG(score) FROM sql_subqueries.movies)
    
