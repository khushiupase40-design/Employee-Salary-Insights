USE sql_1;
SELECT * FROM text_file LIMIT 5;

SELECT DISTINCT Employee, Department, Salary, Age FROM text_file;

SELECT a.Employee AS E1, b.Employee AS E2, a.Department FROM text_file a JOIN text_file b ON a.Department = b.Department AND a.Employee
 < b.Employee;
 SELECT Department, AVG(Salary) AS avg_sal FROM text_file GROUP BY Department HAVING AVG(Salary) > 50000;
 
 DROP VIEW IF EXISTS employee_public;
 SELECT Department, COUNT(*) AS total_emp, MAX(Salary) AS max_sal FROM text_file GROUP BY Department;
 
 
WITH dept_avg AS
(
    SELECT
        Department,
        AVG(Salary) AS avg_sal
    FROM text_file
    WHERE Salary IS NOT NULL
    GROUP BY Department
)
SELECT
    Department,
    ROUND(avg_sal, 2) AS avg_sal
FROM dept_avg
WHERE avg_sal > 50000;

 
 DROP PROCEDURE IF EXISTS GetHighEarners;
DELIMITER //
CREATE PROCEDURE GetHighEarners(IN min_sal INT)
BEGIN
  SELECT Employee, Department, Salary 
  FROM text_file 
  WHERE Salary > min_sal 
  ORDER BY Salary DESC;
END //
DELIMITER ;
CALL GetHighEarners(60000);
 

SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(Salary) AS Department_Salary_Expense,
    ROUND(
        SUM(Salary) * 100.0 /
        (SELECT SUM(Salary) FROM text_file),
        2
    ) AS Salary_Contribution_Percentage
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Department
ORDER BY Salary_Contribution_Percentage DESC;


SELECT DISTINCT Department
FROM text_file;

SELECT
    Employee,
    Department,
    Salary,
    NTILE(4) OVER (
        ORDER BY Salary DESC
    ) AS Salary_Group
FROM text_file;

SELECT
    Employee,
    Department,
    Salary
FROM text_file
WHERE Salary IS NULL;

