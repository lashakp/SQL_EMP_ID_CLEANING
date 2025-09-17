# SQL Employee Data Cleaning Project

## 📌 Project Overview
This project demonstrates how to clean and validate messy employee data in **Microsoft SQL Server**.  
The dataset contains common real-world data issues such as:
- Inconsistent capitalization
- Extra spaces
- Missing values
- Invalid phone numbers and emails
- Wrong datatypes (salary and hire date stored as text)
- Typos and incorrect entries

The goal is to transform messy raw data into a **clean, standardized dataset** ready for reporting and analytics.

---

## 📂 Project Structure

SQL_EMPLOYEE_CLEANING/
│
├── 01_database.sql # Creates the KCC database
├── 02_schema_and_tables.sql # Creates raw Employees table and inserts messy data
├── 03_data_cleaning.sql # Cleans, standardizes, and validates the data
├── 04_sample_queries.sql # Example reports and insights
└── README.md # Documentation


---

## 🚀 How to Run

1. Open **SQL Server Management Studio (SSMS)** or **VS Code SQL extension**.
2. Run the scripts in order:
   - `01_database.sql`
   - `02_schema_and_tables.sql`
   - `03_data_cleaning.sql`
   - `04_sample_queries.sql`
3. After execution, you’ll have:
   - A raw messy table: `Employees_Raw`
   - A cleaned version: `Employees_Clean`
   - Validation checks on each column
   - Example reporting queries (average salary, missing data, etc.)

---

## 🧹 Data Cleaning Steps
- Removed leading/trailing spaces
- Standardized capitalization
- Fixed invalid/missing emails
- Corrected phone numbers
- Converted hire dates to `DATE` type
- Converted salary to `INT` type
- Replaced invalid/null values with realistic corrections
- Added validation tests for every column

---

## 📊 Example Reports
The file `04_sample_queries.sql` contains sample analytics:
- Employee count per department
- Average salary per department
- Employees with missing/invalid data
- Top 3 highest-paid employees
- Employees hired after 2020

---

## 🔧 Tools Used
- **Microsoft SQL Server**
- **SQL Server Management Studio (SSMS)**
- **Visual Studio Code (optional for SQL editing)**

---

## 📈 Future Improvements
- Automate cleaning with stored procedures
- Create views for raw vs clean comparison
- Integrate Power BI for visualization

---

👨‍💻 Author: Paul Akporarhe  
📅 Created: September 2025
