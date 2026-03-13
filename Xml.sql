---------From Sql to Xml

SELECT St_Fname ,St_Lname , Grade
FROM student 
inner join Stud_Course on student.St_Id = Stud_Course.St_Id
for xml raw('Student') , elements


SELECT St_Fname ,St_Lname , Grade
FROM student 
inner join Stud_Course on student.St_Id = Stud_Course.St_Id
for xml auto , elements

SELECT
Grade '@Grade'
,course.Crs_Name 'CourseName'
,St_Fname 'StudentName/St_FName'
,St_Lname 'StudentName/St_Lname'
FROM student 
inner join Stud_Course on student.St_Id = Stud_Course.St_Id
inner join Course on Stud_Course.Crs_Id = Course.Crs_Id
for xml path('Student') 

select 
St_Fname 'StudentName/St_FName'
,St_Lname 'StudentName/St_Lname'
, St_Address 'Address'
, St_Age 'Age'
from student
for xml path('student') , elements , root('students')


------- from Xml to Sql

declare @xml xml = '
<students>
  <student>
    <StudentName>
      <St_FName>Ahmed</St_FName>
      <St_Lname>Hassan    </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>22</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Amr</St_FName>
      <St_Lname>Magdy     </St_Lname>
    </StudentName>
    <Address>Cairo</Address>
    <Age>21</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Mona</St_FName>
      <St_Lname>Saleh     </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>44</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Khalid</St_FName>
      <St_Lname>Moahmed   </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>24</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Heba</St_FName>
      <St_Lname>Farouk    </St_Lname>
    </StudentName>
    <Address>Cairo</Address>
    <Age>25</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Ali</St_FName>
      <St_Lname>Hussien   </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>25</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Mohamed</St_FName>
      <St_Lname>Fars      </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>28</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Saly</St_FName>
      <St_Lname>Ahmed     </St_Lname>
    </StudentName>
    <Address>Mansoura</Address>
    <Age>24</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Fady</St_FName>
      <St_Lname>Ali       </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>24</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Marwa</St_FName>
      <St_Lname>Ahmed     </St_Lname>
    </StudentName>
    <Address>Cairo</Address>
    <Age>24</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Noha</St_FName>
      <St_Lname>Omar      </St_Lname>
    </StudentName>
    <Address>Cairo</Address>
    <Age>21</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Said</St_FName>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>Amr</St_FName>
      <St_Lname>Saleh     </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>30</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>HASSAN</St_FName>
      <St_Lname>Ali       </St_Lname>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>Hasssan</St_FName>
      <St_Lname>Mohmed    </St_Lname>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>Ali</St_FName>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>Ahmed</St_FName>
      <St_Lname>Mohamed   </St_Lname>
    </StudentName>
    <Address>alex</Address>
    <Age>22</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Manar</St_FName>
      <St_Lname>Mohamed   </St_Lname>
    </StudentName>
    <Address>Cairo</Address>
    <Age>33</Age>
  </student>
  <student>
    <StudentName>
      <St_FName>Ahmed%</St_FName>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>shaker</St_FName>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>ziad</St_FName>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>mohamed</St_FName>
    </StudentName>
  </student>
  <student>
    <StudentName>
      <St_FName>ahmed</St_FName>
    </StudentName>
  </student>
</students>';


declare @hdocs int;


exec sp_xml_preparedocument @hdocs output , @xml;



select * 
from openxml(@hdocs , '//student')
with(
St_Fname varchar(50) 'StudentName/St_FName',
St_Lname varchar(50) 'StudentName/St_Lname',
St_Address varchar(50) 'Address',
St_Age int 'Age'
);


exec sp_xml_removedocument @hdocs;