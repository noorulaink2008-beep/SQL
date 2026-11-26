SELECT job_id AS "Job",
       SUM(DECODE(department_id, 20, salary)) AS "Dept 20",
       SUM(DECODE(department_id, 50, salary)) AS "Dept 50",
       SUM(DECODE(department_id, 80, salary)) AS "Dept 80",
       SUM(DECODE(department_id, 90, salary)) AS "Dept 90",
       SUM(salary) AS "Total"
FROM employees
WHERE department_id IN (20, 50, 80, 90)
GROUP BY job_id;