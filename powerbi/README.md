# Power BI Dashboard — HR Attrition Analysis

Build your dashboard here using `data/hr_employee_data.csv` as the source.

## Suggested KPIs & Visuals:
- Total Employees (Card)
- Total Attrition / Attrition Rate % (Card)
- Attrition by Department (Bar Chart)
- Attrition by Job Role (Bar Chart)
- Attrition: Overtime vs No Overtime (Donut Chart)
- Satisfaction Scores: Stayed vs Left (Clustered Bar Chart)
- Attrition by Tenure Bracket (Bar Chart)
- Monthly Income Distribution: Stayed vs Left (Box Plot)
- Slicers: Department, Job Role, Gender, Overtime, Tenure Bracket

## Suggested DAX Measures
```
Total Employees = COUNTROWS(Employees)

Employees Left = CALCULATE(COUNTROWS(Employees), Employees[Attrition]="Yes")

Attrition Rate % = DIVIDE([Employees Left], [Total Employees], 0) * 100

Avg Monthly Income = AVERAGE(Employees[MonthlyIncome])
```

Save your finished file here as `hr_attrition_dashboard.pbix`.
