SELECT e.first_name || ' ' || e.last_name AS employee_name,
       d.department_name,
       m.first_name || ' ' || m.last_name AS manager_name,
       l.city
FROM employees e
LEFT OUTER JOIN departments d ON e.department_id = d.department_id
LEFT OUTER JOIN employees m ON e.manager_id = m.employee_id
LEFT OUTER JOIN locations l ON d.location_id = l.location_id;