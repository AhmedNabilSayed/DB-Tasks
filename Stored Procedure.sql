

-- This procedure calculates the sum of all numbers between two values (start and end)
alter proc SumOfRangeNumber @start int , @end int
as
declare @sum int = 0
declare @tmb int

if @start > @end
begin
	set @tmb = @start
	set @start = @end
	set @end = @tmb
end

while @start <= @end
begin
   set	@sum += @start 
   set	@start = @start + 1
end
select @sum


SumOfRangeNumber 5 , 1

-- This procedure calculates the area of a circle using the formula π * r²
alter proc AreaOfCircle @radius float 
as
declare @area float
set @area =POWER(@radius , 2) * 3.14
select concat('Area of circle which radius is ' , @radius,' ' , 'is ' , @area)


AreaOfCircle 2.2

-- This procedure categorizes a person based on their age (Child, Adult, or Senior)

alter proc GetAgeCategory @age int
as
if @age < 18
	print 'Category is Child'
else if @age between 18 and 59
	print 'Category is Adult'
else
	print 'Category is Senior'

GetAgeCategory 60

-- This procedure receives numbers as a comma-separated string and returns max, min, and average values
create proc GetMaxMinAvg_Of_Numbers @Numbers varchar(max)
as
declare @max int
declare @min int
declare @avg float

select
@max = MAX(convert(int , value)) ,
@min = MIN(CONVERT(int , value)) ,
@avg = AVG(CONVERT(float , value))
from string_split(@Numbers , ',')

select @max as MaximumNumbers , @min as MinimumNumbers , @avg as AverageOfNumbers


GetMaxMinAvg_Of_Numbers '5,15,20,25,32'


CREATE table Numbers (
    Number INT
)

-- This procedure calculates the maximum, minimum, and average values from a table of numbers

CREATE PROCEDURE GetMinMaxAvg
    @Numbers Numbers READONLY
AS
BEGIN
    DECLARE @Max INT, @Min INT, @Avg FLOAT;
    SELECT @Max = MAX(Number), @Min = MIN(Number), @Avg = AVG(CAST(Number AS FLOAT))
    FROM @Numbers;
    
    SELECT @Max AS MaximumValue, @Min AS MinimumValue, @Avg AS AverageValue;
END

DECLARE @Numbers Numbers;
INSERT INTO @Numbers (Number) VALUES (5), (15), (20), (25), (35);

EXEC GetMinMaxAvg @Numbers

