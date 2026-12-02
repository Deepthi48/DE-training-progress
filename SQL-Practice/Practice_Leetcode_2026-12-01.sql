-- Find the names of customers who were either not referred by anyone or were referred by a customer whose ID is not 2
SELECT name FROM Customer WHERE referee_id != 2 OR referee_id IS NULL;

--Find the name, population, and area of countries that are considered big, meaning they have an area of at least 3,000,000 km² or a population of at least 25,000,000.
select name, population, area from world where population >= 25000000 or area >= 3000000;

--Find all authors who have viewed at least one of their own articles and return their author IDs in ascending order.
select distinct  author_id as id from Views where author_id = viewer_id
order by id asc;

--Find the IDs of all tweets whose content length exceeds 15 characters, as these tweets are considered invalid.
select tweet_id from Tweets where length(content) > 15;

--Display the unique ID and name of every employee by joining the Employees and EmployeeUNI tables, showing NULL for employees who do not have a unique ID assigned.
select eu.unique_id, e.name from Employees e
left join EmployeeUNI eu on e.id = eu.id;
