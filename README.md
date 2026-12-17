# HR Analytics & Employee Attrition Analysis | MySQL

## 📌 Project Overview

This project focuses on analyzing employee data using MySQL to understand workforce demographics, employee attrition, salary distribution, performance, job satisfaction, and employee retention.

The project uses a relational database to explore HR-related business questions and identify patterns that can support workforce planning and decision-making.

## 🎯 Project Objectives

- Analyze active and inactive employees.
- Understand employee attrition patterns.
- Evaluate department-wise workforce distribution.
- Analyze employee salaries and compensation structures.
- Examine employee performance and job satisfaction.
- Analyze attrition across overtime, education, and salary groups.
- Explore employee tenure and hiring trends.

## 🛠️ Tools & Technologies

- MySQL
- SQL
- Relational Database Design
- Data Analysis
- HR Analytics

## 🗄️ Database Structure

The project uses a relational database named `hr_analytics` containing six interconnected tables.

| Table | Description |
|---|---|
| employees | Employee details, demographics and employment status |
| departments | Department information |
| jobs | Job titles, levels and salary ranges |
| locations | Employee work locations |
| salaries | Employee salary history |
| performance_reviews | Performance ratings, job satisfaction, work-life balance and training hours |

Primary keys and foreign keys are used to establish relationships between tables.

## 📊 Analysis Performed

### 1. Workforce Analysis

- Active and inactive employee count
- Gender-wise employee distribution
- Department-wise employee count
- Education-wise employee distribution
- Employee and manager relationships

### 2. Salary & Compensation Analysis

- Top 5 highest-paid employees
- Latest employee salary analysis
- Department-wise average salary
- Actual salary versus defined job salary ranges
- Employee salary history analysis

### 3. Hiring & Tenure Analysis

- Year-wise hiring trends
- Month-wise hiring distribution
- Employee age calculation
- Employee tenure analysis
- Long-serving active employees

### 4. Performance & Job Satisfaction Analysis

- Year-wise average performance rating
- Department-wise average job satisfaction
- High-performing employees
- Low work-life balance and overtime analysis
- Top 10 employees by training hours

### 5. Employee Attrition Analysis

- Overall employee attrition percentage
- Department-wise attrition
- Overtime-wise attrition
- Education-wise attrition
- Salary-band-wise attrition
- Attrition among employees with low job satisfaction
- Employee termination reasons

## 🧮 Attrition Calculation

The overall attrition percentage is calculated as:

Attrition Percentage = (Employees Who Left / Total Employee Records) × 100

```sql
SELECT
    ROUND(
        COUNT(termination_date) * 100.0 / COUNT(*),
        2
    ) AS attrition
FROM employees;
```

This calculation represents the percentage of employee records with a termination date, rather than a time-period-specific attrition rate.

## 💻 SQL Concepts Demonstrated

- CREATE DATABASE and CREATE TABLE
- Primary Keys and Foreign Keys
- WHERE and LIKE
- GROUP BY and HAVING
- ORDER BY and LIMIT
- INNER JOIN
- LEFT JOIN
- SELF JOIN
- Subqueries
- SQL Views
- Aggregate Functions
- CASE Statements
- Date Functions
- DISTINCT
- COALESCE

## 📈 Business Applications

- Identify employee groups with higher attrition.
- Support employee retention strategies.
- Evaluate salary distribution and compensation structures.
- Monitor employee performance and job satisfaction.
- Support workforce planning and HR decision-making.

## 📁 Project Files

| File | Description |
|---|---|
| hr_analytic_query.sql | Database creation, table relationships and analytical SQL queries |
| README.md | Project documentation |

## 🚀 How to Run the Project

1. Open a MySQL-compatible SQL client.
2. Open the `hr_analytic_query.sql` file.
3. Execute the database and table creation statements.
4. Import the corresponding HR datasets into the tables.
5. Execute the analytical SQL queries.
6. Review and interpret the query results.

## 📌 Conclusion

This project demonstrates the practical application of SQL in HR analytics, including relational database design, workforce analysis, compensation analysis, employee performance evaluation and attrition analysis.

The analytical queries provide a foundation for understanding employee retention patterns and supporting data-driven HR decisions.

---

**Created using MySQL**
