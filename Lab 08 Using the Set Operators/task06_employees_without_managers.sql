SELECT employee_id, last_name
FROM employees
MINUS
SELECT employee_id, last_name
FROM employees
WHERE manager_id IS NOT NULL;