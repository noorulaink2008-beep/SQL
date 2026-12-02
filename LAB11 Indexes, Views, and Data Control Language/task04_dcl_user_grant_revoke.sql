
CREATE USER lab11_test_user IDENTIFIED BY StrongPass123;
GRANT CREATE SESSION TO lab11_test_user;

GRANT SELECT, DELETE ON employees TO lab11_test_user;


SELECT employee_id, first_name, last_name, salary
FROM hr.employees
WHERE ROWNUM <= 5;

REVOKE ALL ON employees FROM lab11_test_user;

SELECT employee_id, first_name, last_name, salary
FROM hr.employees
WHERE ROWNUM <= 5;