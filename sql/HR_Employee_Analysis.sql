-- ============================================================
-- 1. CREATE DATABASE
-- ============================================================

CREATE DATABASE IF NOT EXISTS hr_employee_analysis;
USE hr_employee_analysis;


-- ============================================================
-- 2. CREATE EMPLOYEE TABLE
-- Import HR_Employee_Featured.csv into this table using
-- MySQL Workbench's Table Data Import Wizard.
-- ============================================================

CREATE TABLE IF NOT EXISTS employee_analysis (
    Employee_ID VARCHAR(20) PRIMARY KEY,
    Age INT,
    Gender VARCHAR(20),
    Department VARCHAR(100),
    Job_Role VARCHAR(100),
    Job_Level VARCHAR(50),
    Education_Level VARCHAR(100),
    Marital_Status VARCHAR(50),
    Salary DECIMAL(12, 2),
    Experience_Years INT,
    Overtime VARCHAR(10),
    Performance_Score DECIMAL(5, 2),
    Leaves INT,
    Attendance_Percentage DECIMAL(5, 2),
    Job_Satisfaction DECIMAL(5, 2),
    Work_Life_Balance DECIMAL(5, 2),
    Training_Hours INT,
    Projects_Handled INT,
    Promotion VARCHAR(10),
    Years_Since_Promotion INT,
    Manager_Support DECIMAL(5, 2),
    Resigned VARCHAR(10),
    Salary_Band VARCHAR(30),
    Productivity_Score DECIMAL(6, 2),
    Overtime_Risk DOUBLE,
    Satisfaction_Risk DOUBLE,
    Work_Life_Risk DOUBLE,
    Promotion_Risk DOUBLE,
    Manager_Support_Risk DOUBLE,
    Attrition_Risk_Score DOUBLE,
    Attrition_Risk_Category VARCHAR(30)
);


-- ============================================================
-- 3. CHECK THE IMPORTED DATA
-- ============================================================

SELECT COUNT(*) AS total_employees
FROM employee_analysis;

SELECT *
FROM employee_analysis
LIMIT 5;


-- ============================================================
-- 4. VISUALIZATION QUERIES
-- ============================================================

-- 4.1 DASHBOARD OVERVIEW
-- ============================================================

-- 4.1.1 Show total employees and the attrition rate.
-- Use the result for KPI cards.

SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_rate_percent
FROM employee_analysis;


-- 4.1.2 Show employee count by department.
-- Use the result for a bar chart.

SELECT
    Department,
    COUNT(*) AS employee_count
FROM employee_analysis
GROUP BY Department
ORDER BY employee_count DESC;


-- 4.1.3 Compare resignations across departments.
-- Use the result for a bar chart.

SELECT
    Department,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY Department
ORDER BY attrition_rate_percent DESC;


-- 4.1.4 Compare resignations by overtime.
-- Use the result for a column chart.

SELECT
    Overtime,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees
FROM employee_analysis
GROUP BY Overtime;


-- 4.1.5 Show average salary by salary band.
-- Use the result for a bar chart.

SELECT
    Salary_Band,
    ROUND(AVG(Salary), 2) AS average_salary
FROM employee_analysis
GROUP BY Salary_Band
ORDER BY average_salary;


-- 4.1.6 Compare satisfaction and productivity by department.
-- Use the result for a bar chart.

SELECT
    Department,
    ROUND(AVG(Job_Satisfaction), 2) AS average_satisfaction,
    ROUND(AVG(Productivity_Score), 2) AS average_productivity
FROM employee_analysis
GROUP BY Department;


-- 4.1.7 Show employee count in each attrition risk category.
-- Use the result for a bar or doughnut chart.

SELECT
    Attrition_Risk_Category,
    COUNT(*) AS employee_count
FROM employee_analysis
GROUP BY Attrition_Risk_Category
ORDER BY employee_count DESC;


-- ============================================================
-- 4.2 ATTRITION BY EMPLOYEE ATTRIBUTE
-- ============================================================

-- 4.2.1 ATTRITION BY JOB ROLE
-- Identify job roles with higher employee resignation rates.
-- ============================================================

SELECT
    Job_Role,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY Job_Role
ORDER BY attrition_rate_percent DESC;


-- ============================================================
-- 4.2.2 ATTRITION BY JOB LEVEL
-- Compare resignation rates across different job levels.
-- ============================================================

SELECT
    Job_Level,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent,
    ROUND(AVG(Salary), 2) AS average_salary
FROM employee_analysis
GROUP BY Job_Level
ORDER BY attrition_rate_percent DESC;


-- ============================================================
-- 4.2.3 ATTRITION BY EXPERIENCE
-- Analyze whether resignation rates differ by work experience.
-- ============================================================

