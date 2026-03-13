create database RouteCompany

use RouteCompany

-- Insert sample data into Tables
create table Department
(
DeptNo int primary key,
DeptName varchar(20),
location varchar(20)
)

insert into Department
	values(1 , 'Research' , 'NY'),
		  (2 , 'Accounting' , 'DS'),
		  (3 , 'Marketing' , 'KW')

create table Employee
(
EmpNo int primary key,
Emp_Fname varchar(20) not null,
Emp_Lname varchar(20) not null,
Dept_No int references department(DeptNo),
Salary int unique
)

insert into Employee
	values(25348 ,'Mathew' ,'Smith'	, 3 , 2500),
		  (10102 , 'Ann' , 'Jones' , 3 , 3000),
		  (18316 , 'John' , 'Barrymore' , 1 , 2400),
		  (29346 , 'James' , 'James' , 2 , 2800),
		  (9031 , 'Lisa' , 'Bertoni' , 2 , 4000),
		  (2581 , 'Elisa' , 'Hansel' , 2 , 3600),
		  (28559 , 'Sybl' , 'Moser' , 1 , 2900)


------ Testing Referential Integrity ------
-- Trying to insert EmpNo into Works_on without ProjectNo will fail

insert into Works_on(EmpNo)
	values(11111)

-- Trying to update EmpNo in Works_on when the new EmpNo does not exist will fail

update Works_on
	set EmpNo = 11111
	where EmpNo = 10102

-- Trying to update Employee EmpNo that exists in Works_on will fail due to FK constraint

update HR.Employee
	set EmpNo = 22222
	Where EmpNo = 10102

-- Trying to delete Employee that is referenced in Works_on will fail due to FK constraint


delete from HR.Employee
	where EmpNo = 10102







-- Increase project budget by 10% for projects worked on by EmpNo 10102
update Company.Project 
	set budget *= 1.1
	from Company.Project P join Works_on W
	on P.ProjectNo = W.ProjectNo and W.EmpNo = 10102 


-- Rename department to 'Sales' where employee first name is 'James'
update Company.Department
	set DeptName = 'Sales'
	from HR.Employee E join Company.Department D
	on D.DeptNo = E.Dept_No and E.Emp_Fname = 'James'

-- Update Enter_Date in Works_on for employees in Sales department and ProjectNo 1
update Works_on 
set Enter_Date = '2007-12-12'
from Company.Department D join HR.Employee E
on D.DeptNo = E.Dept_No and D.DeptName = 'Sales'
join Works_on W 
on E.EmpNo = W.EmpNo and W.ProjectNo = 1

-- Delete Works_on records for employees in KW location
delete from Works_on
from Company.Department D join HR.Employee E
on D.DeptNo = E.Dept_No and D.location = 'KW'
join Works_on W 
on E.EmpNo = W.EmpNo
