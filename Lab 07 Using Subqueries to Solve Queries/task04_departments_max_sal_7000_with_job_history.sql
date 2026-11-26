SELECT *
FROM departments
WHERE department_id IN (
    SELECT DISTINCT department_id
    FROM employees
    WHERE department_id IS NOT NULL
      AND employee_id IN (SELECT DISTINCT employee_id FROM job_history)
    GROUP BY department_id
    HAVING MAX(salary) >= 7000
);