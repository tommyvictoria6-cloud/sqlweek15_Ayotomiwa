select *
from EmployeeSalary

select EmployeeID, salary, (Select AVG (Salary) from EmployeeSalary) as AllAvgSalary
from EmployeeSalary

select EmployeeID, salary, AVG (Salary) over () as AllAvgSalary
from EmployeeSalary

select EmployeeID, salary, AVG (Salary) as AllAvgSalary
from EmployeeSalary
group by EmployeeID, Salary
order by 1,2

select a.EmployeeID, all
from (select EmployeeID, salary, AVG (Salary) over () as AllAvgSalary
from EmployeeSalary) a

select EmployeeID, JobTitle, Salary
from EmployeeSalary