SELECT
    Employee,
    Department,
    Salary,
    DENSE_RANK() OVER (
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS Salary_Rank
FROM text_file
WHERE Salary IS NOT NULL
  AND Department IS NOT NULL;

SELECT
    Employee,
    Department,
    Salary
FROM text_file
WHERE Salary IS NULL
   OR Salary = '';
   
   SELECT
    Department,
    ROUND(AVG(Salary), 2) AS Average_Salary
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Department;

SELECT Employee, Department, Salary
FROM text_file
WHERE Salary IS NOT NULL;

SELECT Department, COUNT(*) AS Total_Employees
FROM text_file
GROUP BY Department;

SELECT Department, MAX(Salary) AS Highest_Salary
FROM text_file
GROUP BY Department;

SELECT Department, MIN(Salary) AS Lowest_Salary
FROM text_file
GROUP BY Department;

SELECT Employee, Department, Salary
FROM text_file
WHERE Salary IS NOT NULL
ORDER BY Salary DESC
LIMIT 5;

SELECT ROUND(AVG(Salary), 2) AS Company_Avg_Salary
FROM text_file
WHERE Salary IS NOT NULL;

SELECT Department, ROUND(AVG(Salary),2) AS Dept_Avg
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Department;

SELECT
    Department,
    ROUND(AVG(Salary), 2) AS Department_Avg,
    (SELECT ROUND(AVG(Salary), 2)
     FROM text_file
     WHERE Salary IS NOT NULL AND Salary <> '') AS Company_Avg
FROM text_file
WHERE Salary IS NOT NULL
AND Salary <> ''
GROUP BY Department;

SELECT Department, AVG(Salary)
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Department;

SELECT Department, COUNT(*) AS Total_Employees
FROM text_file
GROUP BY Department
ORDER BY Total_Employees DESC;

SELECT Department, COUNT(*) AS High_Salary_Employees
FROM text_file
WHERE Salary > 50000
GROUP BY Department;

SELECT Employee, Department, Salary
FROM text_file
WHERE Salary < 30000;

SELECT Department, SUM(Salary) AS Total_Salary
FROM text_file
GROUP BY Department
ORDER BY Total_Salary DESC;

SELECT Employee, Experience, Salary
FROM text_file
WHERE Salary IS NOT NULL
AND Experience IS NOT NULL
ORDER BY Experience DESC;

SELECT Employee, Salary,
CASE
    WHEN Salary < 30000 THEN 'Low'
    WHEN Salary BETWEEN 30000 AND 50000 THEN 'Medium'
    WHEN Salary > 50000 THEN 'High'
    ELSE 'Not Available'
END AS Salary_Category
FROM text_file;

SELECT Employee, Experience,
CASE
    WHEN Experience < 2 THEN 'Beginner'
    WHEN Experience BETWEEN 2 AND 5 THEN 'Intermediate'
    WHEN Experience > 5 THEN 'Experienced'
    ELSE 'Not Available'
END AS Experience_Category
FROM text_file;

SELECT Employee, Age,
CASE
    WHEN Age < 25 THEN 'Young'
    WHEN Age BETWEEN 25 AND 35 THEN 'Adult'
    WHEN Age > 35 THEN 'Senior'
    ELSE 'Not Available'
END AS Age_Group
FROM text_file;

SELECT Employee, Department, Salary
FROM text_file t
WHERE Salary > (
    SELECT AVG(Salary)
    FROM text_file
    WHERE Department = t.Department
);

SELECT Employee, Salary,
ROUND(
    Salary * 100.0 /
    (SELECT SUM(Salary) FROM text_file),
    2
) AS Salary_Percentage
FROM text_file
WHERE Salary IS NOT NULL;
    
SELECT Employee, Salary,
SUM(Salary) OVER (
    ORDER BY Salary
    ROWS BETWEEN UNBOUNDED PRECEDING
    AND CURRENT ROW
) AS Running_Total
FROM text_file
WHERE Salary IS NOT NULL;

SELECT Employee, Salary,
NTILE(4) OVER (
    ORDER BY Salary DESC
) AS Salary_Quartile
FROM text_file
WHERE Salary IS NOT NULL;

SELECT Employee, Department, Experience,
DENSE_RANK() OVER (
    PARTITION BY Department
    ORDER BY Experience DESC
) AS Experience_Rank
FROM text_file
WHERE Experience IS NOT NULL;

SELECT Employee, Department, Experience
FROM text_file
WHERE Experience > (
    SELECT AVG(Experience)
    FROM text_file
);

SELECT Salary, COUNT(*) AS Employee_Count
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Salary
HAVING COUNT(*) > 1;

SELECT Department,
ROUND(STDDEV_POP(Salary), 2)
AS Salary_Deviation
FROM text_file
GROUP BY Department;

SELECT
    CASE
        WHEN Age < 25 THEN 'Below 25'
        WHEN Age BETWEEN 25 AND 35 THEN '25-35'
        ELSE 'Above 35'
    END AS Age_Group,
    AVG(Salary) AS Average_Salary
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Age_Group;

SELECT Department,
SUM(CASE WHEN Salary < 30000 THEN 1 ELSE 0 END) AS Low_Count,
SUM(CASE WHEN Salary BETWEEN 30000 AND 50000 THEN 1 ELSE 0 END) AS Medium_Count,
SUM(CASE WHEN Salary > 50000 THEN 1 ELSE 0 END) AS High_Count
FROM text_file
GROUP BY Department;

SELECT Employee, Salary, Experience,
ROUND(Salary / NULLIF(Experience, 0), 2)
AS Salary_Per_Experience_Year
FROM text_file
WHERE Salary IS NOT NULL
AND Experience IS NOT NULL;

SELECT
    Department,
    COUNT(*) AS Total_Employees
FROM text_file
GROUP BY Department;

SELECT
    Department,
    MAX(Experience) AS Highest_Experience
FROM text_file
GROUP BY Department;

SELECT
    Age,
    COUNT(*) AS Employee_Count
FROM text_file
GROUP BY Age
HAVING COUNT(*) > 1;

SELECT
    Department,
    MAX(Salary) - MIN(Salary) AS Salary_Range
FROM text_file
WHERE Salary IS NOT NULL
GROUP BY Department;

SELECT
    Employee,
    Department,
    Salary,
    ROUND(
        Salary - (
            SELECT AVG(t2.Salary)
            FROM text_file t2
            WHERE t2.Department = t1.Department
        ), 2
    ) AS Difference_From_Average
FROM text_file t1
WHERE Salary IS NOT NULL;

SELECT
    Salary,
    COUNT(*) AS Employee_Count
FROM employee
GROUP BY Salary
HAVING COUNT(*) > 1
ORDER BY Employee_Count DESC;

SELECT
    Employee,
    Department,
    Salary,
    CASE
        WHEN Salary < 30000 THEN 'Low Salary'
        WHEN Salary <= 50000 THEN 'Medium Salary'
        ELSE 'High Salary'
    END AS Salary_Category
FROM text_file
WHERE Salary IS NOT NULL
ORDER BY Salary DESC;


