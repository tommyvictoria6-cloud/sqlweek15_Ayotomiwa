CREATE TABLE #temp_employee (
EmployeeID int,
JobTitle varchar(100),
salary int
)

select *
from #temp_employee

insert into #temp_employee values (
'1001', 'HR', '45000'
)

insert into #temp_employee
select *
from [SQL TUTORAL]..EmployeeSalary


create table #Temp_Employee2 (
JobTitle varchar (50),
EmployeesPerJob int,
AvgAge int,
AvgSalary int)

INSERT INTO #Temp_Employee2
SELECT JobTitle, Count(JobTitle), Avg(Age), AVG(salary)
FROM [SQL TUTORAL]..EmployeeDemographics emp
JOIN [SQL TUTORAL]..EmployeeSalary sal
    ON emp.EmployeeID = sal.EmployeeID
group by JobTitle

select *
from #Temp_Employee2