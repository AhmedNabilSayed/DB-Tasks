create table Emplyee (
	Id int primary key,
	Name nvarchar(50) not null,
	Salary money ,
	address nvarchar(100),
	age int,
	DeptId int foreign key references  Department(Id),
	constraint CHK_Employee_Salary check (Salary > 0),
	constraint CHK_Employee_Age check (age >= 18),
	constraint UQ_Employee_Name unique (Name)
);	

alter table department add constraint FK_Department_Manager foreign key (MangerId) references Emplyee(Id);

alter table emplyee add constraint defaultforSalary default 3000 for Salary;

INSERT INTO Emplyee (Id, Name, Salary, Address, Age, DeptId)
VALUES
(1, 'Ahmed', 5000, 'Cairo', 25, 1),
(2, 'Omar', 6000, 'Giza', 30, 2),
(3, 'Sara', 7000, 'Alex', 28, 1);

INSERT INTO Department (Id, Name, Location)
VALUES
(1, 'IT', 'Cairo'),
(2, 'HR', 'Giza');


select len(name) from Emplyee



select name from Emplyee
order by len(name) 

--- scalar function
create function getNAme (@id int)
returns nvarchar(50)
	begin 
	 declare @name nvarchar(50);
	 select @name = name from Emplyee where Id = @id;
	 return @name;
	end 


select dbo.getNAme(2)


---- inline table valued function
create function getEployee(@DeptId int)
returns table 
as
return 
(
	select * from Emplyee where DeptId = @DeptId
)

select * from dbo.getEployee(1)


--- multi statement table valued function

alter function getEployee2(@OrderBy varchar(20))
returns @EmplyeeTable table 
(
	Name nvarchar(50),
	Salary money
	
)
begin
	if @OrderBy = 'Name'
		insert into @EmplyeeTable
		select top 100 Name , Salary from Emplyee order by Name
	else if @OrderBy = 'Salary'
		insert into @EmplyeeTable
		select top 100 Name , Salary from Emplyee order by Salary
	return
end

select * from dbo.getEployee2('Salary')



INSERT INTO Emplyee (Id, Name, Salary, Address, Age, DeptId)
VALUES
(4, 'yara',   7000, 'Alex', 28, 1),
(5, 'Mona',   6500, 'Cairo', 26, 2),
(6, 'Hassan', 8000, 'Giza', 35, 1),
(7, 'Nour',   5500, 'Alex', 24, NULL);


select * 
from
(

select * , DENSE_RANK() over(partition by address order by salary) as dn from Emplyee
) as newTable
where dn = 2
--- window function
select id, name , salary, address,
		emp_Prev = Lag(salary) over( order by salary),
		emp_Next = Lead(salary) over( order by salary),
		First= First_value(salary) over( order by salary),
		Last = Last_value(salary) over( order by salary rows between unbounded preceding and unbounded following)
		from Emplyee