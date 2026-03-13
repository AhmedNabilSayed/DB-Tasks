declare  c1 cursor
for select St_Id , St_Fname from dbo.Student
for read only

declare @id int , @name nvarchar(50)
open c1
fetch c1 into @id , @name
while @@fetch_status = 0
begin
 select @id as Student_Id , @name as Student_First_Name
 fetch c1 into @id , @name
 end 

 close c1
 deallocate c1





 declare c1 cursor
 for select st_fname from dbo.Student where St_Fname is not null
 for read only
 declare @name nvarchar(50) , @allnames varchar(max) = ''
 open c1
 fetch c1 into @name
 while @@fetch_status = 0
 begin
  set @allnames = CONCAT(@allnames , ',' , @name )
  fetch c1 into @name
  end

  select @allnames as All_Student_First_Names
  close c1
  deallocate c1




  declare c1 cursor
  for select salary from Instructor
  for update
  declare @salary money
  open c1
  fetch c1 into @salary

  while @@fetch_status = 0
  begin
  if @salary < 5000
  begin
   set @salary = @salary * 1.1
   update Instructor set Salary = @salary where current of c1
  end
  else
  begin
     set @salary = @salary * 1.05
     update Instructor set Salary = @salary where current of c1
     end
   fetch c1 into @salary
   end
   close c1
   deallocate c1