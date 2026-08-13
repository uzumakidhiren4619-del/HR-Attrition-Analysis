/* ============================================================
   HR EMPLOYEE ATTRITION ANALYSIS - SQL QUERIES
   Dataset: hr_employee_data.csv (imported as table "Employees")
   ============================================================ */

-- 1. Create Table Structure
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Age INT,
    Gender NVARCHAR(10),
    MaritalStatus NVARCHAR(20),
    Department NVARCHAR(50),
    JobRole NVARCHAR(50),
    Education INT,
    EducationField NVARCHAR(50),
    BusinessTravel NVARCHAR(30),
    DistanceFromHome INT,
    YearsAtCompany INT,
    TotalWorkingYears INT,
    MonthlyIncome DECIMAL(10,2),
    JobSatisfaction INT,
    EnvironmentSatisfaction INT,
    WorkLifeBalance INT,
    PerformanceRating INT,
    OverTime NVARCHAR(5),
    NumCompaniesWorked INT,
    YearsSinceLastPromotion INT,
    TrainingTimesLastYear INT,
    Attrition NVARCHAR(5)
);

-- ============================================================
-- 2. Overall Attrition Rate
-- ============================================================
SELECT 
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees;

-- ============================================================
-- 3. Attrition Rate by Department
-- ============================================================
SELECT 
    Department,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees
GROUP BY Department
ORDER BY AttritionRatePercent DESC;

-- ============================================================
-- 4. Attrition Rate by Job Role
-- ============================================================
SELECT 
    JobRole,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees
GROUP BY JobRole
ORDER BY AttritionRatePercent DESC;

-- ============================================================
-- 5. Attrition by Overtime Status
-- ============================================================
SELECT 
    OverTime,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees
GROUP BY OverTime;

-- ============================================================
-- 6. Average Job Satisfaction: Stayed vs Left
-- ============================================================
SELECT 
    Attrition,
    ROUND(AVG(JobSatisfaction), 2) AS AvgJobSatisfaction,
    ROUND(AVG(EnvironmentSatisfaction), 2) AS AvgEnvSatisfaction,
    ROUND(AVG(WorkLifeBalance), 2) AS AvgWorkLifeBalance
FROM Employees
GROUP BY Attrition;

-- ============================================================
-- 7. Attrition by Tenure Bracket
-- ============================================================
SELECT 
    CASE 
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany <= 5 THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END AS TenureBracket,
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS EmployeesLeft,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees
GROUP BY 
    CASE 
        WHEN YearsAtCompany <= 2 THEN '0-2 Years'
        WHEN YearsAtCompany <= 5 THEN '3-5 Years'
        WHEN YearsAtCompany <= 10 THEN '6-10 Years'
        ELSE '10+ Years'
    END
ORDER BY AttritionRatePercent DESC;

-- ============================================================
-- 8. Average Monthly Income: Stayed vs Left
-- ============================================================
SELECT 
    Attrition,
    COUNT(*) AS EmployeeCount,
    ROUND(AVG(MonthlyIncome), 2) AS AvgMonthlyIncome
FROM Employees
GROUP BY Attrition;

-- ============================================================
-- 9. Attrition by Distance From Home (Bracketed)
-- ============================================================
SELECT 
    CASE 
        WHEN DistanceFromHome <= 5 THEN 'Near (0-5 km)'
        WHEN DistanceFromHome <= 15 THEN 'Moderate (6-15 km)'
        ELSE 'Far (16+ km)'
    END AS DistanceBracket,
    COUNT(*) AS TotalEmployees,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees
GROUP BY 
    CASE 
        WHEN DistanceFromHome <= 5 THEN 'Near (0-5 km)'
        WHEN DistanceFromHome <= 15 THEN 'Moderate (6-15 km)'
        ELSE 'Far (16+ km)'
    END
ORDER BY AttritionRatePercent DESC;

-- ============================================================
-- 10. Years Since Last Promotion vs Attrition
-- ============================================================
SELECT 
    Attrition,
    ROUND(AVG(YearsSinceLastPromotion), 2) AS AvgYearsSincePromotion,
    ROUND(AVG(TrainingTimesLastYear), 2) AS AvgTrainingSessions
FROM Employees
GROUP BY Attrition;

-- ============================================================
-- 11. Gender-wise Attrition Comparison
-- ============================================================
SELECT 
    Gender,
    COUNT(*) AS TotalEmployees,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS AttritionRatePercent
FROM Employees
GROUP BY Gender;

-- ============================================================
-- 12. High-Risk Employee Segment (Multiple Risk Factors)
-- ============================================================
SELECT 
    EmployeeID, Department, JobRole, MonthlyIncome, 
    JobSatisfaction, WorkLifeBalance, OverTime, YearsAtCompany
FROM Employees
WHERE JobSatisfaction <= 2 
  AND WorkLifeBalance <= 2 
  AND OverTime = 'Yes'
  AND Attrition = 'No'
ORDER BY YearsAtCompany ASC;
