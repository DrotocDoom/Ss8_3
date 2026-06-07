CREATE TABLE employees (
                           emp_id SERIAL PRIMARY KEY,
                           emp_name VARCHAR(100),
                           job_level INT,
                           salary NUMERIC
);

INSERT INTO employees (emp_name, job_level, salary) VALUES
('Alice', 1, 50000),
('Bob', 2, 60000),
('Charlie', 3, 70000),
('David', 4, 80000),
('Eve', 5, 90000);

CREATE PROCEDURE adjust_salary(IN p_emp_id INT, OUT p_new_salary NUMERIC)
LANGUAGE plpgsql
AS $$
DECLARE
    v_job_level INT;
BEGIN
    SELECT job_level INTO v_job_level FROM employees WHERE emp_id = p_emp_id;
    IF v_job_level = 1 THEN
        UPDATE employees SET salary = salary * 1.05 WHERE emp_id = p_emp_id;
    ELSIF v_job_level = 2 THEN
        UPDATE employees SET salary = salary * 1.10 WHERE emp_id = p_emp_id;
    ELSE
        UPDATE employees SET salary = salary * 1.15 WHERE emp_id = p_emp_id;
    END IF;
    SELECT salary INTO p_new_salary FROM employees WHERE emp_id = p_emp_id;
END;
$$;

DO
$$
DECLARE
    v_new_salary NUMERIC;
BEGIN
    CALL adjust_salary(3, v_new_salary);
    RAISE NOTICE 'New salary for employee 2: %', v_new_salary;
END;
$$;