SELECT j.job_title,
       d.department_name,
       e.first_name || ' ' || e.last_name AS employee_name,
       e.hire_date AS joining_date
FROM employees e
JOIN jobs j ON e.job_id = j.job_id
LEFT OUTER JOIN departments d ON e.department_id = d.department_id
WHERE EXTRACT(YEAR FROM e.hire_date) = 2001;