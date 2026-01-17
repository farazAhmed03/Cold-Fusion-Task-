
-- Create database (if not exists)
CREATE DATABASE IF NOT EXISTS teamDirectory;

-- Use database
USE teamDirectory;


-- Create EMPLOYEE table
CREATE TABLE EMPLOYEE (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Department VARCHAR(30),
    JoinDate DATE,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert Records
INSERT INTO EMPLOYEE (FirstName, LastName, Role, Email, Phone, Department, JoinDate)
VALUES
    ('Ali', 'Khan', 'Senior Software Engineer', 'ali.khan@sabre.com', '+92-300-1234567', 'Engineering', '2022-01-15'),
    ('Sara', 'Ahmed', 'UI/UX Designer', 'sara.ahmed@sabre.com', '+92-301-2345678', 'Design', '2022-03-20'),
    ('Hassan', 'Raza', 'Engineering Manager', 'hassan.raza@sabre.com', '+92-302-3456789', 'Engineering', '2021-06-10'),
    ('Fatima', 'Malik', 'QA Engineer', 'fatima.malik@sabre.com', '+92-303-4567890', 'Quality Assurance', '2023-02-28'),
    ('Usman', 'Tariq', 'Full Stack Developer', 'usman.tariq@sabre.com', '+92-304-5678901', 'Engineering', '2022-11-05'),
    ('Ayesha', 'Siddiqui', 'Product Manager', 'ayesha.siddiqui@sabre.com', '+92-305-6789012', 'Product', '2021-09-15'),
    ('Bilal', 'Shahid', 'DevOps Engineer', 'bilal.shahid@sabre.com', '+92-306-7890123', 'Operations', '2023-04-12'),
    ('Zainab', 'Iqbal', 'Business Analyst', 'zainab.iqbal@sabre.com', '+92-307-8901234', 'Business', '2022-07-22');

-- Verify Data
SELECT * FROM EMPLOYEE ORDER BY ID;
