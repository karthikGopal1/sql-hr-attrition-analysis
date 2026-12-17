CREATE DATABASE hr_analytics;
USE hr_analytics;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    city VARCHAR(50),
    state VARCHAR(50)
);

CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(60),
    dept_id INT,
    job_level INT,                 
    min_salary INT,
    max_salary INT
   
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    dob DATE,
    hire_date DATE,
    termination_date DATE NULL,   
    termination_reason VARCHAR(50) NULL,
    job_id INT,
    dept_id INT,
    location_id INT,
    manager_id INT NULL,
    education VARCHAR(20),
    marital_status VARCHAR(20),
    overtime VARCHAR(3)
    );
   

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    emp_id INT,
    annual_salary INT,             
    from_date DATE,
    to_date DATE NULL
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    emp_id INT,
    review_year INT,
    performance_rating INT,       
    job_satisfaction INT,          
    work_life_balance INT,         
    training_hours INT
);

alter table jobs add constraint jobs_dept foreign key (dept_id) references departments(dept_id);

alter table employees add constraint emp_dept foreign key (dept_id) references departments(dept_id);

alter table employees add constraint emp_job foreign key (job_id) references jobs(job_id);

alter table employees add constraint emp_loc foreign key (location_id) references locations(location_id);

alter table salaries add constraint sal_emp foreign key (emp_id) references employees(emp_id);

alter table performance_reviews add constraint per_emp foreign key (emp_id) references employees(emp_id);

#active employee list
select * from employees where termination_date is null;

#count of active employee
select count(emp_id) from employees where termination_date is null;

#in active employee list
select * from employees where termination_date is not null;

#count of inactive employee
select count(emp_id) from employees where termination_date is not null;

#employee with greater then 50000 salary
select emp_id from salaries where annual_salary >50000;

#employee name start with k ('k%') , end with k ('%k'), and second or third letter with a ('_a%'),('__a%')
select *from employees where first_name like '%k';

# active irukkura employee salary less than 500000
select e.emp_id,e.first_name,s.annual_salary from employees e
   join salaries  s on e.emp_id=s.emp_id 
   where termination_date is null 
   and annual_salary <500000;

#highest salary to lowest salary with emp id ,first name
select e.emp_id,e.first_name,s.annual_salary from employees e 
join salaries s on e.emp_id=s.emp_id 
where s.from_date= (
select max(from_date)
 from salaries 
 where emp_id=e.emp_id) 
order by annual_salary desc;

# top 5 highest salary list with emp_id , first_name
select e.emp_id, e.first_name, s.annual_salary
from employees e
join salaries s on e.emp_id = s.emp_id
where s.from_date = (
    select max(from_date)
    from salaries
    where emp_id = e.emp_id
)
order by s.annual_salary desc
limit 5;

#where
#male employees only
select emp_id, first_name, gender from employees where gender = "male";

#employees with 2016-01-01 after hire date
select emp_id , hire_date from employees where hire_date>="2016-01-01";

#termination with low salary employees list
select * from employees where termination_reason="low salary";

#marital status married nu irukkuravanga 
select emp_id , first_name , marital_status from employees where marital_status="married";

#order by
#high age to low age employee list
select emp_id, first_name, dob from employees order by dob desc;

#recent hire employee
select emp_id , first_name, hire_date from employees order by hire_date desc limit 5;

#group by
#gender wise employees count
select gender, count(*) as total from employees group by gender;

#dept wise count
select dept_id, count(*) as total from employees group by dept_id;

#education wise active employee
select education, count(*) as total  from employees where termination_date is null group by education;

#having
#50 ku mela employees irukkura dept
select dept_id, count(*) as total from employees group by dept_id having count(*)>50;

#year wise hire count
select year(hire_date) as hire_year,count(*) as total from employees group by year(hire_date) order by hire_year desc;

#termination reason wise count
select termination_reason, count(*) as total from employees group by termination_reason having termination_reason is not null;

# join 
#employee name with job title
select e.first_name,e.last_name, j.job_title from employees e join jobs j on e.job_id=j.job_id;

#name + dept + city
select e.first_name, d.dept_name, l.city
      from employees e 
      join departments d on e.dept_id=d.dept_id
      join locations l on e.location_id=l.location_id
      order by first_name asc;
      
#dept wise active employees
select d.dept_name, count(*) as active_employee 
      from employees e join departments d on e.dept_id=d.dept_id
      where termination_date is null 
      group by dept_name ;
      
#left join 
#employees illatha department
select d.dept_name from departments d 
      left join employees e on d.dept_id=e.dept_id 
      where emp_id is null;

#employee + manager name
select e.emp_id, concat(e.first_name,' ',e.last_name) as emp_name,
      concat(m.first_name,' ',m.last_name) as manager_name
      from employees e 
      left join employees m
      on e.manager_id=m.emp_id;
      
