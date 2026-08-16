# 📉 Global Tech Layoffs Analysis (2020-2024)


## 📖 Project Overview
This project is an end-to-end data analysis of the global tech layoffs dataset. The primary objective is to clean, standardize, and analyze the raw data using advanced **SQL** to uncover trends, identify the most impacted industries, and track the timeline of workforce reductions during the recent economic downturn.

## 🛠️ Tools & Technologies
* **Database Engine:** MySQL
* **Development Environment:** Visual Studio Code (VS Code) with SQLTools extension
* **Core Skills Applied:** Common Table Expressions (CTEs), Window Functions, Self-Joins, Data Imputation, Time Series Aggregation, Data Type Casting.

## 📂 Repository Structure
* `01-dataset_layoffs_Main_file.csv`: The raw dataset (updated to the 2024 version), Link(https://www.kaggle.com/datasets/swaptr/layoffs-2022).
* `02-dataset_layoffs_after_cleaning.csv`: The fully cleaned and standardized dataset, ready for dashboarding or machine learning tasks.
* `SQL-01_layoffs_data_cleaning.sql`: SQL script handling data deduplication, standardization, and missing value imputation.
* `SQL-02_layoffs_eda.sql`: SQL script containing exploratory data analysis, ranging from basic aggregations to complex rolling metrics.

## ⚙️ Methodology
### 1. Data Cleaning
* **Staging Architecture:** Created iterative staging tables to preserve raw data integrity throughout the cleaning pipeline.
* **Deduplication:** Utilized `ROW_NUMBER()` over partitioned data to accurately identify and safely remove duplicate records.
* **Standardization:** Cleaned whitespace, standardized categorical variables (e.g., industry and country names), and securely cast text-based dates into strictly formatted `DATE` and `DATETIME` types.
* **Data Imputation:** Employed self-joins to intelligently populate missing `industry` data based on matching company and location identifiers.

### 2. Exploratory Data Analysis (EDA)
* **Macro Trends:** Aggregated data to map out the distribution of layoffs across countries, industries, and company funding stages.
* **Time Series:** Analyzed workforce reductions on a yearly and monthly basis to identify exact peak crisis periods.
* **Advanced Metrics:** Calculated cumulative rolling totals of layoffs month-over-month using `SUM() OVER()`, and ranked the top 5 most dominant companies in layoffs strictly partitioned by year using `DENSE_RANK()`.

## 📊 Key Insights
*(Note: Replace these placeholders with the actual insights generated from your SQL queries)*
* **Peak Layoff Period:** The data reveals that **[Month, Year]** saw the most significant spike in global layoffs, totaling **[Number]** employees.
* **Hardest Hit Industry:** The **[Industry Name]** sector suffered the most severe impact, accounting for **[Number]** total layoffs globally.
* **Major Startup Collapses:** Several companies that raised over **$[Number]** million in funding ultimately laid off 100% of their workforce, highlighting that heavy capital did not guarantee immunity from the downturn.
* **Geographical Impact:** The **[Country Name]** experienced the highest volume of job losses, affecting **[Number]** individual companies.


## 💻 How to Run This Project

1. **Clone the Repository:** 
   Clone this repository to your local machine using `git clone`.
2. **Database Setup:** 
   Open your MySQL environment (e.g., via the SQLTools extension in VS Code) and import the raw dataset `01-dataset_layoffs_Main_file.csv`. Name the initial table `layoffs`.
3. **Execute Data Cleaning:** 
   Run the `SQL-01_layoffs_data_cleaning.sql` script sequentially. This script will automatically create staging tables, remove duplicates, standardize text formats, safely cast data types, and output the final clean table (`layoffs_staging_3`).
4. **Access Clean Data:** 
   You can export the results of the final cleaning step, or directly use the provided `02-dataset_layoffs_after_cleaning.csv` to build dashboards in visualization tools like Power BI or Tableau.
5. **Run Exploratory Analysis:** 
   Execute the `SQL-02_layoffs_eda.sql` script to dive into the data. This script contains advanced SQL queries (CTEs, Window Functions) that generate the insights mentioned above.

## 👨‍💻 Author
**[Abdulazez Negm]**
Senior Mathematics and Computer Science Student | Data Analyst
* [LinkedIn Profile](https://www.linkedin.com/in/abdulaziz-negm/)
* [GitHub Profile](https://github.com/AbdulazezNegm)
* [Email Address](abdulazeznegm@gmail.com)