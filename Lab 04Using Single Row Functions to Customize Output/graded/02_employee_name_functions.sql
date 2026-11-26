SELECT INITCAP(last_name) AS "Last Name",
       LENGTH(last_name) AS "Name Length"
FROM employees
WHERE UPPER(SUBSTR(last_name, 1, 1)) IN ('J', 'A', 'M')
ORDER BY last_name;

SELECT INITCAP(last_name) AS "Last Name",
       LENGTH(last_name) AS "Name Length"
FROM employees
WHERE UPPER(SUBSTR(last_name, 1, 1)) = UPPER('&letter')
ORDER BY last_name;