-- queries.sql
-- Example queries demonstrating core SQL skills.

-- 1) Simple join: list employees with their department name
SELECT e.emp_id, e.first_name || ' ' || e.last_name AS full_name, d.name AS department
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

-- 2) Aggregate: average salary per department (current salary assumed as the latest in salaries table)
WITH latest_salary AS (
  SELECT s.emp_id, s.amount
  FROM salaries s
  JOIN (
    SELECT emp_id, MAX(from_date) AS max_from
    FROM salaries
    GROUP BY emp_id
  ) ms ON s.emp_id = ms.emp_id AND s.from_date = ms.max_from
)
SELECT d.name AS department, COUNT(e.emp_id) AS employee_count, ROUND(AVG(ls.amount)::numeric,2) AS avg_salary
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id
LEFT JOIN latest_salary ls ON e.emp_id = ls.emp_id
GROUP BY d.name
ORDER BY avg_salary DESC NULLS LAST;

-- 3) Window functions: top earners per department
WITH latest_salary AS (
  SELECT s.emp_id, s.amount
  FROM salaries s
  JOIN (
    SELECT emp_id, MAX(from_date) AS max_from
    FROM salaries
    GROUP BY emp_id
  ) ms ON s.emp_id = ms.emp_id AND s.from_date = ms.max_from
)
SELECT dept, emp_id, full_name, amount, rn
FROM (
  SELECT d.name AS dept, e.emp_id, e.first_name || ' ' || e.last_name AS full_name, ls.amount,
         ROW_NUMBER() OVER (PARTITION BY d.dept_id ORDER BY ls.amount DESC NULLS LAST) rn
  FROM employees e
  LEFT JOIN departments d ON e.dept_id = d.dept_id
  LEFT JOIN latest_salary ls ON e.emp_id = ls.emp_id
) t
WHERE rn <= 3
ORDER BY dept, rn;

-- 4) Recursive CTE: management chain for a given employee (change emp_id = 4 as example)
WITH RECURSIVE mgr_chain AS (
  SELECT emp_id, first_name, last_name, manager_id, 1 AS level
  FROM employees
  WHERE emp_id = 4
  UNION ALL
  SELECT e.emp_id, e.first_name, e.last_name, e.manager_id, mc.level + 1
  FROM employees e
  JOIN mgr_chain mc ON e.emp_id = mc.manager_id
)
SELECT * FROM mgr_chain;

-- 5) Project staffing: who works on which project with allocation summary
SELECT p.project_id, p.name AS project_name,
       COUNT(ep.emp_id) AS staff_count,
       SUM(ep.allocation_percent) AS total_allocation
FROM projects p
LEFT JOIN employee_project ep ON p.project_id = ep.project_id
GROUP BY p.project_id, p.name
ORDER BY staff_count DESC;

-- 6) Example of a complex reporting query: department-wise headcount and total payroll
WITH latest_salary AS (
  SELECT s.emp_id, s.amount
  FROM salaries s
  JOIN (SELECT emp_id, MAX(from_date) AS max_from FROM salaries GROUP BY emp_id) ms
    ON s.emp_id = ms.emp_id AND s.from_date = ms.max_from
)
SELECT d.name AS department,
       COUNT(e.emp_id) AS headcount,
       COALESCE(SUM(ls.amount),0) AS total_payroll,
       ROUND(CASE WHEN COUNT(e.emp_id)>0 THEN SUM(ls.amount)/COUNT(e.emp_id) ELSE 0 END,2) AS avg_payroll
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id
LEFT JOIN latest_salary ls ON e.emp_id = ls.emp_id
GROUP BY d.name
ORDER BY total_payroll DESC;
