-- Veeva Systems Workday HCM Implementation
-- Business Systems Analyst HR Reporting & Configuration Queries

-- 1. Global Headcount Dashboard (Executive KPI)
SELECT 
    Country,
    Department,
    COUNT(*) as Headcount,
    SUM(CASE WHEN Status = 'Active' THEN 1 ELSE 0 END) as Active_Count,
    SUM(CASE WHEN Status = 'Terminated' THEN 1 ELSE 0 END) as Terminated_Count,
    AVG(Base_Salary) as Avg_Salary,
    AVG(CASE WHEN Performance_Rating = 'Exceeds' THEN Base_Salary END) as Avg_Salary_High_Performers
FROM global_workforce_data
GROUP BY Country, Department
ORDER BY Country, Headcount DESC;

-- 2. Benefits Enrollment Analysis (US Only)
SELECT 
    Department,
    COUNT(*) as Total_Eligible,
    SUM(CASE WHEN Benefits_Enrolled = 1 THEN 1 ELSE 0 END) as Enrolled_Count,
    ROUND(
        SUM(CASE WHEN Benefits_Enrolled = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) as Enrollment_Rate,
    AVG(Base_Salary) as Avg_Salary_Enrolled
FROM global_workforce_data
WHERE Country = 'USA' AND Status = 'Active'
GROUP BY Department
HAVING Enrollment_Rate < 95  -- Flag departments with low enrollment
ORDER BY Enrollment_Rate ASC;

-- 3. Turnover Analysis (Voluntary vs Involuntary)
SELECT 
    Country,
    Termination_Reason,
    COUNT(*) as Termination_Count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY Country), 2
    ) as Pct_of_Country_Total,
    AVG(JULIANDAY(Termination_Date) - JULIANDAY(Hire_Date)) as Avg_Tenure_Days
FROM global_workforce_data
WHERE Status = 'Terminated' AND Termination_Date >= date('now', '-12 months')
GROUP BY Country, Termination_Reason
ORDER BY Country, Termination_Count DESC;

-- 4. PTO Accrual Compliance Check (Absence Management)
SELECT 
    Employee_ID,
    Department,
    Country,
    PTO_Balance_Hours,
    CASE 
        WHEN PTO_Balance_Hours > 240 THEN 'Over Cap - Action Required'
        WHEN PTO_Balance_Hours < 40 THEN 'Low Balance'
        ELSE 'OK'
    END as Balance_Status,
    Base_Salary / 2080 as Hourly_Rate,  -- For accrual calculations
    (PTO_Balance_Hours * (Base_Salary / 2080)) as PTO_Liability_USD
FROM global_workforce_data
WHERE Status = 'Active'
ORDER BY PTO_Liability_USD DESC
LIMIT 100;  -- Top 100 liabilities

-- 5. Manager Hierarchy & Span of Control (Workday Org Chart)
SELECT 
    Manager_ID,
    COUNT(*) as Direct_Reports,
    AVG(Base_Salary) as Team_Avg_Salary,
    SUM(CASE WHEN Performance_Rating = 'Exceeds' THEN 1 ELSE 0 END) as High_Performers,
    ROUND(
        SUM(CASE WHEN Performance_Rating = 'Exceeds' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2
    ) as High_Performer_Pct
FROM global_workforce_data
WHERE Status = 'Active'
GROUP BY Manager_ID
HAVING Direct_Reports > 10  -- Flag managers with large spans
ORDER BY Direct_Reports DESC;

-- 6. Compensation Analysis by Level (Business Process Validation)
SELECT 
    Department,
    CASE 
        WHEN Base_Salary < 70000 THEN 'Entry'
        WHEN Base_Salary < 120000 THEN 'Mid'
        ELSE 'Senior'
    END as Comp_Level,
    COUNT(*) as Employee_Count,
    MIN(Base_Salary) as Min_Salary,
    MAX(Base_Salary) as Max_Salary,
    AVG(Base_Salary) as Avg_Salary,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Base_Salary) as Median_Salary
FROM global_workforce_data
WHERE Status = 'Active'
GROUP BY Department, Comp_Level
ORDER BY Department, Avg_Salary;

-- 7. Audit Trail Simulation (System Compliance)
SELECT 
    Employee_ID,
    Hire_Date,
    CASE 
        WHEN Termination_Date IS NOT NULL THEN 'Hire -> Termination'
        ELSE 'Hire -> Active'
    END as Transaction_Trail,
    (SELECT COUNT(*) FROM global_workforce_data g2 
     WHERE g2.Manager_ID = global_workforce_data.Employee_ID) as Team_Size,
    Cost_Center
FROM global_workforce_data
WHERE Hire_Date >= date('now', '-90 days')  -- Recent transactions
ORDER BY Hire_Date DESC;
