-- ================================================
-- Script: 02_schema_and_tables.sql
-- Purpose: Create schema and tables for SQL EMPID
-- ================================================

USE [KCC];
GO

-- Drop old tables if they exist (safety for re-runs)
IF OBJECT_ID('dbo.Employees', 'U') IS NOT NULL DROP TABLE dbo.Employees;
IF OBJECT_ID('dbo.Departments', 'U') IS NOT NULL DROP TABLE dbo.Departments;
GO

-- Create Departments Table
CREATE TABLE dbo.Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(100) NOT NULL,
    Location NVARCHAR(100) NULL
);
GO

-- Create Employees Table
CREATE TABLE dbo.Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NULL,
    LastName NVARCHAR(50) NULL,
    Phone NVARCHAR(20) NULL,
    HireDate NVARCHAR(50) NULL,  -- stored as text (dirty data)
    Salary NVARCHAR(50) NULL,    -- stored as text (dirty data)
    DepartmentID INT NULL FOREIGN KEY REFERENCES dbo.Departments(DepartmentID)
);
GO

-- Insert sample dirty data
INSERT INTO dbo.Departments (DepartmentName, Location)
VALUES 
('HR', 'Lagos'),
('IT', 'Abuja'),
('Finance', 'Port Harcourt');

INSERT INTO dbo.Employees (FirstName, LastName, Phone, HireDate, Salary, DepartmentID)
VALUES
('John', 'Doe', NULL, '2020-05-01', '50000', 1),
('Jane', '', '   ', 'Not a date', 'Fifty Thousand', 2),
('Michael', 'Smith', '08012345678', '2019/12/10', NULL, 2),
('Anna', NULL, NULL, '2022-15-05', '60000.50', 3),
('Chris', 'Brown', '08098765432', '', '45000', 1);
GO
