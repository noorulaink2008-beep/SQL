SELECT e.employee_id, e.first_name, e.last_name, d.department_name, r.region_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
JOIN countries c ON l.country_id = c.country_id
JOIN regions r ON c.region_id = r.region_id
WHERE d.department_name = 'Sales'
  AND r.region_name = 'Africa';