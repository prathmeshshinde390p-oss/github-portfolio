select * from[dbo].[DimEmployee];
select Title,
sum(BaseRate) as Total_cost,
count(EmployeeKey) as Total_employee
from dbo.DimEmployee
group by Title
order by Total_cost Desc;