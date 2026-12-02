--Report the product_name, year, and price for every sale by joining the Sales and Product tables.
select *
from cinema
where id % 2 = 1
  and description <> 'boring'
order by rating desc;

--Find customers who visited the mall without making any transactions and count how many such visits each customer had.
select v.customer_id,
count(*)as count_no_trans from Visits v left join transactions t on v.visit_id = t.visit_id
where t.visit_id is null
group by v.customer_id;

--Find the IDs of days where the temperature was higher than the temperature on the previous day.
select w1.id from Weather w1
join Weather w2
    on DATEDIFF(w1.recordDate, w2.recordDate) = 1
where w1.temperature > w2.temperature;

--Report the names and bonus amounts of employees whose bonus is less than 1000 or who did not receive a bonus.
select e.name, b.bonus from Employee e
left join Bonus b
    ON e.empId = b.empId
where b.bonus < 1000
   or b.bonus is null;

--Find the names of employees who are managers and have at least five employees directly reporting to them.
select e1.name from Employee e1
join Employee e2
    on e1.id = e2.managerId
group by e1.id, e1.name
having count(e2.id) >= 5;
