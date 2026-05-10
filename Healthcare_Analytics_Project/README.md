# 🏥 Healthcare Patient Analytics Dashboard

![Dashboard Preview](Assets/dashboard_background.png)

## 📌 Project Overview
An end-to-end data analytics project analyzing **55,500 hospital patient records** to uncover insights on medical conditions, billing patterns, medication trends, and patient demographics.

This project demonstrates a complete data analyst workflow using **MySQL, Excel, and Power BI.**

---

## 🎯 Business Questions Answered
1. Which medical condition is most common among admitted patients?
2. Which age group has the highest admission rate?
3. Which medication is prescribed most frequently?
4. Which condition has the highest average billing amount?
5. What is the monthly patient admission trend?
6. Who are the top performing doctors per condition?
7. What is the average length of stay per condition?

---

## 🛠️ Tools Used
| Tool | Purpose |
|------|---------|
| MySQL | Data cleaning, exploration & advanced analysis |
| Excel | Data reporting & pivot table summaries |
| Power BI | Interactive dashboard & data visualization |
| Canva | Dashboard background & UI design |

---

## 📂 Project Structure
```
Healthcare_Analytics_Project/
├── SQL/
│   └── healthcare_analysis.sql       # 9 SQL queries including CTEs & Window Functions
├── Excel/
│   └── Healthcare_Analysis_Report.xlsx  # 11 sheets with pivot tables & charts
├── PowerBI/
│   └── Healthcare_Analytics_Dashboard.pbix  # Interactive dashboard
└── Assets/
    ├── dashboard_background.png      # Custom Canva background
    └── healthcare_dataset.csv        # Raw dataset
```

---

## 📊 Key Insights
> 💡 **Arthritis** is the most frequently diagnosed condition among admitted patients

> 💡 **Patients aged 41-60** have the highest admission rate, suggesting middle-aged adults are the primary patient demographic

> 💡 **Lipitor** is the most frequently prescribed medication, aligning with cardiovascular and chronic conditions being dominant

> 💡 **Obesity** has the highest average billing amount at **$25,805**, making it the most financially intensive condition to treat

> 💡 **Patient admissions remain consistent** throughout the year with no major seasonal spikes

> 💡 **Duplicate patient records** were detected and flagged during data quality check, ensuring accurate analysis

---

## 🔍 SQL Techniques Used
- ✅ Common Table Expressions (CTEs)
- ✅ Window Functions — RANK(), ROW_NUMBER(), SUM() OVER()
- ✅ PARTITION BY for grouped rankings
- ✅ DATEDIFF for length of stay calculation
- ✅ CASE WHEN for age group segmentation
- ✅ DATE_FORMAT for monthly trend analysis
- ✅ Duplicate detection using ROW_NUMBER()
- ✅ Running total using cumulative SUM()

---

## 📈 Dashboard Features
- 5 colorful KPI cards (Total Patients, Avg Billing, Avg Stay, Top Medication, Top Condition)
- Interactive slicers (Filter by Medication & Admission Type)
- Line chart — Monthly admission trend
- Bar chart — Billing by medical condition
- Donut chart — Age group distribution
- Bar chart — Most prescribed medications
- Bar chart — Patient count by condition
- Tooltip on hover for additional context

---

## 📁 Dataset
- **Source:** [Kaggle — Healthcare Dataset by Prasad](https://www.kaggle.com/datasets/prasad22/healthcare-dataset)
- **Records:** 55,500 rows
- **Columns:** 15 features including patient demographics, medical conditions, billing, and test results

---

## 👤 Author
**B. Praharsha**
Aspiring Data Analyst | SQL | MySQL | Power BI | Excel

📧 Connect on [LinkedIn](https://www.linkedin.com/in/praharsha-bheemini-7ab3b32b1/)

---

*This project was built as part of my data analyst portfolio to demonstrate end-to-end analytical skills.*
