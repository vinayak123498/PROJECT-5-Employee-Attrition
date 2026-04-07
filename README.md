PROJECT 5 — README
 Employee Attrition Analysis (HR Analytics)

 Overview
This project focuses on analyzing employee attrition to understand why employees leave and identify patterns in workforce behavior.

 Dataset
File: employee_attrition.csv

Columns:
Employee_ID
Age
Gender
Department
Job_Role
Experience_Years
Monthly_Salary
Performance_Rating
Attrition

 Tools & Technologies:
SQL
Excel
Python
Power BI / Tableau

Key Analysis Performed:

 Attrition Metrics:
Total Employees
Attrition Count
Attrition Percentage

 Department Analysis:
Attrition by department
Attrition by job role

Employee Insights:
Salary vs attrition
Experience vs attrition

 SQL Example:
SELECT Department, COUNT(*)
FROM employee_attrition
WHERE Attrition = 'Yes'
GROUP BY Department;

 Python Example:
df[df["Attrition"]=="Yes"]["Monthly_Salary"].mean()

 Key Insights:
Sales department shows highest attrition
Employees with lower experience tend to leave more
Salary differences impact retention

 Conclusion:
This project helps HR teams identify key reasons for employee attrition and supports better retention strategies.
