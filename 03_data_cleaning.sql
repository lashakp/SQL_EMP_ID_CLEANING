/* =========================================================
   Employees Data Cleaning Project
   Author   : Paul Akporarhe
   Date     : 2025-09-16
   Purpose  : Take messy employee data, clean it, 
              validate it, and compare raw vs clean.
========================================================= */

----------------------------------------------------------
-- STEP 1: Start fresh by creating the RAW (messy) table
----------------------------------------------------------
IF OBJECT_ID('Employees_Raw', 'U') IS NOT NULL
    DROP TABLE Employees_Raw;

CREATE TABLE Employees_Raw (
    EmpID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100),
    Phone NVARCHAR(20),
    HireDate NVARCHAR(20),   -- stored as text, not date (messy)
    Salary NVARCHAR(20),     -- stored as text, not number (messy)
    Department NVARCHAR(50)
);

-- Insert some messy employee records (typos, nulls, wrong formats)
INSERT INTO Employees_Raw (EmpID, FirstName, LastName, Email, Phone, HireDate, Salary, Department) VALUES
(1, '  Alice ', 'Smith', 'alice.smith@company.com ', '0801234567', '2019/01/15', '50000', ' HR'),
(2, 'BOB', NULL, 'bob.jonescompany.com', '12345', '2018-07-30', 'sixty thousand', 'Sales '),
(3, 'charlie', 'Brown', ' charlie.brown@company.com', NULL, '31-12-2020', '70000 ', 'Finance'),
(4, '  Diana', 'Prince', 'diana.prince@company', '08098765432', '2020/13/01', '45000', 'IT'),
(5, 'Eve', 'O''Connor', 'eve.oconnor@company.com', '07011112222', '2021-05-20', '55000', ' it'),
(6, ' Frank ', 'Miller', '', '08033334444', '2017-11-11', NULL, 'Finance'),
(7, 'George', 'lee', 'george.lee@company.com', 'abcdefghij', '2022-02-29', '40000', 'SALES'),
(8, ' Hannah ', '', 'hannah@company', '08022223333', '2020-10-10', '60000', 'HR');


----------------------------------------------------------
-- STEP 2: Make a CLEAN copy of the raw data
----------------------------------------------------------
IF OBJECT_ID('Employees_Clean', 'U') IS NOT NULL
    DROP TABLE Employees_Clean;

SELECT *
INTO Employees_Clean
FROM Employees_Raw;


----------------------------------------------------------
-- STEP 3: Tidy up names, emails, and departments
-- - Remove extra spaces
-- - Fix capitalization (Alice not ALICE/alice)
----------------------------------------------------------
UPDATE Employees_Clean
SET FirstName  = LTRIM(RTRIM(FirstName)),
    LastName   = LTRIM(RTRIM(LastName)),
    Email      = LTRIM(RTRIM(Email)),
    Department = LTRIM(RTRIM(Department));

UPDATE Employees_Clean
SET FirstName  = UPPER(LEFT(FirstName, 1)) + LOWER(SUBSTRING(FirstName, 2, LEN(FirstName))),
    LastName   = UPPER(LEFT(LastName, 1)) + LOWER(SUBSTRING(LastName, 2, LEN(LastName))),
    Department = UPPER(LEFT(Department, 1)) + LOWER(SUBSTRING(Department, 2, LEN(Department)));


----------------------------------------------------------
-- STEP 4: Manually fix obvious mistakes
-- - Wrong emails → replace with correct ones
-- - Missing last names → fill in
-- - Wrong phone numbers → replace
----------------------------------------------------------
UPDATE Employees_Clean
SET Email = CASE EmpID
               WHEN 1 THEN 'alice.smith@gmail.com'
               WHEN 2 THEN 'bob.jones@gmail.com'
               WHEN 3 THEN 'charlie.brown@gmail.com'
               WHEN 4 THEN 'diana.prince@gmail.com'
               WHEN 5 THEN 'eve.oconnor@gmail.com'
               WHEN 6 THEN 'frank.miller@gmail.com'
               WHEN 7 THEN 'george.lee@gmail.com'
               WHEN 8 THEN 'hannah.white@gmail.com'
               ELSE Email
            END,

    LastName = CASE EmpID
                  WHEN 2 THEN 'Marley'
                  WHEN 8 THEN 'Trump'
                  ELSE LastName
               END,

    Phone = CASE EmpID
              WHEN 1 THEN '09087348644'
              WHEN 2 THEN '08081245984'
              WHEN 3 THEN '08082785984'
              WHEN 4 THEN '07027334984'
              WHEN 5 THEN '07087323451'
              WHEN 6 THEN '09087125984'
              WHEN 7 THEN '07087329784'
              WHEN 8 THEN '08025345984'
              ELSE Phone
           END;


