#. What is the total number of 'Movies' and 'TV Shows' on Netflix? 
/*SELECT type, COUNT(*) AS total
FROM netbook2
GROUP BY type;*/
#no. of movies are much higher than tv shows and the number are 6126 and 2664


#Which country has produced the most content (Movies + TV Shows) on Netflix? List the top 5 countries. 
/* #Which country has produced the most content (Movies + TV Shows) on Netflix? List the top 5 countries. 
select country , count(*) as total
from netbook2
where country !=''
group by country
order by total desc
limit 5
;*/

#3. Retrieve a list of all movies and TV shows released in the year 2020. 
/*select type , title
from netbook2
where release_year = 2020
order by type;
*/

#4. What are the titles of all movies directed by 'Kirsten Johnson'? 
/*select title, type, release_year
from netbook2
where director = 'Kirsten Johnson'*/

#5. Which content rating is the most common on Netflix? (Count of titles by rating). 
/*select rating, count(*) as total
from netbook2
group by rating
order by total desc;
the most common is TV-MA and the rearest are ur and nc-17
*/

#6. Find the list of all 'TV Shows' that have 5 or more seasons. 
/*SELECT title, duration
FROM netbook2
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) >= 5;*/

 #List all the movies produced in 'India' that belong to the 'Comedies' category
/*select country, type, title
from netbook2
where type = 'movie' and listed_in like '%Comedies%' and country = 'India';*/

#8. How many new shows/movies were released each year? Sort the results in descending order of the release year. 

/*SELECT release_year, type, COUNT(*) AS total
FROM netbook2
GROUP BY release_year, type
ORDER BY release_year DESC;*/

#9. Who are the top 5 directors with the highest number of directed movies (excluding 'Not Given')? 

/*SELECT director,
       COUNT(*) AS total_movies
FROM netflix_data
WHERE type = 'Movie'
      AND director != ''
GROUP BY director
ORDER BY total_movies DESC
LIMIT 5;*/

#10. In which year did Netflix add the highest amount of content to its platform? 
/*SELECT RIGHT(date_added, 4) AS year_added,
       COUNT(*) AS total_content
FROM netflix_data
GROUP BY RIGHT(date_added, 4)
ORDER BY total_content DESC
LIMIT 1;*/

#11. Which are the 5 oldest movies released in India on Netflix? 

/*select release_year, title
from netbook2
where country = 'india' and type = 'movie'
order by release_year
limit 5;*/

	#12. Find the titles of all movies listed as 'Documentaries' that were released after the year 2015. 

	/*select title, type, release_year
	from netbook2
	where type = 'movie'AND listed_in like '%Documentaries%' and release_year >= 2015
	order by release_year;*/
  #  13. Which movie has the longest duration in minutes on Netflix? 
/*SELECT title, duration
FROM netbook2
WHERE type = 'Movie'
ORDER BY CAST(SUBSTRING_INDEX(dura3tion, ' ', 1) AS UNSIGNED) DESC
LIMIT 1;*/

#14. What is the most recently released movie for each country? 

/*WITH ranked_movies AS (
    SELECT title,country,release_year,ROW_NUMBER() OVER(PARTITION BY country
    ORDER BY release_year DESC) AS rn
    FROM netflix_data
    WHERE type = 'Movie'
)
SELECT
    title,
    country,
    release_year
FROM ranked_movies
WHERE rn = 1;*/

#15. Identify the release years in which more than 50 movies from India were released. 
/*SELECT release_year,
COUNT(*) AS total_movies
FROM netbook2
WHERE type = 'Movie'
  AND country LIKE '%India%'
GROUP BY release_year
HAVING total_movies > 50
ORDER BY release_year;*/



