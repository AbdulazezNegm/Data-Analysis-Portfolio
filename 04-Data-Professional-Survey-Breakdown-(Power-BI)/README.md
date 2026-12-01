# 📊 Data Professional Survey Breakdown — Power BI Analysis

![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Power Query](https://img.shields.io/badge/ETL-Power_Query-217346?style=for-the-badge)
![DAX](https://img.shields.io/badge/Modeling-DAX_Measures-blue?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## 📌 Project Overview
An end-to-end **Microsoft Power BI** business intelligence project analyzing survey responses from **630 data professionals** worldwide. Starting from a raw Excel survey file, the entire data transformation pipeline, metric modeling, and interactive visualization layer were built natively inside Power BI to explore global salary benchmarks, programming language preferences, demographic distributions, and career satisfaction levels.

---

## 📂 Repository Structure
```text
├── Dashboard/      # Interactive Microsoft Power BI report (.pbix)
├── Data/           # Raw Data Professional Survey Excel dataset (.xlsx)
├── Images/         # High-resolution dashboard screenshots
└── README.md       # Project documentation, methodology, KPIs, and insights
```

---

## 🛠️ Power BI Workflow & Technical Implementation
1. **Data Ingestion & Cleaning (`Power Query`):** Imported the raw `.xlsx` survey dataset directly into Power BI, cleaned inconsistent text entries, grouped sparse job titles and countries into clean `"Other"` categories, parsed salary ranges into numeric averages, and standardized demographic columns.
2. **Data Modeling & Calculations (`DAX`):** Engineered dynamic DAX measures for `Count of Survey Takers`, `Average Age`, `Average Salary`, `Work/Life Balance Score`, and `Salary Satisfaction Score` that respond instantaneously to cross-filtering.
3. **Interactive Visual Design:** Built an executive single-page dashboard combining KPI cards, gauge visuals (0–8 satisfaction scale), stacked bar charts, country treemaps, and gender distribution pie charts with full cross-highlighting enabled.

---

## 📊 Core KPIs & Segment Comparison

| Metric | Overall Survey (`All Roles`) | `R` Language Segment | Key Takeaway |
| :--- | :---: | :---: | :--- |
| **Survey Takers** | **630** | **101** | **R** accounts for **16.0%** of all respondents |
| **Average Age** | **30 yrs** | **30 yrs** | Consistent early-to-mid career demographic across tools |
| **Work/Life Balance** | **5.74 / 8.00** | **5.91 / 8.00** | Moderate-to-positive satisfaction across data roles |
| **Salary Satisfaction** | **4.27 / 8.00** | **4.05 / 8.00** | Compensation satisfaction lags behind work/life balance |
| **Gender Split** | **74.29% M / 25.71% F** | **11.9% M / 4.13% F** *(of total)* | Significant male majority across the data industry |

---

## 🖥️ Dashboard Previews

### 1. Full Executive Overview (`All Respondents`)
Complete breakdown across all 630 respondents showing salary rankings by role and country, programming language adoption, and satisfaction gauges.
![Survey Full Dashboard](Images/Dashboard-01.jpg)

### 2. Interactive Cross-Filtered View (`R` Programming Language)
Demonstrates Power BI cross-filtering by isolating the **101 R users** to compare their regional pay (`$72.82K` US, `$69.92K` Canada) and satisfaction scores against the broader market.
![Survey Filtered Dashboard](Images/Dashboard-02.jpg)

---

## 🔍 Key Analytical Insights

* **Compensation by Job Title:** **Data Scientists** command the highest average salary (**~$94K**), followed by **Data Architects (~$65K)**, **Data Engineers (~$62K)**, **Other (~$61K)**, and **Data Analysts (~$55K)**, while **Database Developers (~$33K)** and **Students/Job Seekers (~$27K)** earn significantly less.
* **Geographic Pay Disparities:** The **United States ($77.69K)** and **Canada ($67.84K)** lead global compensation by a wide margin over the **United Kingdom ($46.36K)**, **Other ($32.05K)**, and **India ($29.91K)**.
* **Python's Clear Dominance:** **Python** is the preferred programming language for over **66% (~420+ respondents)** of surveyed professionals across every job category—especially Data Analysts—outpacing **R (101)** and **Other (~95)** by more than 4x.
* **The Satisfaction Gap:** While data professionals report relatively healthy **Work/Life Balance (5.74/8)**, **Salary Satisfaction (4.27/8)** scores notably lower, indicating strong demand for better compensation alignment despite remote/flexible work perks.

---

## 🚀 How to Use
1. Download the `.pbix` file from the `Dashboard/` folder.
2. Open it in **Microsoft Power BI Desktop**.
3. Click any bar, country tile, or slice (e.g., **Python**, **Data Analyst**, or **United States**) to dynamically cross-filter all KPIs and visuals across the report.

---

## 👨‍💻 Author
**Abdulazez Negm**  
Senior Mathematics and Computer Science Student | Data Analyst  

* [LinkedIn Profile](https://www.linkedin.com/in/abdulaziz-negm/)
* [GitHub Profile](https://github.com/AbdulazezNegm)
* [Email Address](mailto:abdulazeznegm@gmail.com)