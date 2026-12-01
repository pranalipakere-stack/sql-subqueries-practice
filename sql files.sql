use employees;
describe employees;
describe salaries;
describe departments;
describe dept_emp;
describe dept_manager;
describe titles;
select * from employees;
select * from dept_emp;

#Find employees whose salary is greater than the average salary of all salary records.  
select emp_no,salary 
from salaries 
where salary >(
select avg(salary)
from salaries);
#Find the employees who earn the highest salary in the salaries table.
select emp_no,salary
from salaries 
where salary =( select
max(salary) from salaries );
#Find employees whose salary is less than the average salary of their own department.
select d.emp_no,d.dept_no,s.salary 
from dept_emp d 
inner join salaries s 
on d.emp_no = s.emp_no 
where s.salary <(
select avg(s2.salary)
from dept_emp d2
inner join salaries s2
on d2.emp_no = s2.emp_no 
where d2.dept_no = d.dept_no);
#Find employees whose salary is greater than the average salary of their own department.
select d.emp_no,d.dept_no,s.salary 
from dept_emp d 
inner join salaries s 
on d.emp_no = s.emp_no 
where s.salary >(
select avg(s2.salary)
from dept_emp d2
inner join salaries s2
on d2.emp_no = s2.emp_no 
where d2.dept_no = d.dept_no);
#Find employees whose salary is greater than 60,000.
select emp_no,salary 
from salaries 
where salary >(select 
60000);
#Find employees who earn the same salary as employee number 10001.
select emp_no,salary
from salaries 
where salary in(
select salary
from salaries
where emp_no =10001);
#Find employees who work in the same department as employee 10001.
select emp_no,dept_no 
from dept_emp 
where dept_no in(
select dept_no 
from dept_emp
where emp_no = 10001);
# Find employees who have the same hire date as employee 10005.
select emp_no, first_name, hire_date
from employees
where hire_date = (
select hire_date
from employees
where emp_no = 10005
);
#Find employees whose salary is equal to the lowest salary in the salaries table.
select emp_no,salary
from salaries 
where salary =(select 
min(salary) from salaries);
# Find employees hired before employee 10005.
select emp_no, first_name, hire_date
from employees
where hire_date < (
select hire_date
from employees
where emp_no = 10005
);