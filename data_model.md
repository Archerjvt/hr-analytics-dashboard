# Data Model Documentation

## Tables and Relationships

Employees (central fact table)
  -> Departments (many-to-one via DepartmentID)
  -> Positions (linked via DepartmentID)
  -> TerminationReasons (one-to-one via EmployeeID)

## Key Power BI DAX Measures

Headcount = COUNTROWS(FILTER(Employees, Employees[EmploymentStatus] = "Active"))

Attrition Rate = DIVIDE([Terminations], [ActiveHeadcount]) * 100

Avg Tenure Years = AVERAGEX(Employees, DATEDIFF(Employees[HireDate], IF(ISBLANK(Employees[TerminationDate]), TODAY(), Employees[TerminationDate]), YEAR))

Hiring Velocity = AVERAGEX(Positions, DATEDIFF(Positions[PostedDate], Positions[FilledDate], DAY))

DEIB Percentage = DIVIDE([CountByDemographic], [TotalInGroup]) * 100

## Refresh Schedule
- Data extracted from UKG HRIS via SQL Server connection
- Power BI scheduled refresh daily at 6 AM
- Manual refresh available on demand
