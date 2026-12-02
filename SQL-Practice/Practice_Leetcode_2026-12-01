-- Find Customer Referee
SELECT name FROM Customer WHERE referee_id != 2 OR referee_id IS NULL;

--Big Countries
select name, population, area from world where population >= 25000000 or area >= 3000000;

--Article Views I
select distinct  author_id as id from Views where author_id = viewer_id
order by id asc;

--Invalid Tweets
select tweet_id from Tweets where length(content) > 15;

--Replace Employee ID With The Unique Identifier
select eu.unique_id, e.name from Employees e
left join EmployeeUNI eu on e.id = eu.id;
