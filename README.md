# 📊 HR Analytics Dashboard (PostgreSQL + Power BI)

## 🚀 Project Overview

This project focuses on building an **interactive HR Analytics Dashboard** using **PostgreSQL** as the backend database and **Power BI** for visualization.

The dashboard provides insights into:

* Employee distribution
* Attrition (employee exit trends)
* Salary analysis
* Hiring trends
* Payroll status

---

## 🛠️ Tools & Technologies

* PostgreSQL (Database)
* pgAdmin (Database Management)
* Power BI (Data Visualization)
* Microsoft Excel (Data Source)

---

## 📁 Dataset

* HR Employee Dataset (3500 records)
* Fields include:

  * Employee ID
  * Department
  * Role
  * Joining Date
  * Exit Date
  * Salary Details
  * Payroll Status

---

## ⚙️ Project Workflow

### 1️⃣ Data Preparation

* Converted Excel dataset to CSV format
* Cleaned and validated data

### 2️⃣ Database Setup

* Created database: `hr_analytics`
* Created table: `employees`
* Imported CSV into PostgreSQL using pgAdmin

### 3️⃣ SQL Analysis

Performed analysis using SQL queries:

* Employee count by department
* Average salary analysis
* Attrition calculation
* Payroll status distribution

---

### 4️⃣ Power BI Integration

* Connected Power BI to PostgreSQL
* Imported `employees` table

---

### 5️⃣ Data Modeling (DAX)

#### 🔹 Calculated Column

```DAX
Status = IF(ISBLANK('public employees'[exit_date]), "Active", "Exited")
```

#### 🔹 Measures

**Employees Left**

```DAX
Employees_Left = 
CALCULATE(
    COUNT('public employees'[employee_id]),
    'public employees'[Status] = "Exited"
)
```

**Attrition Rate**

```DAX
Attrition Rate = 
DIVIDE(
    [Employees_Left],
    COUNTROWS('public employees')
) * 100
```

---

## 📊 Dashboard Features

### 🔹 KPIs

* Total Employees
* Employees Left
* Attrition Rate

### 🔹 Visualizations

* Employee Distribution by Department (Bar Chart)
* Average Salary by Department (Column Chart)
* Attrition (Active vs Exited) (Pie Chart)
* Payroll Status (Donut Chart)
* Hiring Trend Over Time (Line Chart)
* Top 5 Departments with Highest Attrition

### 🔹 Filters (Slicers)

* Department
* Role
* Payroll Status

---

## 🎯 Key Insights

* Identified departments with highest attrition
* Analyzed salary distribution across departments
* Observed hiring trends over time
* Evaluated payroll processing status

---

## 📌 How to Run the Project

1. Import dataset into PostgreSQL
2. Connect Power BI to database
3. Load `employees` table
4. Create DAX columns and measures
5. Build visuals as shown

---

## 💡 Learnings

* Data cleaning and transformation
* SQL-based data analysis
* DAX calculations in Power BI
* Dashboard design and storytelling

---

## 📎 Future Enhancements

* Add employee performance metrics
* Predict attrition using machine learning
* Advanced dashboard interactivity

---

## 👤 Author

**Your Name**

---

## ⭐ If you like this project

Give it a ⭐ on GitHub!
