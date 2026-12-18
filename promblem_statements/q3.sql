-- Problem statement
-- Write a SQL query to find employees who satisfy all three conditions:
-- - Their salary is among the top 3 distinct salaries in their respective department.
-- - Their salary is greater than the average salary of their department.
-- - They earn more than their immediate manager.
-- Exclude employees who do not have an assigned department or manager.

WITH salary_with_dept_and_manager AS

(
  SELECT e.*, d.dept_name, e2.emp_name as manager_name, e2.salary as manager_salary
  FROM employees e inner join departments d ON e.dept_id = d.dept_id
  LEFT JOIN employees e2 on e.manager_id = e2.emp_id
),

top_3_distinct_sal_dept AS

(
  SELECT *, DENSE_RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) as sal_rank
  FROM salary_with_dept_and_manager
),

dept_avg_sal AS
(
  SELECT *, AVG(salary) OVER(PARTITION BY dept_id) AS dept_avg_salary
  FROM top_3_distinct_sal_dept
)

select 
    emp_id,
    emp_name,
    dept_id,
    salary,
    ROUND(dept_avg_salary, 2) AS dept_avg_salary,
    manager_salary,
    sal_rank AS salary_rank
from dept_avg_sal
WHERE sal_rank <= 3
AND salary > manager_salary
AND salary > dept_avg_salary
ORDER BY dept_id, sal_rank;