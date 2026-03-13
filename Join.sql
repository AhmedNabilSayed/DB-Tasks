-- Returns only matching rows from both tables
SELECT 
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person p
INNER JOIN HumanResources.Employee e
    ON p.BusinessEntityID = e.BusinessEntityID;


--- Returns all rows from the left table + matching rows from the right

SELECT 
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person p
LEFT JOIN HumanResources.Employee e
    ON p.BusinessEntityID = e.BusinessEntityID;


----- Returns all rows from the right table + matching rows from the left

SELECT 
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person p
RIGHT JOIN HumanResources.Employee e
    ON p.BusinessEntityID = e.BusinessEntityID;

----Returns all rows from both tables
SELECT 
    p.FirstName,
    p.LastName,
    e.JobTitle
FROM Person.Person p
FULL OUTER JOIN HumanResources.Employee e
    ON p.BusinessEntityID = e.BusinessEntityID;


---- Returns the Cartesian product of both tables, which means it will return all possible combinations of rows from both tables.

SELECT 
    p.FirstName,
    p.LastName,
    c.CustomerID
FROM Person.Person p
CROSS JOIN Sales.Customer c;



