-- sample_data.sql
-- Populate sample data for the Cognizant SQL demo project

-- Departments
INSERT INTO departments (name, location) VALUES
('Engineering', 'Pune'),
('Sales', 'Mumbai'),
('HR', 'Bangalore'),
('Finance', 'Delhi');

-- Employees
INSERT INTO employees (first_name, last_name, email, manager_id, dept_id, hire_date, job_title) VALUES
('Amit', 'Kumar', 'amit.kumar@example.com', NULL, 1, '2018-06-12', 'VP Engineering'),
('Priya', 'Shah', 'priya.shah@example.com', 1, 1, '2019-02-20', 'Senior Engineer'),
('Rohit', 'Patel', 'rohit.patel@example.com', 1, 1, '2020-07-15', 'Engineer'),
('Sneha', 'Nair', 'sneha.nair@example.com', 2, 1, '2021-03-01', 'Software Tester'),
('Vikram', 'Singh', 'vikram.singh@example.com', 1, 2, '2017-09-05', 'Sales Director'),
('Kiran', 'Desai', 'kiran.desai@example.com', 5, 2, '2019-12-01', 'Sales Executive'),
('Meera', 'Iyer', 'meera.iyer@example.com', NULL, 3, '2016-11-11', 'HR Head'),
('Arun', 'Kohli', 'arun.kohli@example.com', 7, 3, '2020-01-20', 'HR Executive'),
('Leena', 'Gupta', 'leena.gupta@example.com', 1, 4, '2018-04-10', 'Finance Manager');

-- Projects
INSERT INTO projects (name, start_date, end_date, budget) VALUES
('Customer Portal', '2020-01-01', '2021-12-31', 250000.00),
('Internal Tools', '2021-06-01', NULL, 120000.00),
('Sales Enablement', '2019-03-15', '2020-12-31', 80000.00);

-- Employee - Project assignments
INSERT INTO employee_project (emp_id, project_id, role, allocation_percent, assigned_date) VALUES
(2, 1, 'Backend Lead', 60, '2020-01-15'),
(3, 1, 'Developer', 80, '2020-02-01'),
(4, 1, 'QA', 50, '2020-03-01'),
(2, 2, 'Tech Lead', 40, '2021-06-15'),
(6, 3, 'Sales Support', 70, '2019-03-20');

-- Salaries
INSERT INTO salaries (emp_id, amount, from_date, to_date) VALUES
(1, 250000.00, '2018-06-12', NULL),
(2, 150000.00, '2019-02-20', NULL),
(3, 90000.00, '2020-07-15', NULL),
(4, 70000.00, '2021-03-01', NULL),
(5, 200000.00, '2017-09-05', NULL),
(6, 85000.00, '2019-12-01', NULL),
(7, 180000.00, '2016-11-11', NULL),
(8, 70000.00, '2020-01-20', NULL),
(9, 160000.00, '2018-04-10', NULL);
