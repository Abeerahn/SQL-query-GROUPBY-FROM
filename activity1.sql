--Create the DEPARTMENT table if it does not exist--
CREATE TABLE IF NOT EXISTS DEPARTMENT1 (
EMPLOYEE_ID TEXT,
NAME TEXT,
DEPARTMENT_ID TEXT,
MANAGER_ID TEXT,
SALARY REAL
);
--Insert sample data into the department table
INSERT INTO DEPARTMENT1 (EMPLOYEE_ID, NAME,DEPARTMENT_ID,MANAGER_ID, SALARY)VALUES
('100', 'TIGER', '90','100', 24000),
('102', 'LION', '90','100', 26900),
('103', 'STEVE', '50','103', 39000),
('104', 'PARROT', '60','102', 96000),
('105', 'DOG', '60','102', 2000),
('1973', 'CAT', '90','100', 28000);
SELECT * FROM DEPARTMENT1;
--Query to count the number of employees in each department
SELECT department_id AS "Department code",
COUNT(*) AS "No of Employees"
FROM DEPARTMENT1
GROUP BY department_id;
--Query to sum the salary of each department
SELECT department_id, SUM(salary)
FROM DEPARTMENT1
GROUP BY department_id;
--Query to count the number of employees and sum the salary in each department
SELECT department_id AS "Department Code",
COUNT(*) AS "No of Employees",
SUM(salary) AS "Total Salary "
FROM DEPARTMENT1
GROUP BY department_id;
--Query to sum the salary of employees with a specific manager 
SELECT department_id AS "Department Code",
SUM(salary) AS "Total Salary"
FROM DEPARTMENT1 
WHERE MANAGER_ID = '103'
GROUP BY department_id;
--Query to find department with more then 2 employees
SELECT department_id, COUNT(*) AS "No of Employees"
FROM DEPARTMENT1
GROUP BY department_id
HAVING COUNT(*) > 2;
SELECT * FROM DEPARTMENT1
--Select all records from the DEPARTMENT table where the name does not start with 'D'
SELECT*
FROM DEPARTMENT1
WHERE NAME NOT LIKE 'D%';