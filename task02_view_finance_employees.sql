CREATE OR REPLACE VIEW finance_employees_v AS
SELECT e.*
FROM employees e
JOIN departments d
  ON e.department_id = d.department_id
WHERE UPPER(d.department_name) = 'FINANCE';