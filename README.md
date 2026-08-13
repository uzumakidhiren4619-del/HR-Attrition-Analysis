# 👥 HR Employee Attrition Analysis

Analyzed data for 1,200 employees to identify the key drivers of attrition and provide actionable retention recommendations — using **SQL, Python, Power BI, and Excel**.

![Python](https://img.shields.io/badge/Python-3.12-blue)
![SQL](https://img.shields.io/badge/SQL-Server-orange)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow)
![Excel](https://img.shields.io/badge/Excel-Pivot%20Analysis-green)

---

## 🎯 Objective

To help HR and business leaders understand **why employees leave**, identify at-risk employee segments, and recommend data-driven retention strategies.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **SQL** | Attrition rate calculations, segment breakdowns, risk-factor queries |
| **Python (Pandas, Matplotlib, Seaborn)** | Data cleaning, EDA, and visualization |
| **Power BI** | Interactive HR attrition dashboard |
| **Excel** | Pivot tables and summary reports |

---

## 📁 Repository Structure

```
HR-Attrition-Analysis/
│
├── data/
│   └── hr_employee_data.csv           # 1,200 employee records
│
├── sql/
│   └── hr_analysis_queries.sql        # 12 analysis queries
│
├── python/
│   └── hr_attrition_eda.ipynb         # Full EDA notebook
│
├── excel/
│   └── hr_pivot_analysis.xlsx         # Pivot tables + charts
│
├── powerbi/
│   └── README.md                      # Dashboard build guide
│
├── images/
│   ├── attrition_overview.png
│   ├── attrition_by_department.png
│   ├── attrition_by_overtime.png
│   ├── satisfaction_comparison.png
│   └── attrition_by_tenure.png
│
└── README.md
```

---

## 📊 Dataset Overview

| Column | Description |
|---|---|
| `EmployeeID` | Unique employee identifier |
| `Age`, `Gender`, `MaritalStatus` | Demographics |
| `Department`, `JobRole` | Organizational details |
| `Education`, `EducationField` | Educational background |
| `BusinessTravel`, `DistanceFromHome` | Work logistics |
| `YearsAtCompany`, `TotalWorkingYears` | Tenure |
| `MonthlyIncome` | Compensation |
| `JobSatisfaction`, `EnvironmentSatisfaction`, `WorkLifeBalance` | Satisfaction scores (1–4) |
| `PerformanceRating` | Performance score |
| `OverTime` | Whether employee regularly works overtime |
| `NumCompaniesWorked` | Job-hopping indicator |
| `YearsSinceLastPromotion`, `TrainingTimesLastYear` | Career growth indicators |
| `Attrition` | Target variable — Yes/No |

---

## 📈 Key Insights

### 1. Overall Attrition Rate
**36.8%** of employees in the dataset left the company — a high rate that signals a serious retention issue.

![Attrition Overview](images/attrition_overview.png)

### 2. Attrition by Department
**Finance (41.2%)** and **HR (40.5%)** show the highest attrition rates, while Customer Support (32.1%) is the most stable.

![Department Attrition](images/attrition_by_department.png)

### 3. Overtime Is a Major Driver
Employees who work overtime leave at **47.7%**, compared to **32.3%** for those who don't — a 15+ point gap.

![Overtime Attrition](images/attrition_by_overtime.png)

### 4. Satisfaction Scores: Stayed vs Left
Employees who left consistently report **lower job satisfaction, environment satisfaction, and work-life balance** scores.

![Satisfaction Comparison](images/satisfaction_comparison.png)

### 5. Attrition by Tenure
Attrition is **highest among employees in their first 2 years**, suggesting onboarding and early engagement are critical.

![Tenure Attrition](images/attrition_by_tenure.png)

---

## 💡 HR Recommendations

1. **Review overtime policies** — especially in Finance and HR, where attrition is highest and overtime is common
2. **Strengthen onboarding programs** — the 0–2 year tenure bracket has the highest attrition risk
3. **Benchmark compensation** for roles where employees who left had below-average income
4. **Run regular satisfaction pulse surveys** to catch disengagement before it leads to resignation
5. **Investigate Finance/HR-specific pain points** through targeted exit interviews

---

## 🚀 How to Use This Project

1. Clone the repository
   ```bash
   git clone https://github.com/YOUR-USERNAME/HR-Attrition-Analysis.git
   ```
2. Import `data/hr_employee_data.csv` into your SQL database and run queries from `sql/hr_analysis_queries.sql`
3. Open `python/hr_attrition_eda.ipynb` in Jupyter Notebook to reproduce the analysis
4. Open `excel/hr_pivot_analysis.xlsx` to explore pivot tables
5. Follow `powerbi/README.md` to build the interactive dashboard in Power BI Desktop

---

## 📬 Connect With Me

**LinkedIn:** [(https://www.linkedin.com/in/dhiren-solanki-20b2bb313/)]
**Email:** [uzumakidhiren4619@gmail.com]

---

⭐ If you like this project, consider giving it a star!