SELECT
    CASE
        WHEN Experience_Years < 2 THEN '0-1 Years'
        WHEN Experience_Years < 5 THEN '2-4 Years'
        WHEN Experience_Years < 10 THEN '5-9 Years'
        ELSE '10+ Years'
    END AS experience_group,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY experience_group
ORDER BY
    CASE experience_group
        WHEN '0-1 Years' THEN 1
        WHEN '2-4 Years' THEN 2
        WHEN '5-9 Years' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 4.2.4 ATTRITION BY JOB SATISFACTION
-- Examine the relationship between job satisfaction
-- and employee resignations.
-- ============================================================

SELECT
    Job_Satisfaction,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;


-- ============================================================
-- 4.2.5 ATTRITION BY WORK-LIFE BALANCE
-- Identify resignation patterns across work-life balance scores.
-- ============================================================

SELECT
    Work_Life_Balance,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY Work_Life_Balance
ORDER BY Work_Life_Balance;


-- ============================================================
-- 4.2.6 ATTRITION BY MANAGER SUPPORT
-- Examine resignation patterns across manager support scores.
-- ============================================================

SELECT
    Manager_Support,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY Manager_Support
ORDER BY Manager_Support;


-- ============================================================
-- 4.2.7 ATTRITION BY PROMOTION STATUS
-- Compare resignation rates between promoted and
-- non-promoted employees.
-- ============================================================

SELECT
    Promotion,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent,
    ROUND(AVG(Years_Since_Promotion), 2) AS average_years_since_promotion
FROM employee_analysis
GROUP BY Promotion
ORDER BY attrition_rate_percent DESC;


-- ============================================================
-- 4.2.8 ATTRITION BY SALARY BAND
-- Compare resignation rates across salary categories.
-- ============================================================

SELECT
    Salary_Band,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent,
    ROUND(AVG(Salary), 2) AS average_salary
FROM employee_analysis
GROUP BY Salary_Band
ORDER BY attrition_rate_percent DESC;


-- ============================================================
-- 4.3 TRAINING, PERFORMANCE AND WORKLOAD
-- ============================================================

-- 4.3.1 TRAINING AND EMPLOYEE PERFORMANCE
-- Compare average performance across training-hour groups.
-- ============================================================

SELECT
    CASE
        WHEN Training_Hours < 10 THEN 'Below 10 Hours'
        WHEN Training_Hours < 30 THEN '10-29 Hours'
        WHEN Training_Hours < 50 THEN '30-49 Hours'
        ELSE '50+ Hours'
    END AS training_group,
    COUNT(*) AS employee_count,
    ROUND(AVG(Performance_Score), 2) AS average_performance,
    ROUND(AVG(Productivity_Score), 2) AS average_productivity
FROM employee_analysis
GROUP BY training_group
ORDER BY
    CASE training_group
        WHEN 'Below 10 Hours' THEN 1
        WHEN '10-29 Hours' THEN 2
        WHEN '30-49 Hours' THEN 3
        ELSE 4
    END;


-- ============================================================
-- 4.3.2 PRODUCTIVITY BY DEPARTMENT
-- Identify departments with higher and lower productivity.
-- ============================================================

SELECT
    Department,
    COUNT(*) AS employee_count,
    ROUND(AVG(Productivity_Score), 2) AS average_productivity,
    ROUND(AVG(Performance_Score), 2) AS average_performance,
    ROUND(AVG(Projects_Handled), 2) AS average_projects_handled
FROM employee_analysis
GROUP BY Department
ORDER BY average_productivity DESC;


-- ============================================================
-- 4.3.3 EMPLOYEE WORKLOAD ANALYSIS
-- Compare project workload and overtime across departments.
-- ============================================================

SELECT
    Department,
    COUNT(*) AS employee_count,
    ROUND(AVG(Projects_Handled), 2) AS average_projects,
    SUM(CASE WHEN Overtime = 'Yes' THEN 1 ELSE 0 END) AS overtime_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Overtime = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS overtime_percentage
FROM employee_analysis
GROUP BY Department
ORDER BY overtime_percentage DESC;


-- ============================================================
-- 4.4 ADVANCED EMPLOYEE ANALYSIS
-- ============================================================

-- 4.4.1 RISK CATEGORY VS ACTUAL ATTRITION
-- Check whether employees classified as high risk
-- have higher actual resignation rates.
-- ============================================================

SELECT
    Attrition_Risk_Category,
    COUNT(*) AS employee_count,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS actual_resignations,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS actual_attrition_rate_percent
FROM employee_analysis
GROUP BY Attrition_Risk_Category
ORDER BY actual_attrition_rate_percent DESC;


-- ============================================================
-- 4.4.2 ATTRITION RISK SCORE ANALYSIS
-- Compare average calculated risk scores by actual
-- resignation status.
-- ============================================================

