--Q1 Find the second-highest salary from the Employees table.

--Second highest salary

SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;