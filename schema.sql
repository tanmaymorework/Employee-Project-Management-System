-- schema.sql
-- Create schema for a small HR / Projects database.
-- Designed to be compatible with MySQL / PostgreSQL with minimal edits.

-- Departments
CREATE TABLE IF NOT EXISTS departments (
  dept_id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  location VARCHAR(100)
);

-- Employees
CREATE TABLE IF NOT EXISTS employees (
  emp_id SERIAL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  manager_id INTEGER REFERENCES employees(emp_id) ON DELETE SET NULL,
  dept_id INTEGER REFERENCES departments(dept_id) ON DELETE SET NULL,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  job_title VARCHAR(100)
);

-- Projects
CREATE TABLE IF NOT EXISTS projects (
  project_id SERIAL PRIMARY KEY,
  name VARCHAR(150) NOT NULL,
  start_date DATE,
  end_date DATE,
  budget NUMERIC(14,2) DEFAULT 0
);

-- Employee - Project assignment (many-to-many)
CREATE TABLE IF NOT EXISTS employee_project (
  emp_id INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
  role VARCHAR(100),
  allocation_percent INTEGER CHECK (allocation_percent BETWEEN 0 AND 100),
  assigned_date DATE DEFAULT CURRENT_DATE,
  PRIMARY KEY (emp_id, project_id)
);

-- Salaries (history)
CREATE TABLE IF NOT EXISTS salaries (
  salary_id SERIAL PRIMARY KEY,
  emp_id INTEGER NOT NULL REFERENCES employees(emp_id) ON DELETE CASCADE,
  amount NUMERIC(12,2) NOT NULL,
  from_date DATE NOT NULL,
  to_date DATE
);

-- Indexes (helpful for queries)
CREATE INDEX IF NOT EXISTS idx_employees_dept ON employees(dept_id);
CREATE INDEX IF NOT EXISTS idx_salaries_emp ON salaries(emp_id);
CREATE INDEX IF NOT EXISTS idx_emp_proj_proj ON employee_project(project_id);

-- Notes:
-- - SERIAL works in PostgreSQL; in MySQL replace SERIAL with INT AUTO_INCREMENT.
-- - CHECK constraints in MySQL require version 8.0+ (or are parsed but ignored before 8.0.16).
