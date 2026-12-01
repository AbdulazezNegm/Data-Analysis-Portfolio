# 🏙️ Dubai Real Estate Analytics (2020–2026) — End-to-End BI & Geospatial Solution

![SQL](https://img.shields.io/badge/SQL-Data_Modeling_%26_Joins-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-EDA_%26_Matplotlib-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-4_Interactive_Dashboards-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Excel](https://img.shields.io/badge/Excel-Data_Auditing-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Status](https://img.shields.io/badge/Status-Flagship_Project-success?style=for-the-badge)

## 📌 Project Overview
A comprehensive, end-to-end real estate analytics and investment intelligence platform analyzing **$71.08 billion** in market value across **62,000 property listings** in Dubai (**2020–2026**). Sourced from **5 relational CSV datasets on Kaggle**, this project integrates **Excel**, **SQL**, **Python**, and **Microsoft Power BI** to evaluate macroeconomic market regimes, micro-level property valuation drivers, off-plan developer pipelines, and geospatial rental yields.

Built for real estate investors, developers, and market analysts, the solution features **4 interactive Power BI dashboards** equipped with geospatial mapping, dynamic valuation gauges, and multi-dimensional slicers.

---

## 📂 Repository Structure
```text
├── dashboard/      # Interactive 4-page Microsoft Power BI report (.pbix)
├── data/           # Raw Kaggle datasets (5 CSVs) & SQL-engineered master datasets
├── images/         # High-resolution exports of all 4 Power BI dashboards & Python visuals
├── scripts/        # SQL cleaning/joining scripts & Python EDA/Matplotlib notebooks
└── README.md       # End-to-end documentation, architecture, KPIs, and market insights
```

---

## 🛠️ End-to-End Data Architecture & Workflow

1. **Data Acquisition & Initial Auditing (`Excel` & `Kaggle`):**
   * Extracted **5 relational `.csv` files** from Kaggle covering secondary sales, off-plan launches, rental contracts, developer specs, and macroeconomic indicators.
   * Conducted initial schema inspection, null profiling, and outlier checks in **Microsoft Excel**.
2. **Relational Data Engineering & Cleaning (`SQL`):**
   * Loaded large-scale tables into **SQL** to perform high-speed deduplication, data type standardization, and multi-table `JOIN` operations across communities, property types, developer tiers, and economic regimes.
   * Exported clean, denormalized analytical tables ready for statistical exploration and BI modeling.
3. **Exploratory Data Analysis & Statistical Visualization (`Python`):**
   * Leveraged **Python (`Pandas`, `NumPy`, `Matplotlib`)** for rapid high-volume EDA, distribution testing, correlation checks (floor elevation, metro proximity, payment plans), and pre-BI visual validation.
4. **Enterprise BI & Geospatial Modeling (`Power BI`):**
   * Built a star-schema data model with custom **DAX** measures (Gross Rental Yield, Payback Period, Off-Plan Price Premium %, Fair Buy Price/Sqft) powering **4 specialized dashboards** with interactive Dubai geospatial maps.

---

## 📊 Executive KPIs at a Glance

| Domain | Core Metric | Value | Market Context |
| :--- | :--- | :---: | :--- |
| **Macro Market** | **Total Market Value** | **$71.08B** | Across **62.0K** active sale, off-plan, and rental listings |
| **Macro Market** | **Avg. Mortgage Rate** | **4.43%** | Tracks rate shifts from COVID lows to 2023–2026 stabilization |
| **Pricing Gap** | **Off-Plan vs. Secondary** | **$701 vs. $446 / Sqft** | Off-plan commands a **57.15%** average price premium |
| **Off-Plan Supply** | **Pipeline Volume** | **12.00K Units** | Spanning **172 projects** with a **3.09-year** average handover wait |
| **Investor ROI** | **Gross Rental Yield** | **7.80%** | **12-year** average payback period (**$1.01M** buy vs. **$83.56K** rent) |

---

## 🖥️ 4-Dashboard Walkthrough & Previews

### 1. Macro Market Overview (`Dashboard-01`)
Tracks overall market activity across 5 economic regimes (*COVID Dip 2020*, *Expo 2020 Recovery 2021*, *Capital Influx 2022*, *Golden Visa Expansion*, and *High Rates Era*), comparing price-per-sqft trajectories against mortgage rates and ranking ultra-luxury communities (**Bulgari Resort**, **Pearl Jumeira**, **La Mer**, **DIFC**, **Jumeirah Bay Island**).
![Dubai Macro Overview](images/Dashboard-01.jpg)

### 2. Property Valuation Simulator & Micro Price Drivers (`Dashboard-02`)
An interactive pricing simulator combining a **Dubai geospatial bubble map** with micro-driver analytics: floor elevation appreciation (floors 0–80+), metro walkability impact, and view premiums (**Sea +144.6%**, **Marina +97.6%**, **Golf Course +66.3%**, **Park +15.9%**).
![Property Valuation Simulator](images/Dashboard-02.jpg)

### 3. Off-Plan Market, Developers & Payment Plans (`Dashboard-03`)
Evaluates **12.00K off-plan units** across **172 projects** and **16 major developers** (led by **Binghatti [1,130]**, **Ellington [1,113]**, **Nakheel [978]**, **Meraas [845]**, and **Azizi [808]**), analyzing handover pipelines through **2028** and price premiums across payment structures (`50/50 Post-Handover` at **59.9%** down to `80/20` at **55.1%**).
![Off-Plan & Developers Dashboard](images/Dashboard-03.jpg)

### 4. Investor Yield & Buy vs. Rent Explorer (`Dashboard-04`)
Geospatial investment explorer plotting buy prices, annual rents (**$34.79/Sqft**), chiller-free vs. chiller-paid cheque structures (`1` to `12` cheques), and the **Top 10 High-Yield Communities** led by **The Valley (~10.7%)**, **Dubai South (~10.1%)**, **Sustainable City (~10.0%)**, and **Green Community (~10.0%)**.
![Investor Yield & Map Explorer](images/Dashboard-04.jpg)

---

## 🔍 Key Analytical Insights

* **The Off-Plan Premium & Handover Surge:** Off-plan properties trade at an average **$701/Sqft** compared to **$446/Sqft** for secondary ready units (**+57.15% premium**), driven by flexible post-handover payment plans. Supply pipeline data reveals a major handover wave peaking in **2026 (~3.8K units across Tier 1 & Tier 2 developers)**.
* **View & Elevation Value Multipliers:** Waterfront views are the single strongest micro-driver of property valuation—**Sea views add a +144.6% price premium** and **Marina views add +97.6%**, while high-rise floor elevation (60th+ floors) pushes valuations past **$1,200/Sqft**.
* **Suburban Communities Deliver Superior Rental Yields:** While ultra-luxury waterfront communities dominate capital appreciation, master-planned suburban communities (**The Valley, Dubai South, Sustainable City, Damac Hills 2, Expo City**) consistently deliver **9.5%–10.7% gross rental yields**, outperforming the **7.80%** citywide average.
* **Resilience Against Interest Rate Hikes:** Despite average mortgage rates climbing to **4.43%**, Dubai listing activity and price-per-sqft maintained upward momentum post-2022, cushioned by Golden Visa inflows, cash buyers, and developer payment plans.

---

## 🚀 How to Explore This Project
1. **Review the Data Pipeline (`scripts/` & `data/`):** Inspect the SQL cleaning/joining queries and run the Python EDA & Matplotlib scripts against the datasets in `data/`.
2. **Open the Interactive Report (`dashboard/`):** Launch the `.pbix` file in **Microsoft Power BI Desktop**.
3. **Simulate & Filter:** Navigate across all **4 dashboard pages** and use slicers (`Market Regime`, `Zone`, `Freehold Status`, `Property Type`, `View`, `Developer`, and `Payment Plan`) alongside the interactive **Dubai Maps** to evaluate specific investment scenarios.

---

## 👨‍💻 Author
**Abdulazez Negm**  
Senior Mathematics and Computer Science Student | Data Analyst  

* [LinkedIn Profile](https://www.linkedin.com/in/abdulaziz-negm/)
* [GitHub Profile](https://github.com/AbdulazezNegm)
* [Email Address](mailto:abdulazeznegm@gmail.com)