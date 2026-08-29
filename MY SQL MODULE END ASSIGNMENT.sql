-- create database 
create database E_Learning_Platform_Purchases ;
-- creating table named learners
create table learners(
	learner_id  int primary key,
    full_name varchar(30),
    country varchar(20)
);
-- creating table named courses
create table courses(
	course_id  int primary key,
    course_name varchar (50),
    category varchar (30),
    unit_price decimal (10,2)
);
-- creating table named purchases
create table purchases(
	purchase_id int primary key,
    learner_id int,
    course_id int,
    quantity int,
    purchase_date date,
    foreign key (learner_id) references learners ( learner_id),
    foreign key (course_id) references courses ( course_id)
);
-- inserting values for tables
-- Learners
insert into learners values
(1, 'Aarav Kumar', 'India'),
(2, 'Priya Sharma', 'India'),
(3, 'John Smith', 'USA'),
(4, 'Mei Chen', 'China'),
(5, 'Liam Brown', 'UK');
-- Courses 
insert into courses values
(101, 'Excel for Data Analysis', 'Data Analytics', 20000.00),
(102, 'Python Basics', 'Programming', 15000.00),
(103, 'Digital Marketing 101', 'Marketing', 25000.00),
(104, 'Intro to Data literacy', 'Beginner', 0),
(105, 'Advanced Power BI', 'Data Analytics', 15000.00);
-- Purchases 
insert into purchases values
(1, 1, 101, 1, '2026-01-05'),
(2, 1, 105, 2, '2026-01-10'),
(3, 2, 102, 1, '2026-02-01'),
(4, 3, 103, 1, '2026-02-15'),
(5, 3, 104, 3, '2026-03-01'),
(6, 4, 101, 1, '2026-03-10'),
(7, 4, 105, 1, '2026-04-02');
-- Data exploration using inner,left and right joins
select
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as category,
    p.quantity as quantity,
    format (p.quantity * c.unit_price, 2) as total_amount,
    p.purchase_date as purchase_date
from purchases p
inner join learners l on p.learner_id = l.learner_id
inner join courses c on p.course_id = c.course_id
order by (p.quantity * c.unit_price) desc;
-- LEFT JOIN: all learners, including those with no purchases
select 
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as category,
    p.quantity as quantity,
    format(p.quantity * c.unit_price, 2) as total_amount,
    p.purchase_date as purchase_date
from learners l
left join purchases p on l.learner_id = p.learner_id
left join courses c on p.course_id = c.course_id
order by (p.quantity * c.unit_price) desc;
-- RIGHT JOIN: all courses, including those never purchased
select 
    l.full_name as learner_name,
    c.course_name as course_name,
    c.category as category,
    p.quantity as quantity,
    format(p.quantity * c.unit_price, 2) as total_amount,
    p.purchase_date as purchase_date
from purchases p
right join courses c on p.course_id = c.course_id
left join learners l on p.learner_id = l.learner_id
order by (p.quantity * c.unit_price) desc;
-- Q1:Each learner's total spending with country
select 
l.full_name AS learner_name, l.country as country,
       format (sum(p.quantity * c.unit_price), 2) as total_spending
from learners l
join purchases p on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name, l.country
order by sum(p.quantity * c.unit_price) desc;
-- Q2: Top 3 most purchased courses by quantity
select c.course_name as course_name, sum(p.quantity) as total_quantity
from purchases p
join courses c on p.course_id = c.course_id
group by c.course_id, c.course_name
order by total_quantity desc
limit 3;
-- Q3: Each category's total revenue and unique learner count
select c.category as category,
      format (sum(p.quantity * c.unit_price), 2) as total_revenue,
       count(distinct p.learner_id) as unique_learners
from purchases p
join courses c on p.course_id = c.course_id
group by c.category
order by sum(p.quantity * c.unit_price) desc;
-- Q4: Learners who purchased from more than one category
select l.full_name as learner_name, count(distinct c.category) as category_count
from purchases p
join learners l on p.learner_id = l.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name
having count(distinct c.category) > 1;
-- Q5: Courses that was never purchased
select c.course_name as course_name
from courses c
left join purchases p on c.course_id = p.course_id
where p.purchase_id is null;
-- Q6: Learners whose total spending is above average learner spending
select learner_name, total_spending from (
    select l.full_name as learner_name,
           SUM(p.quantity * c.unit_price) as total_spending
    from learners l
    join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
    group by l.learner_id, l.full_name
) as learner_totals
where total_spending > (
   select avg(spending) from (
       select sum(p2.quantity * c2.unit_price) as spending
        from purchases p2
       join courses c2 on p2.course_id = c2.course_id
        group by p2.learner_id
    ) as avg_calculation
);
-- Q7: Courses priced higher than any course in 'Beginner' category
select course_name, unit_price
from courses
where unit_price > any (
    select unit_price from courses where category = 'Beginner'
);
-- Q8: Learners who spent more than the average spending in their own country
select learner_name, country, total_spending from (
   select l.full_name as learner_name, l.country as country,
           sum(p.quantity * c.unit_price) as total_spending
    from learners l
    join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
    group by l.learner_id, l.full_name, l.country
) t1
where total_spending > (
  select avg(t2.total_spending)
    from (
       select l2.country as country,
               l2.learner_id,
               sum(p2.quantity * c2.unit_price) as total_spending
     from learners l2
       join purchases p2 on l2.learner_id = p2.learner_id
       join courses c2 on p2.course_id = c2.course_id
        group by l2.learner_id, l2.country
    ) t2
    where t2.country = t1.country
);
-- Q9: CTE for total spending per learner, then filter above 10,000
with learner_spending as (
   select l.full_name as learner_name,
           sum(p.quantity * c.unit_price) as total_spending
   from learners l
   join purchases p on l.learner_id = p.learner_id
    join courses c on p.course_id = c.course_id
   group by l.learner_id, l.full_name
)
select learner_name, format(total_spending, 2) as total_spending
from learner_spending
where total_spending > 10000
order by total_spending desc;
-- Q10: CASE expression to classify learners by spending
with learner_spending as (
    select l.full_name as learner_name,
           sum(p.quantity * c.unit_price) as total_spending
   from learners l
    join purchases p on l.learner_id = p.learner_id
   join courses c on p.course_id = c.course_id
   group by l.learner_id, l.full_name
)
select learner_name,
       format(total_spending, 2) as total_spending,
      case
          when total_spending > 15000 then 'High Value'
          when total_spending between 8000 and 15000 then 'Medium Value'
          else 'Low Value'
       end as spending_category
from learner_spending
order by total_spending desc;
-- Q11: Display all courses, replace NULL purchase counts with 0
select 
    c.course_name as course_name,
    ifnull(count(p.purchase_id), 0) as purchase_count
from courses c
left join purchases p on c.course_id = p.course_id
group by c.course_id, c.course_name
order by purchase_count desc;
--  creating the view 
create view category_performance_view as
select
    c.category as category,
    sum(p.quantity * c.unit_price) as total_revenue,
   count(p.purchase_id) as number_of_purchases,
    sum(p.quantity * c.unit_price) / count(p.purchase_id) as avg_revenue_per_purchase
from purchases p
join courses c on  p.course_id = c.course_id
group by c.category; 



    

    
    
