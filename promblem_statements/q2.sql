--Find the top 3 highest-paid employees in each department.
SELECT * EXCEPT (rnk)
FROM 
(SELECT e.*, d.dept_name, dense_rank() over(partition by d.dept_name order by e.salary desc) as rnk
FROM employees e inner join departments d ON e.dept_id = d.dept_id) sal_with_dept
WHERE rnk <=3