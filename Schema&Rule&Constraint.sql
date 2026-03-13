use Test
go
create table coure(
Id int primary key identity(1,1),
Name NVarChar(20),
Duration money,
)



Create Table Student(
Id int  identity(1,1),
FName NVarChar(20) not null,
LName NVarChar(20) ,
Address NVarChar(50) default 'cairo',
gender char(1),
Bd date,
age  as (year(GetDate()) - year(Bd)),
CourseId int,
constraint FK_Student_CourseId foreign key (CourseId) references Course(Id)
	on delete Set null on update cascade,
constraint Address_Range check (Address in ('cairo','giza','alex')),
constraint UQ_Student_FullName unique (FName,LName),
constraint Primary_Student_Id primary key (Id , FName),
constraint Gander_Check check(gender= 'm' or gender = 'f'),

)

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


create schema ins

alter schema ins transfer student

select * from st

create synonym st for ins.student


alter table ins.student add  height decimal(5,2) default 0.00

create rule r1 as @x > 1000

sp_bindrule 'r1','ins.student.height'
sp_unbindrule 'ins.student.height'

drop rule r1


alter table ins.student  drop constraint DF__Student__height__52593CB8

create default ddef1 as 5000


sp_bindefault 'ddef1','ins.student.height'

sp_unbindefault 'ins.student.height'

drop default ddef1

sp_addtype complexDT , 'int'

sp_bindrule 'r1',complexDT
sp_bindefault 'ddef1',complexDT


create table Instructor(
Id int primary key identity(1,1),
name nvarchar(20),
salary complexDT
)