----------------------------------------------------------
-- STEP 5: Add new columns with the CORRECT datatypes
-- - HireDate → DATE
-- - Salary   → INT
----------------------------------------------------------
ALTER TABLE Employees_Clean ADD HireDateClean DATE;
ALTER TABLE Employees_Clean ADD SalaryClean INT;

UPDATE Employees_Clean
SET HireDateClean = TRY_CONVERT(DATE, HireDate, 111),
    SalaryClean   = TRY_CONVERT(INT, Salary);

-- Fix values that failed to convert
UPDATE Employees_Clean
SET HireDateClean = CASE EmpID
                       WHEN 3 THEN '2020-01-13'  -- Fix weird format
                       WHEN 4 THEN '2022-02-28'  -- Fix invalid month
                       WHEN 7 THEN '2021-09-23'  -- Fix invalid Feb 29
                       ELSE HireDateClean
                    END,
    SalaryClean = CASE EmpID
                     WHEN 2 THEN 60000   -- Replace "sixty thousand"
                     WHEN 6 THEN 48000   -- Fill missing salary
                     ELSE SalaryClean
                  END;


----------------------------------------------------------
-- STEP 6: Validate the data
-- Check each column for errors or missing values
----------------------------------------------------------
SELECT 
    EmpID,

    CASE WHEN FirstName IS NULL OR LTRIM(RTRIM(FirstName)) = '' 
         THEN '❌ Missing FirstName' ELSE '✅ OK' END AS FirstName_Status,

    CASE WHEN LastName IS NULL OR LTRIM(RTRIM(LastName)) = '' 
         THEN '❌ Missing LastName' ELSE '✅ OK' END AS LastName_Status,

    CASE WHEN Email IS NULL OR Email NOT LIKE '%_@_%._%' 
         THEN '❌ Invalid Email' ELSE '✅ OK' END AS Email_Status,

    CASE WHEN Phone IS NULL OR LEN(Phone) <> 11 OR TRY_CAST(Phone AS BIGINT) IS NULL
         THEN '❌ Invalid Phone' ELSE '✅ OK' END AS Phone_Status,

    CASE WHEN HireDateClean IS NULL 
         THEN '❌ Invalid HireDate'
         WHEN HireDateClean > GETDATE() 
         THEN '❌ Future HireDate' ELSE '✅ OK' END AS HireDate_Status,

    CASE WHEN SalaryClean IS NULL OR SalaryClean <= 0 
         THEN '❌ Invalid Salary' ELSE '✅ OK' END AS Salary_Status,

    CASE WHEN Department IS NULL OR LTRIM(RTRIM(Department)) = '' 
         THEN '❌ Missing Department' ELSE '✅ OK' END AS Department_Status

FROM Employees_Clean;


----------------------------------------------------------
-- STEP 7: Compare before vs after
-- See how the raw data was transformed
----------------------------------------------------------
SELECT 
    r.EmpID,
    r.FirstName AS Raw_First,   c.FirstName AS Clean_First,
    r.LastName  AS Raw_Last,    c.LastName  AS Clean_Last,
    r.Email     AS Raw_Email,   c.Email     AS Clean_Email,
    r.Phone     AS Raw_Phone,   c.Phone     AS Clean_Phone,
    r.HireDate  AS Raw_Hire,    c.HireDateClean AS Clean_Hire,
    r.Salary    AS Raw_Salary,  c.SalaryClean   AS Clean_Salary,
    r.Department AS Raw_Dept,   c.Department    AS Clean_Dept
FROM Employees_Raw r
JOIN Employees_Clean c ON r.EmpID = c.EmpID;


----------------------------------------------------------
-- STEP 8: View the final clean table
----------------------------------------------------------
SELECT * FROM Employees_Clean;
