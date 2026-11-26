SELECT employee_id,last_name, salary, department_id, && manager_id
FROM employees
WHERE manager_id = &manager_id
ORDER BY &sort_column;