#active employee oda latest salary
create view current_salary as
select s.emp_id , s.annual_salary from salaries s
       where from_date=(
       select  max(from_date) from salaries where emp_id=s.emp_id);
   
   select concat(e.first_name,' ',e.last_name) as emp_full_name, cs.annual_salary from employees e 
         left join current_salary cs on e.emp_id=cs.emp_id where termination_date is null;

#dept wise avg latest salary
select d.dept_name, round(avg(cs.annual_salary)) as avg_salary from employees e
      join departments d on d.dept_id=e.dept_id
      join current_salary cs on cs.emp_id=e.emp_id
      group by dept_name
      order by avg_salary desc;
      
#job wise actual min/max vs allowed min/max
select j.job_title, j.min_salary, j.max_salary, min(cs.annual_salary) as actual_min,max(cs.annual_salary) as actual_max
	from employees e
    join jobs j on e.job_id=j.job_id
    join current_salary cs on cs.emp_id=e.emp_id
    group by job_title,min_salary,max_salary;

#job max salary ah vida athigama vaanguravanga
select j.job_title, concat(e.first_name,' ',e.last_name) as full_name, cs.annual_salary, j.max_salary
      from employees e
      join jobs j on j.job_id=e.job_id
      join current_salary cs on cs.emp_id=e.emp_id
      where cs.annual_salary > j.max_salary;
      
#oru employee ku evlo thadava hike agi irukku
select e.first_name,e.emp_id,count(*) as salary_record, count(*) -1 as hikes
       from salaries s
       join employees e on e.emp_id=s.emp_id
       group by emp_id;
       
#top 5 highest paid active employee
select e.emp_id,e.first_name,cs.annual_salary
       from employees e
       join current_salary cs on cs.emp_id=e.emp_id
       where termination_date is null
       order by  cs.annual_salary desc
       limit 5;
       
#active employee oda age enna?
select emp_id,first_name,timestampdiff(year,dob,curdate()) as age
      from employees
      where termination_date is null;

#company la evlo years irunthu irukkanga
select emp_id,first_name,timestampdiff(year,hire_date,coalesce(termination_date,curdate())) as year_of_experience
      from employees;
      
#5 years mela irukkura active employees
SELECT emp_id, first_name, hire_date
FROM employees
WHERE termination_date IS NULL
AND TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) > 5;

#month wise hire count
select  month(hire_date) as hire_month,count(*) as total
      from employees 
      group by hire_month
      order by hire_month;

#year wise avg rating
select review_year, round(avg(performance_rating),2) as avg_rating
      from performance_reviews
      group by review_year;
      
#dept wise avg job satisfaction
select d.dept_name, round(avg(pr.job_satisfaction),2) as avg_job_satisfaction
	from performance_reviews pr
    join employees e on e.emp_id= pr.emp_id
    join departments d on d.dept_id=e.dept_id
    group by d.dept_name;

#performing rating 5 vaanguna employee
select distinct e.emp_id,e.first_name, pr.performance_rating
      from employees e
      join performance_reviews pr on pr.emp_id=e.emp_id
      where performance_rating = 5;
      
#work life balance kammi and overtime yes
select distinct e.emp_id,e.first_name, pr.review_year, pr.work_life_balance, e.overtime 
       from employees e
       join performance_reviews pr on pr.emp_id= e.emp_id
       where pr.work_life_balance < 2
       and e.overtime ='yes';
       
#top 10 highest training hours 
select distinct e.emp_id, e.first_name, sum(pr.training_hours) as total_hours
      from employees e
      join performance_reviews pr on pr.emp_id= e.emp_id
      group by e.emp_id
	  order by total_hours desc
      limit  10;

#overall attrition
select round(count(termination_date)*100/count(*),2) as attrition
      from employees;
      
#dept wise attrtion 
select d.dept_name, count(*) as total, count(e.termination_date) as left_company,
      round(count(e.termination_date)*100/count(*),2) as attrition
      from employees e 
      join departments d on d.dept_id = e.dept_id
      group by d.dept_name
      order by attrition desc;
      
#overtime wise attrition 
select  overtime, round(count(termination_date)*100/count(*),2) as attrition
      from employees 
      group	by overtime
      order by attrition desc;

#education wise attrition 
select education, count(*) as total, count(termination_date) as left_company,
      round(count(termination_date)*100/count(*),2) as attrition
      from employees 
      group by education
      order by attrition desc;

#low job satisfaction 1 or 2 irukkuravanga attrition 
select round(count(distinct case when e.termination_date is not null then e.emp_id end) *100/
       count(distinct e.emp_id),2) as attrtion
       from employees e
       join performance_reviews pr on pr.emp_id=e.emp_id
       where pr.job_satisfaction <=2;

#salary band wise attrition 
select case when cs.annual_salary < 500000 then'below 5L'
	   when cs.annual_salary <1000000 then '5L - below 10L'
       else '10L and above'
       end as salary_band,
       count(*) as total,
       count(e.termination_date) as left_company,
       round(count(e.termination_date)*100/count(*),2) as attrition
       from employees e
       join current_salary cs on cs.emp_id=e.emp_id
       group by salary_band
       order by salary_band;
