create database `netflix`;
use `netflix`;
select * from netflix_netflix;

-- Remove duplicates
select title,count(*) from netflix_netflix
group by title
having count(*)>1;

-- 1. count total no.of tv shows
select type,count(*) from netflix_netflix
where type='TV Show';

-- 2. Find all content released in the year 2021
select type,title,release_year from netflix_netflix
where release_year='2021';

-- 3. List distinct countries available
select distinct country from netflix_netflix
where country is not null;

-- 4. Find all Movies with rating PG-13
select type,title,rating 
from netflix_netflix
where type='Movie'
and rating='PG-13';

-- 5. Find top 5 latest added content (by date_added)
select title,date_added from netflix_netflix
order by date_added desc
limit 5;

-- 6.Find all TV Shows with more than 1 Season
select type,duration from netflix_netflix
where type='TV Show'
and duration not like'1 Season';

-- 7. Find all content that belongs to Documentaries
select title,listed_in from netflix_netflix
where listed_in like '%Documentaries';

-- 8. Movies longer than 100 minutes
select type,title,duration from netflix_netflix
where duration='100 min';

-- 9.Which year has the highest number of releases?
select release_year,count(*) from netflix_netflix
group by release_year
order by count(*);

-- 10.Find all content that belongs to Crime genre
select type,title,listed_in from netflix_netflix
where listed_in like '%crime%';


-- 11. Find the latest release year content for each country
with cte as (
select title, country, release_year,
row_number() over (partition by country order by release_year desc) as rn
from netflix_netflix
where country is not null
)
select title, country, release_year
from cte
where rn = 1;
