-- HR Analytics Dashboard - KPI Queries
-- Author: Vijay Teli

-- 1. Current Headcount by Department
SELECT 
    d.DepartmentName,
    COUNT(e.EmployeeID) AS Headcount
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE e.EmploymentStatus = 'Active'
GROUP BY d.DepartmentName
ORDER BY Headcount DESC;

-- 2. Monthly Attrition Rate (Last 12 Months)
SELECT 
    FORMAT(t.TerminationDate, 'yyyy-MM') AS TermMonth,
    COUNT(t.EmployeeID) AS Terminations,
    (SELECT COUNT(*) FROM Employees WHERE EmploymentStatus = 'Active') AS ActiveCount,
    CAST(COUNT(t.EmployeeID) AS FLOAT) / 
        NULLIF((SELECT COUNT(*) FROM Employees WHERE EmploymentStatus = 'Active'), 0) * 100 
        AS AttritionRate
FROM TerminationReasons t
WHERE t.TerminationDate >= DATEADD(MONTH, -12, GETDATE())
GROUP BY FORMAT(t.TerminationDate, 'yyyy-MM')
ORDER BY TermMonth;

-- 3. Average Tenure by Department (in years)
SELECT 
    d.DepartmentName,
    AVG(DATEDIFF(DAY, e.HireDate, 
        ISNULL(e.TerminationDate, GETDATE())) / 365.25) AS AvgTenureYears,
    COUNT(e.EmployeeID) AS EmployeeCount
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName
ORDER BY AvgTenureYears DESC;

-- 4. Hiring Velocity - Average Days to Fill
SELECT 
    d.DepartmentName,
    AVG(DATEDIFF(DAY, p.PostedDate, p.FilledDate)) AS AvgDaysToFill,
    COUNT(p.PositionID) AS PositionsFilled
FROM Positions p
JOIN Departments d ON p.DepartmentID = d.DepartmentID
WHERE p.FilledDate IS NOT NULL
    AND p.PostedDate >= DATEADD(MONTH, -12, GETDATE())
GROUP BY d.DepartmentName
ORDER BY AvgDaysToFill;

-- 5. DEIB Diversity Breakdown by Department and Level
SELECT 
    d.DepartmentName,
    e.JobLevel,
    e.Gender,
    e.Ethnicity,
    COUNT(e.EmployeeID) AS EmployeeCount,
    CAST(COUNT(e.EmployeeID) AS FLOAT) / 
        SUM(COUNT(e.EmployeeID)) OVER (PARTITION BY d.DepartmentName, e.JobLevel) * 100 
        AS Percentage
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE e.EmploymentStatus = 'Active'
GROUP BY d.DepartmentName, e.JobLevel, e.Gender, e.Ethnicity
ORDER BY d.DepartmentName, e.JobLevel;

-- 6. Voluntary vs Involuntary Turnover
SELECT 
    CASE WHEN t.IsVoluntary = 1 THEN 'Voluntary' ELSE 'Involuntary' END AS TurnoverType,
    t.TerminationReason,
    COUNT(*) AS TermCount
FROM TerminationReasons t
WHERE t.TerminationDate >= DATEADD(MONTH, -12, GETDATE())
GROUP BY t.IsVoluntary, t.TerminationReason
ORDER BY TermCount DESC;

-- 7. New Hires by Month
SELECT 
    FORMAT(e.HireDate, 'yyyy-MM') AS HireMonth,
    COUNT(e.EmployeeID) AS NewHires
FROM Employees e
WHERE e.HireDate >= DATEADD(MONTH, -12, GETDATE())
GROUP BY FORMAT(e.HireDate, 'yyyy-MM')
ORDER BY HireMonth;

-- 8. Headcount Trend Month over Month
SELECT 
    FORMAT(months.MonthDate, 'yyyy-MM') AS ReportMonth,
    (SELECT COUNT(*) FROM Employees 
     WHERE HireDate <= EOMONTH(months.MonthDate) 
     AND (TerminationDate IS NULL OR TerminationDate > EOMONTH(months.MonthDate))
    ) AS Headcount
FROM (
    SELECT DATEADD(MONTH, -n, GETDATE()) AS MonthDate
    FROM (VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11)) AS t(n)
) months
ORDER BY ReportMonth;
