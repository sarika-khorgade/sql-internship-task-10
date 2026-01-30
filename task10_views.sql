USE intern_training_db;

SELECT * FROM Employees1;
SELECT * FROM departments;

SELECT 
    e.emp_name,
    e.salary,
    d.department_name
FROM Employees1 e
JOIN departments d
ON e.department_id = d.department_id;

CREATE VIEW employee_department_view AS
SELECT 
    e.emp_name,
    e.salary,
    d.department_name
FROM Employees1 e
JOIN departments d
ON e.department_id = d.department_id;

SELECT * FROM employee_department_view;

SELECT * 
FROM employee_department_view
WHERE salary > 45000;

SELECT * 
FROM employee_department_view
ORDER BY salary DESC;

SELECT emp_name, salary
FROM Employees1
WHERE salary IN (SELECT salary FROM Employees1);

INSERT INTO employee_department_view (emp_name, salary, department_name)
VALUES ('Test User', 50000, 'IT');

DROP VIEW IF EXISTS employee_department_view;

CREATE VIEW employee_department_view AS
SELECT 
    e.emp_name,
    e.salary,
    d.department_name
FROM Employees1 e
JOIN departments d
ON e.department_id = d.department_id;












