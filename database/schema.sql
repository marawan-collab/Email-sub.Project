-- Email List Subscription Project Database Schema
-- Created: 2024
-- Description: Complete database schema for email marketing list management system

-- Drop existing tables if they exist (for fresh installation)
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS email_subscriptions;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
SET FOREIGN_KEY_CHECKS = 1;

-- Create Departments Table
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Employees Table
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    position VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    is_supervisor BOOLEAN DEFAULT FALSE,
    is_head_of_department BOOLEAN DEFAULT FALSE,
    hire_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE RESTRICT,
    INDEX idx_department (department_id),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Create Email Subscriptions Table
CREATE TABLE email_subscriptions (
    subscription_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    subscribed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('active', 'unsubscribed', 'bounced') DEFAULT 'active',
    source VARCHAR(50) DEFAULT 'website',
    ip_address VARCHAR(45),
    user_agent TEXT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_status (status),
    INDEX idx_subscribed_at (subscribed_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert Sample Departments (at least 3)
INSERT INTO departments (department_name, description) VALUES
('Marketing', 'Handles all marketing campaigns and brand promotion'),
('Sales', 'Manages customer relationships and sales processes'),
('IT', 'Information Technology department for technical support and development'),
('HR', 'Human Resources department for employee management');

-- Insert Sample Employees with supervisors and heads
-- Marketing Department
INSERT INTO employees (first_name, last_name, email, phone, position, department_id, is_supervisor, is_head_of_department, hire_date) VALUES
('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0101', 'Head of Marketing', 1, TRUE, TRUE, '2020-01-15'),
('Michael', 'Chen', 'michael.chen@company.com', '555-0102', 'Marketing Supervisor', 1, TRUE, FALSE, '2021-03-20'),
('Emily', 'Davis', 'emily.davis@company.com', '555-0103', 'Marketing Specialist', 1, FALSE, FALSE, '2022-06-10');

-- Sales Department
INSERT INTO employees (first_name, last_name, email, phone, position, department_id, is_supervisor, is_head_of_department, hire_date) VALUES
('David', 'Martinez', 'david.martinez@company.com', '555-0201', 'Head of Sales', 2, TRUE, TRUE, '2019-05-10'),
('Jessica', 'Brown', 'jessica.brown@company.com', '555-0202', 'Sales Supervisor', 2, TRUE, FALSE, '2020-08-15'),
('Robert', 'Taylor', 'robert.taylor@company.com', '555-0203', 'Sales Representative', 2, FALSE, FALSE, '2023-01-05');

-- IT Department
INSERT INTO employees (first_name, last_name, email, phone, position, department_id, is_supervisor, is_head_of_department, hire_date) VALUES
('James', 'Wilson', 'james.wilson@company.com', '555-0301', 'Head of IT', 3, TRUE, TRUE, '2018-11-01'),
('Amanda', 'Anderson', 'amanda.anderson@company.com', '555-0302', 'IT Supervisor', 3, TRUE, FALSE, '2020-02-14'),
('Christopher', 'Thomas', 'christopher.thomas@company.com', '555-0303', 'Software Developer', 3, FALSE, FALSE, '2022-09-12');

-- HR Department
INSERT INTO employees (first_name, last_name, email, phone, position, department_id, is_supervisor, is_head_of_department, hire_date) VALUES
('Lisa', 'Garcia', 'lisa.garcia@company.com', '555-0401', 'Head of HR', 4, TRUE, TRUE, '2019-07-20'),
('Mark', 'Rodriguez', 'mark.rodriguez@company.com', '555-0402', 'HR Supervisor', 4, TRUE, FALSE, '2021-04-25'),
('Nicole', 'Lewis', 'nicole.lewis@company.com', '555-0403', 'HR Coordinator', 4, FALSE, FALSE, '2023-03-01');

-- Insert Sample Email Subscriptions
INSERT INTO email_subscriptions (email, first_name, last_name, status, source) VALUES
('john.doe@example.com', 'John', 'Doe', 'active', 'website'),
('jane.smith@example.com', 'Jane', 'Smith', 'active', 'website'),
('alex.jones@example.com', 'Alex', 'Jones', 'active', 'newsletter'),
('sarah.williams@example.com', 'Sarah', 'Williams', 'active', 'website'),
('mike.johnson@example.com', 'Mike', 'Johnson', 'active', 'campaign');

