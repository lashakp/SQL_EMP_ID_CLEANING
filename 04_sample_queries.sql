-- ================================================
-- Script: 04_sample_queries.sql
-- Purpose: Run sample reports on cleaned data
-- ================================================

USE [KCC];
GO

-- 1. Show all cleaned employee records
SELECT * FROM dbo.Employees_Clean;
GO

-- 2. Count employees per department
SELECT 
    d.DepartmentName,
    COUNT(e.EmployeeID) AS EmployeeCount
FROM dbo.Employees_Clean e
LEFT JOIN dbo.Departments d ON e.DepartmentID = d.DepartmentID
GROUP BY d.DepartmentName;
GO

-- 3. Average salary per department (ignoring invalid salaries)
SELECT 
    d.DepartmentName,
    AVG(e.SalaryClean) AS AverageSalary
FROM dbo.Employees_Clean e
LEFT JOIN dbo.Departments d ON e.DepartmentID = d.DepartmentID
WHERE e.SalaryClean IS NOT NULL
GROUP BY d.DepartmentName;
GO

-- 4. Employees with missing/invalid salary
SELECT 
    e.EmployeeID,
    e.FirstNameClean,
    e.LastNameClean,
    e.SalaryClean
FROM dbo.Employees_Clean e
WHERE e.SalaryClean IS NULL;
GO

-- 5. Employees with invalid/missing hire dates
SELECT 
    e.EmployeeID,
    e.FirstNameClean,
    e.LastNameClean,
    e.HireDateClean
FROM dbo.Employees_Clean e
WHERE e.HireDateClean IS NULL;
GO

-- 6. List employees without valid phone numbers
SELECT 
    e.EmployeeID,
    e.FirstNameClean,
    e.LastNameClean,
    e.PhoneClean
FROM dbo.Employees_Clean e
WHERE e.PhoneClean = 'No Phone';
GO

-- 7. Employees hired after 2020
SELECT 
    e.EmployeeID,
    e.FirstNameClean,
    e.LastNameClean,
    e.HireDateClean
FROM dbo.Employees_Clean e
WHERE e.HireDateClean > '2020-12-31';
GO

-- 8. Top 3 highest paid employees
SELECT TOP 3 
    e.EmployeeID,
    e.FirstNameClean,
    e.LastNameClean,
    e.SalaryClean
FROM dbo.Employees_Clean e
WHERE e.SalaryClean IS NOT NULL
ORDER BY e.SalaryClean DESC;
GO
