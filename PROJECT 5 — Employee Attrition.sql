use sales_db;
CREATE TABLE employee_attrition (
    Employee_ID VARCHAR(10),
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Job_Role VARCHAR(50),
    Experience_Years INT,
    Monthly_Salary INT,
    Performance_Rating INT,
    Attrition VARCHAR(5)
);INSERT INTO employee_attrition VALUES
('E001',25,'Male','IT','Software Engineer',2,35000,3,'Yes'),
('E002',32,'Female','HR','HR Executive',6,42000,4,'No'),
('E003',28,'Male','Finance','Accountant',4,40000,3,'Yes'),
('E004',45,'Male','IT','Project Manager',18,95000,4,'No'),
('E005',35,'Female','Sales','Sales Executive',8,50000,2,'Yes'),
('E006',29,'Male','IT','Software Engineer',5,55000,3,'No'),
('E007',41,'Female','Finance','Finance Manager',15,85000,4,'No'),
('E008',26,'Male','Sales','Sales Executive',3,30000,2,'Yes'),
('E009',38,'Male','HR','HR Manager',12,70000,4,'No'),
('E010',31,'Female','IT','Data Analyst',6,60000,3,'No');
select * from employee_attrition;

SELECT COUNT(Employee_ID) AS Total_Employees
FROM employee_attrition;

SELECT COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition = 'Yes';

SELECT Department, COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY Attrition_Count DESC;

SELECT Job_Role, COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY Job_Role
ORDER BY Attrition_Count DESC;

SELECT AVG(Monthly_Salary) AS Avg_Salary
FROM employee_attrition
WHERE Attrition = 'Yes';

SELECT AVG(Experience_Years) AS Avg_Experience
FROM employee_attrition
WHERE Attrition = 'Yes';

SELECT Gender, COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY Gender;


-- Statistices Functions 
-- count 
SELECT COUNT(*) AS Total_Employees
FROM employee_attrition;
SELECT COUNT(*) AS Attrition_Count
FROM employee_attrition
WHERE Attrition = 'Yes';

-- Average 
SELECT AVG(Monthly_Salary) AS Avg_Salary
FROM employee_attrition
WHERE Attrition = 'Yes';
SELECT AVG(Experience_Years) AS Avg_Experience
FROM employee_attrition
WHERE Attrition = 'Yes';

-- Minimum 
SELECT MIN(Monthly_Salary) AS Min_Salary
FROM employee_attrition
WHERE Attrition = 'Yes';
SELECT MIN(Experience_Years) AS Min_Experience
FROM employee_attrition
WHERE Attrition = 'Yes';

-- maximum 
SELECT MIN(Monthly_Salary) AS Min_Salary
FROM employee_attrition
WHERE Attrition = 'Yes';
SELECT MAX(Experience_Years) AS Max_Experience
FROM employee_attrition
WHERE Attrition = 'Yes';

-- STANDARD DEVIATION  
SELECT STDDEV(Monthly_Salary) AS Salary_StdDev
FROM employee_attrition;

-- VARIANCE
SELECT VARIANCE(Monthly_Salary) AS Salary_Variance
FROM employee_attrition;

-- GROUP STATISTICS
SELECT Department,
       COUNT(*) AS Employees,
       AVG(Monthly_Salary) AS Avg_Salary
FROM employee_attrition
GROUP BY Department;
