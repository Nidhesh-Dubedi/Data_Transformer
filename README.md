<div align="center">
 
# 🚀 TransformDB
 
### SQL Joins, Subqueries, Functions & Window Functions Practice Project
 
A MySQL project that builds a small customer, order, and employee database and uses it to practise data transformation: joins, subqueries, date and string functions, window functions, and conditional logic.
 
</div>
 
---
 
## 📑 Table of Contents
 
- [Overview](#-overview)
- [Features](#-features)
- [Database Schema](#-database-schema)
- [Table Relationships](#-table-relationships)
- [Sample Data](#-sample-data)
- [Query Catalog](#-query-catalog)
- [Prerequisites](#-prerequisites)
- [Getting Started](#-getting-started)
- [Important Notes](#-important-notes)
- [SQL Concepts Covered](#-sql-concepts-covered)
- [Troubleshooting](#-troubleshooting)
- [Project Structure](#-project-structure)
- [Future Improvements](#-future-improvements)
- [Author](#-author)
 
---
 
## 📖 Overview
 
**TransformDB** is a hands-on SQL practice project. The script:
 
1. Creates the `TransformDB` database
2. Creates three tables: `customers`, `orders`, and `employees`
3. Seeds them with sample records, including deliberately messy data (extra spaces) and customers with no orders
4. Runs **17 numbered queries** that transform and analyse the data
 
| Detail | Value |
|---|---|
| **Database Name** | `TransformDB` |
| **Environment** | MySQL 8.0+ / MySQL Workbench |
| **Tables** | `customers`, `orders`, `employees` |
| **Queries** | 17 |
 
---
 
## ✨ Features
 
- Three tables with primary keys, a foreign key, `UNIQUE`, `NOT NULL`, and `DEFAULT` constraints
- All major join types: `INNER`, `LEFT`, `RIGHT`, and a `FULL OUTER JOIN` emulation using `UNION`
- Subqueries for above-average filtering
- Date functions: `YEAR()`, `MONTH()`, `DATEDIFF()`, `DATE_FORMAT()`
- String functions: `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()`
- Window functions: running total with `SUM() OVER` and ranking with `RANK() OVER`
- Conditional bucketing with `CASE WHEN`
 
---
 
## 🧱 Database Schema
 
### 1. `customers`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `CustomerID` | `INT` | **PK**, `AUTO_INCREMENT` | → `orders.CustomerID` | Unique customer identifier |
| `FirstName` | `VARCHAR(20)` | `NOT NULL` | | Customer first name |
| `LastName` | `VARCHAR(20)` | `NOT NULL` | | Customer last name |
| `Email` | `VARCHAR(30)` | `NOT NULL`, **UNIQUE** | | Customer email address |
| `RegistrationDate` | `DATE` | `NOT NULL` | | Date the customer registered |
 
### 2. `orders`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `OrderID` | `INT` | **PK**, `AUTO_INCREMENT` | | Unique order identifier |
| `CustomerID` | `INT` | **FK**, `NOT NULL` | ← `customers.CustomerID` | Customer who placed the order |
| `OrderDate` | `DATE` | `NOT NULL` | | Date the order was placed |
| `TotalAmount` | `FLOAT` | `DEFAULT 0.0` | | Total value of the order |
 
### 3. `employees`
 
| Column | Type | Key / Constraint | Links To | Description |
|---|---|---|---|---|
| `EmployeeID` | `INT` | **PK**, `AUTO_INCREMENT` | | Unique employee identifier |
| `FirstName` | `VARCHAR(10)` | `NOT NULL` | | Employee first name |
| `LastName` | `VARCHAR(20)` | `NOT NULL` | | Employee last name |
| `Department` | `VARCHAR(15)` | `NOT NULL` | | Department name |
| `HireDate` | `DATE` | `NOT NULL` | | Date of hire |
| `Salary` | `INT` | `DEFAULT 0` | | Salary amount |
 
> `employees` is a **standalone table** with no foreign keys. It is used for subquery and `CASE` practice.
 
---
 
## 🔗 Table Relationships
 
| # | Parent Table | Primary Key (Parent) | Child Table | Foreign Key (Child) | Relationship |
|---|---|---|---|---|---|
| 1 | `customers` | `CustomerID` | `orders` | `CustomerID` | One customer → many orders |
 
**Relationship diagram**
 
```text
 customers                          orders                         employees
+-----------------------+         +-----------------+         +------------------+
| PK CustomerID         |<--------| FK CustomerID   |         | PK EmployeeID    |
|    FirstName          |         | PK OrderID      |         |    FirstName     |
|    LastName           |         |    OrderDate    |         |    LastName      |
|    Email (UQ)         |         |    TotalAmount  |         |    Department    |
|    RegistrationDate   |         +-----------------+         |    HireDate      |
+-----------------------+                                     |    Salary        |
                                                              +------------------+
                                                              (standalone table)
```
 
---
 
## 🗃️ Sample Data
 
| Table | Records | Notes |
|---|---|---|
| `customers` | 13 | IDs 1-8 all have at least one order. IDs 9-13 are inserted under the comment **"CUSTOMER WITHOUT ORDERS"**, so they have no orders (Query 2 shows them with `NULL` order columns). |
| `orders` | 13 | Dates span 2025 and 2026. Every order references a valid customer. |
| `employees` | 9 | Departments include HR, Engineering, Sales, Finance, Marketing, Support, and QA. |
 
**Deliberately messy data:** two customers (`'  Rohan  '` with a padded email, and `'  Desai  '` with a padded last name and email) contain leading and trailing spaces. They exist so the `TRIM()` query (Query 13) has something to clean.
 
---
 
## 🧾 Query Catalog
 
| # | Topic | Technique | What It Does |
|---|---|---|---|
| 1 | Inner join | `INNER JOIN` | Lists customers together with their orders; only customers who have orders appear |
| 2 | Left join | `LEFT JOIN` | Lists all customers, showing `NULL` order columns for customers with no orders |
| 3 | Right join | `RIGHT JOIN` | Lists all orders with their customer details |
| 4 | Full outer join | `LEFT JOIN` + `UNION` + `RIGHT JOIN` | Emulates a full outer join, since MySQL has no `FULL JOIN` keyword |
| 5 | Above-average orders | Subquery with `AVG()` | Finds orders whose `TotalAmount` is above the average order value |
| 6 | Above-average salaries | Subquery with `AVG()` | Finds employees earning more than the average salary |
| 7 | Date parts | `YEAR()`, `MONTH()` | Adds order year and order month columns |
| 8 | Days since order | `DATEDIFF()`, `CURDATE()` | Calculates how many days ago each order was placed |
| 9 | Date formatting | `DATE_FORMAT()` | Formats order dates as `dd-Mon-yyyy` |
| 10 | Full name | `CONCAT()` | Combines first and last names into one column |
| 11 | Text replacement | `REPLACE()` | Replaces a name in the output (display only; the data is not changed) |
| 12 | Case conversion | `UPPER()`, `LOWER()` | Shows first names in upper case and last names in lower case |
| 13 | Whitespace cleanup | `TRIM()` | Removes leading and trailing spaces from email and names |
| 14 | Running total | `SUM() OVER (ORDER BY ...)` | Calculates a cumulative order total by `OrderID` |
| 15 | Ranking | `RANK() OVER (ORDER BY ... DESC)` | Ranks orders from highest to lowest amount |
| 16 | Discount tiers | `CASE WHEN` | Assigns a discount tier (0% to 10%) based on order amount |
| 17 | Salary bands | `CASE WHEN` | Labels employees as `HIGH`, `MEDIUM`, `LOW`, or `VERY_LOW` |
 
**Discount tiers (Query 16)**
 
| Order Amount | Discount |
|---|---|
| Above 5000 | 10% |
| Above 4000 | 5% |
| Above 3000 | 3% |
| Above 2000 | 2% |
| Above 1000 | 1% |
| 1000 or less | 0% |
 
**Salary bands (Query 17)**
 
| Salary | Category |
|---|---|
| Above 80000 | `HIGH` |
| Above 60000 | `MEDIUM` |
| Above 40000 | `LOW` |
| 40000 or less | `VERY_LOW` |
 
---
 
## 🧰 Prerequisites
 
- **MySQL Server 8.0 or higher** (required for window functions in Queries 14 and 15)
- **MySQL Workbench**, or any MySQL CLI / GUI client such as DBeaver or VS Code SQLTools
 
---
 
## 🚀 Getting Started
 
### Option 1: MySQL Workbench (Recommended)
 
1. Open **MySQL Workbench** and connect to your local MySQL instance.
2. Open the script: **File → Open SQL Script…**
3. **Run everything:** click the ⚡ **Execute** button with nothing selected.
4. **Run a single query:** place your cursor inside one complete statement (through its `;`) and press `Ctrl + Shift + Enter` (Windows/Linux) or `Cmd + Shift + Enter` (macOS).
 
### Option 2: MySQL Command Line
 
```bash
mysql -u root -p < transform_db.sql
```
 
### Reset the database
 
```sql
DROP DATABASE IF EXISTS TransformDB;
```
 
---
 
## ⚠️ Important Notes
 
| Topic | Details |
|---|---|
| **Creation order** | `customers` must be created and filled before `orders`, because `orders.CustomerID` is a foreign key. |
| **Re-running the script** | `CREATE DATABASE` fails if `TransformDB` already exists, and `Email` is `UNIQUE`. Run `DROP DATABASE IF EXISTS TransformDB;` before a fresh run. |
| **Run complete statements** | Always execute a statement from `SELECT` through its ending `;`. Running a partial statement causes **Error 1064**. |
| **Right join result** | Query 3 returns the same rows as Query 1, because the foreign key guarantees every order has a matching customer. |
| **Union removes duplicates** | Query 4 uses `UNION`, not `UNION ALL`, so rows found by both the left and right join appear only once. |
| **Date results change daily** | Query 8 uses `CURDATE()`, so the "days since order" values depend on the day you run it. |
| **Padded values and `UNIQUE`** | The padded email `'   rohan.mehta@example.com   '` is accepted even though a trimmed version would match another customer. Leading spaces make the stored value different. Query 13 shows the cleaned values. |
| **Query 11 is display only** | `REPLACE()` changes the output, not the stored data. Use `UPDATE` if you want to change the table. |
| **Window functions** | Queries 14 and 15 need MySQL 8.0 or later. Older versions return a syntax error. |
 
---
 
## 📚 SQL Concepts Covered
 
| Category | Concepts |
|---|---|
| **DDL** | `CREATE DATABASE`, `USE`, `CREATE TABLE`, `AUTO_INCREMENT`, `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `DEFAULT` |
| **DML** | `INSERT INTO` |
| **Joins** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, full outer join using `UNION` |
| **Subqueries** | Scalar subquery with `AVG()` in a `WHERE` clause |
| **Date Functions** | `CURDATE()`, `DATEDIFF()`, `YEAR()`, `MONTH()`, `DATE_FORMAT()` |
| **String Functions** | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| **Window Functions** | `SUM() OVER`, `RANK() OVER` |
| **Conditional Logic** | `CASE WHEN ... THEN ... ELSE ... END` |
| **Aggregation** | `AVG()` |
 
---
 
## 🛠️ Troubleshooting
 
| Error | Cause | Fix |
|---|---|---|
| **1064** – Syntax error | Running only part of a query, a missing semicolon, or using window functions on MySQL older than 8.0 | Run the full statement, and check your version with `SELECT VERSION();` |
| **1007** – Can't create database, it exists | `TransformDB` already exists | Run `DROP DATABASE IF EXISTS TransformDB;` first |
| **1046** – No database selected | `USE TransformDB;` was not run | Run `USE TransformDB;` before the other statements |
| **1452** – Foreign key constraint fails | An order references a `CustomerID` that does not exist in `customers` | Check IDs with `SELECT CustomerID FROM customers;` |
| **1062** – Duplicate entry | The `Email` value already exists | Drop and recreate `TransformDB` before re-running the inserts |
| **1406** – Data too long for column | A value exceeds the column length, such as `Email` (30 characters) | Shorten the value or increase the column size |
 
---
 
## 📁 Project Structure
 
```text
.
├── transform_db.sql    # Schema, sample data, and all 17 queries
└── README.md           # Project documentation
```
 
---
 
## 🔮 Future Improvements
 
- Use `DECIMAL(10,2)` instead of `FLOAT` for `TotalAmount`, to avoid rounding errors with money
- Add a `LEFT JOIN ... WHERE o.OrderID IS NULL` query to list customers with no orders
- Add `GROUP BY` reports such as revenue per customer or per month
- Add a `PARTITION BY` window query, for example salary rank within each department
- Add indexes on `orders.CustomerID` and `orders.OrderDate`
- Add `ON DELETE` / `ON UPDATE` rules to the foreign key
 
---
 
## 👨‍💻 Author
 
**Nidhesh Dubedi**
 
If you found this project helpful, consider giving it a ⭐ on GitHub!
 
