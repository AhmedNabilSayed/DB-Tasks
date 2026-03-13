select Dept_Id , Ins_Degree , sum(Salary) from [Instructor]
group by grouping sets( Dept_Id , Ins_Degree)


select Dept_Id , Ins_Degree , salary , LAG(Salary) over(order by Ins_Degree) , LEAD(salary) over(order by Ins_Degree) from [Instructor]

create nonclustered index idx_Ins_Degree on [Instructor](Ins_Degree)


create table test2(
	id int ,
	name varchar(50),
	address varchar(100)
)


create clustered index idx on test2(id)


create view VAlex
as
	select St_Id , St_Fname , St_Lname from [Student]
where St_Address like '%Alex%'

select * from VAlex

create view VCairo
as	
	select St_Id , St_Fname , St_Lname from [Student]
where St_Address like '%Cairo%'

select * from VCairo

create view GetStudentLiveInCairoAndAlex
as
	select * from VAlex
	union all
	select * from VCairo


	select * from GetStudentLiveInCairoAndAlex