SELECT
    Resigned,
    COUNT(*) AS employee_count,
    ROUND(AVG(Attrition_Risk_Score), 2) AS average_risk_score,
    ROUND(MIN(Attrition_Risk_Score), 2) AS minimum_risk_score,
    ROUND(MAX(Attrition_Risk_Score), 2) AS maximum_risk_score
FROM employee_analysis
GROUP BY Resigned
ORDER BY average_risk_score DESC;


-- ============================================================
-- 4.4.3 HIGH-RISK EMPLOYEE IDENTIFICATION
-- Identify employees classified in the high-risk category.
-- ============================================================

SELECT
    Employee_ID,
    Department,
    Job_Role,
    Salary,
    Job_Satisfaction,
    Work_Life_Balance,
    Manager_Support,
    Attrition_Risk_Score,
    Attrition_Risk_Category
FROM employee_analysis
WHERE Attrition_Risk_Category = 'High'
ORDER BY Attrition_Risk_Score DESC;


-- ============================================================
-- 4.4.4 HIGH PERFORMANCE AND LOW PRODUCTIVITY
-- Identify employees with relatively high performance
-- but comparatively low productivity.
-- ============================================================

SELECT
    Employee_ID,
    Department,
    Job_Role,
    Performance_Score,
    Productivity_Score,
    Projects_Handled,
    Training_Hours
FROM employee_analysis
WHERE Performance_Score >= 4
AND Productivity_Score < (
    SELECT AVG(Productivity_Score)
    FROM employee_analysis
)
ORDER BY Performance_Score DESC;


-- ============================================================
-- 4.4.5 DEPARTMENT-WISE SALARY AND ATTRITION
-- Compare average salary and resignation rates by department.
-- ============================================================

SELECT
    Department,
    COUNT(*) AS employee_count,
    ROUND(AVG(Salary), 2) AS average_salary,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS attrition_rate_percent
FROM employee_analysis
GROUP BY Department
ORDER BY attrition_rate_percent DESC;


-- ============================================================
-- 4.4.6 TOP 10 EMPLOYEES BY PRODUCTIVITY
-- Identify employees with the highest productivity scores.
-- ============================================================

SELECT
    Employee_ID,
    Department,
    Job_Role,
    Job_Level,
    Productivity_Score,
    Performance_Score,
    Projects_Handled
FROM employee_analysis
ORDER BY Productivity_Score DESC
LIMIT 10;


-- ============================================================
-- 4.4.7 DEPARTMENT-WISE ATTRITION RISK DISTRIBUTION
-- Compare high, medium and low risk employees by department.
-- ============================================================

SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition_Risk_Category = 'High' THEN 1 ELSE 0 END)
        AS high_risk_employees,
    SUM(CASE WHEN Attrition_Risk_Category = 'Medium' THEN 1 ELSE 0 END)
        AS medium_risk_employees,
    SUM(CASE WHEN Attrition_Risk_Category = 'Low' THEN 1 ELSE 0 END)
        AS low_risk_employees
FROM employee_analysis
GROUP BY Department
ORDER BY high_risk_employees DESC;


-- ============================================================
-- 4.5 WORKFORCE DEMOGRAPHICS
-- ============================================================

-- 4.5.1 EMPLOYEE DISTRIBUTION BY AGE GROUP
-- Analyze the age composition of the workforce.
-- ============================================================

SELECT
    CASE
        WHEN Age < 25 THEN 'Below 25'
        WHEN Age < 35 THEN '25-34'
        WHEN Age < 45 THEN '35-44'
        WHEN Age < 55 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS employee_count,
    ROUND(AVG(Salary), 2) AS average_salary,
    ROUND(AVG(Experience_Years), 2) AS average_experience
FROM employee_analysis
GROUP BY age_group
ORDER BY
    CASE age_group
        WHEN 'Below 25' THEN 1
        WHEN '25-34' THEN 2
        WHEN '35-44' THEN 3
        WHEN '45-54' THEN 4
        ELSE 5
    END;


-- ============================================================
-- 4.6 FINAL ATTRITION SUMMARY
-- ============================================================

-- 4.6.1 FINAL ATTRITION SUMMARY BY RISK CATEGORY
-- Summarize predicted risk categories alongside actual outcomes.
-- ============================================================

SELECT
    Attrition_Risk_Category,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END) AS resigned_employees,
    SUM(CASE WHEN Resigned = 'No' THEN 1 ELSE 0 END) AS active_employees,
    ROUND(
        100.0 * SUM(CASE WHEN Resigned = 'Yes' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS actual_attrition_rate_percent,
    ROUND(AVG(Attrition_Risk_Score), 2) AS average_risk_score
FROM employee_analysis
GROUP BY Attrition_Risk_Category
ORDER BY average_risk_score DESC;

