# 📉 Global Tech Layoffs Analysis (2020–2024) — SQL & Excel

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![EDA](https://img.shields.io/badge/Analysis-Data_Cleaning_%26_KPIs-blue?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## 📖 Project Overview
An end-to-end data cleaning and exploratory data analysis (EDA) project examining global workforce reductions between **2020 and 2024**. Rather than focusing on visual dashboarding, this project emphasizes **database-level data engineering, rigorous cleaning, and KPI extraction** using **MySQL** and **Microsoft Excel** to uncover the hardest-hit industries, peak layoff timelines, geographic concentration, and startup shutdown trends.

---

## 📂 Repository Structure
```text
├── data/           # Raw Kaggle dataset & final standardized dataset (.csv)
├── images/         # SQL query code visuals & execution result screenshots
├── scripts/        # MySQL scripts for data cleaning (SQL-01) and EDA (SQL-02)
└── README.md       # Project documentation, methodology, KPIs, and insights
```

---

## 🛠️ Tools & Technologies
* **Database Engine:** MySQL
* **Spreadsheet & Validation Tool:** Microsoft Excel (initial inspection, formatting checks, and post-cleaning validation)
* **Development Environment:** Visual Studio Code (VS Code) with the SQLTools extension
* **Core SQL Techniques:** Common Table Expressions (CTEs), Window Functions (`ROW_NUMBER()`, `DENSE_RANK()`, `SUM() OVER()`), Self-Joins, Data Imputation, Time-Series Aggregation, and Data Type Casting.

---

## ⚙️ Methodology & Workflow

### 1. Data Cleaning & Standardization (`scripts/SQL-01_layoffs_data_cleaning.sql` & Excel)
* **Staging Architecture:** Built iterative staging tables (`layoffs_staging`) to preserve raw dataset integrity throughout the transformation pipeline.
* **Deduplication:** Applied `ROW_NUMBER()` partitioned across key attributes to isolate and safely remove duplicate records.
* **Standardization & Excel Validation:** Combined **MySQL** string functions and **Microsoft Excel** validation to trim whitespace, unify inconsistent industry and country labels (e.g., standardizing `Crypto` and `United States` variants), and cast text dates into proper `DATE` formats.
* **Missing Value Imputation:** Used self-joins to populate missing `industry` values by matching records with identical company names and locations.

### 2. Exploratory Data Analysis & KPI Extraction (`scripts/SQL-02_layoffs_eda.sql`)
* **Macro Aggregations:** Quantified total layoffs across industries, countries, individual companies, and funding stages.
* **Time-Series & Rolling Metrics:** Tracked yearly and monthly layoff trajectories and computed cumulative month-over-month rolling totals using `SUM() OVER()`.
* **Annual Company Rankings:** Ranked the top 5 companies with the highest layoffs per year using `DENSE_RANK()` partitioned by year.

---

## 📊 Key KPIs & Analytical Insights

| KPI / Dimension | Finding | Impact & Context |
| :--- | :---: | :--- |
| **Peak Layoff Month** | **January 2023 (`2023-01`)** | **89,709** employees laid off in a single month |
| **Hardest-Hit Industry** | **Retail** | **108,226** total global layoffs across the sector |
| **Most Impacted Country** | **United States** | **1,555** individual companies recorded layoffs |
| **100% Workforce Shutdowns** | **$36,970M+ Raised** | Combined funding raised by companies that laid off 100% of staff |

* **Peak Crisis Window:** Global layoffs surged dramatically entering Q1 2023, with **January 2023** marking the single worst month (**89,709** job cuts).
* **Sector Vulnerability:** Consumer-facing sectors led workforce reductions, topped by **Retail (108,226 layoffs)**, reflecting post-pandemic demand normalization and tightening margins.
* **Capital Was Not Immunity:** Companies that raised over **$36,970 million** in combined funding still shut down completely (**100% layoffs**), proving that heavy venture capital did not shield startups from macroeconomic downturns.
* **Geographic Concentration:** The **United States** experienced the broadest organizational impact, with **1,555** companies executing layoffs.

---

## 🖼️ Query & Execution Previews
Sample SQL query logic and execution output snapshots stored in `images/`:

![SQL Query Snippet](images/carbon.png)

---

## 💻 How to Run This Project
1. **Clone the Repository:** Download or clone this repository to your local machine.
2. **Database Setup:** Open **MySQL** (via MySQL Workbench or VS Code SQLTools) and import `data/dataset_layoffs_Main_file.csv` (sourced from the [Kaggle Global Layoffs Dataset](https://www.kaggle.com/datasets/swaptr/layoffs-2022)) into a table named `layoffs`.
3. **Execute Data Cleaning:** Run `scripts/SQL-01_layoffs_data_cleaning.sql` sequentially to generate the staging tables, deduplicate entries, standardize fields, and produce the clean table.
4. **Review Clean Output:** Inspect the final output directly or open `data/dataset_layoffs_after_cleaning.csv` in **Microsoft Excel**.
5. **Run Exploratory Queries:** Execute `scripts/SQL-02_layoffs_eda.sql` to reproduce all KPIs, rolling totals, and annual company rankings.

---

## 👨‍💻 Author
**Abdulazez Negm**  
Senior Mathematics and Computer Science Student | Data Analyst  

* [LinkedIn Profile](https://www.linkedin.com/in/abdulaziz-negm/)
* [GitHub Profile](https://github.com/AbdulazezNegm)
* [Email Address](mailto:abdulazeznegm@gmail.com)