--  Transaction and roll back

-- update table 1 reduce 500 from a column : done
-- update table 2 increse 500 to a column : done
-- Commit changes
-- save point transaction-complete
-- create a log in another table
commit
rollback to transaction-complete

ALTER TABLE employe
ADD CONSTRAINT pk_emp PRIMARY KEY (empid);


COMMIT;

-- Rollback changes  
ROLLBACK;

-- Savepoint
SAVEPOINT update_done;
ROLLBACK TO update_done;
SET SQL_SAFE_UPDATES = 0;
describe employe;


-- &&&&&7    TCL
START TRANSACTION;
UPDATE employe 
SET salary = 4000 
WHERE empid = 1;
savepoint step1;

select * from employe;
SET autocommit = 0;
START TRANSACTION;
UPDATE employe SET salary = 4000 WHERE empid = 1;
SAVEPOINT step1;
UPDATE employe SET salary = 5000 WHERE empid = 2;
SAVEPOINT step2;
UPDATE employe SET salary = 6000 WHERE empid = 3;
SAVEPOINT step3;
ROLLBACK TO step2;
commit;
-- this correct query issue  i dont know

 
-- UPPER, LOWER, INITCAP (INITCAP not in MySQL)
select* from employe;
SELECT UPPER(name), LOWER(email) FROM employe;
-- CONCAT (MySQL)
SELECT CONCAT(name,'.abc.com') AS user_name FROM employe;
-- SUBSTRING (MySQL)
SELECT SUBSTRING(email, 1, 4) FROM employe;
-- LENGTH
SELECT name, LENGTH(name) AS name_length FROM employe;


-- Number Functions
-- ROUND
SELECT ROUND(13.42398, 2) AS rounded FROM employees;

12.34 trunctate 2
-- TRUNCATE (MySQL)
SELECT TRUNCATE(100.23567, 3) AS truncated ;

-- MOD (remainder after division)
SELECT MOD(10, 3); -- Returns 1
-- Date Functions



-- Current date
SELECT CURDATE();
select now();
-- Date arithmetic
-- 17-03-2026 , 01-03-2026
 
SELECT  DATEDIFF(CURDATE(), '2024-01-01')/365 AS days 
-- in a library suppose 5 rupees of fine per day, 
-- find the amount a user needs to pay 
-- if the last day of return was 07-03-2026

FROM employees;
-- 17-03-2026 27
-- DATE_ADD
SELECT  DATE_ADD(curdate(), INTERVAL 27 day) AS anniversary 
SELECT  DATE_ADD(curdate(), INTERVAL 1 month) AS anniversary 
SELECT  DATE_ADD(curdate(), INTERVAL 1 year) AS anniversary 
SELECT  DATE_ADD(curdate(), INTERVAL 1 week) AS anniversary 
FROM employees;


select * from employee;
select empId, name, department from employee;
describe employee;
-- add a new column
ALTER TABLE employee ADD bonus DECIMAL(8,2);

-- Modify column
ALTER TABLE employee MODIFY email VARCHAR(300);

-- Drop column
ALTER TABLE employee DROP COLUMN bonus;

-- Add constraint
ALTER TABLE employee ADD CONSTRAINT salary 
  CHECK (salary > 0);

-- role based access
-- Create user
CREATE USER 'amal'@'localhost' IDENTIFIED BY '12345';

-- Grant privileges
GRANT SELECT, INSERT ON sql9am.* TO 'amal'@'localhost';

-- Create role (MySQL 8.0+)
CREATE ROLE 'app_developer';
GRANT select,insert,update ON sql9am.* TO 'app_developer';

-- Grant role to user
GRANT 'app_developer' TO 'amal'@'localhost';

-- Revoke privileges
REVOKE INSERT ON sql9am.* FROM 'amal'@'localhost';
REVOKE INSERT ON sql9am.* FROM 'app_developer';
-- Change password
ALTER USER 'amal'@'localhost' IDENTIFIED BY 'amal2026';

select * from emp2025;
call GetEmployees();

DELIMITER //

CREATE PROCEDURE GetEmployees()
BEGIN
  select empId, name, department from employee;
END //

DELIMITER ;



DELIMITER //
call AddEmployee2025('amal','sales');

CREATE PROCEDURE AddEmployee2025(IN name varchar(255), IN department varchar(255)
BEGIN
  insert into employee2025 (name,department) values (name,department);
END //

DELIMITER ;



-- Call the procedure
CALL GetEmployees();

DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_id INT)
BEGIN
    SELECT employee_id, first_name, last_name, salary
    FROM employees
    WHERE department_id = dept_id
    ORDER BY last_name;
END //

DELIMITER ;


DELIMITER //

CREATE PROCEDURE GetEmployeesByDepartment(IN dept_id INT)
BEGIN
    SELECT employee_id, first_name, last_name, salary
    FROM employees
    WHERE department_id = dept_id
    ORDER BY last_name;
END //

DELIMITER ;

-- Call with parameter
CALL GetEmployeesByDepartment(60);


studentId    name   subject1   subject2    teacherid
1           'raju'     1          2           1

teacher id   name
1           'amal' 


subId name
1     sql
2     python  