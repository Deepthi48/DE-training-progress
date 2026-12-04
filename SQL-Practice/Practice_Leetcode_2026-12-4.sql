--Find the number of times each student attended each subject exam, including subjects they never attended, and return all student-subject combinations ordered by student_id and subject_name.
select 
    s.student_id,
    s.student_name,
    su.subject_name,
    count(e.student_id) as attended_examss
from students s
cross join subjects su
left join examinations e
    on s.student_id = e.student_id
    and su.subject_name = e.subject_name
group by 
    s.student_id,
    s.student_name,
    su.subject_name
order by 
    s.student_id,
    su.subject_name;

--Find each user's confirmation rate, where confirmation rate = confirmed messages ÷ total confirmation requests, returning 0 for users with no requests and rounding to 2 decimal places.
select
    s.user_id,
    round(
        ifnull(
            avg(case when c.action = 'confirmed' then 1 else 0 end),
            0
        ),
        2
    ) as confirmation_rate
from signups s
left join confirmations c
    on s.user_id = c.user_id
group by s.user_id;

--Find the weighted average price for each product based on units sold during each price period, returning 0 if the product was never sold.
select
    p.product_id,
    ifnull(
        round(
            sum(p.price * u.units) / sum(u.units),
            2
        ),
        0
    ) as average_price
from prices p
left join unitssold u
    on p.product_id = u.product_id
   and u.purchase_date between p.start_date and p.end_date
group by p.product_id;

--Find the average experience years of employees working on each project, rounded to 2 decimal places.
select
    p.project_id,
    round(avg(e.experience_years), 2) as average_years
from project p
join employee e
    on p.employee_id = e.employee_id
group by p.project_id;
