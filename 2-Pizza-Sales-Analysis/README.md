# 🍕 Pizza Sales & Delivery Performance Analysis (Excel Dashboard)

![Excel](https://img.shields.io/badge/Microsoft_Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Data Analysis](https://img.shields.io/badge/Data_Analysis-EDA_%26_KPIs-blue?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## 📌 Project Overview
An end-to-end exploratory data analysis (EDA) and interactive business intelligence project built in **Microsoft Excel**. Using a real-world dataset sourced from **Kaggle**, this project evaluates order volume, customer preferences, payment trends, and preparation/delivery efficiency across **1,004 pizza orders** spanning **5 major restaurant chains** and **84 locations** in the United States.

The primary goal is to uncover operational bottlenecks, identify high-performing product segments, and provide data-driven strategic recommendations for both existing pizza chains and prospective market entrants.

---

## 📂 Repository Structure
```text
├── Dashboard/      # Interactive Microsoft Excel workbook (.xlsx)
├── Data/           # Raw and cleaned Kaggle dataset files
├── Images/         # High-resolution exports of all dashboard views & reports
└── README.md       # Project documentation, insights, and recommendations
```

---

## 🛠️ Methodology & Workflow
1. **Data Sourcing:** Acquired the raw pizza order and delivery dataset from **Kaggle**.
2. **Data Cleaning & Preparation:** Standardized date/time formats, validated numerical fields (order counts and fulfillment durations), handled inconsistencies, and structured fields for dynamic slicing (`Workday` vs. `Weekend`, `Year`, `Month`).
3. **Exploratory Data Analysis (EDA) & KPI Engineering:** Calculated core business metrics including Total Orders, Total Fulfillment Time, Average Order Time by Chain/City/Size, and product mix distribution.
4. **Interactive Dashboard Design:** Built a multi-page Excel dashboard featuring a custom **left-hand navigation sidebar** with active-state visual indicators, dynamic slicers, and cross-filtered charts.
5. **Executive Reporting:** Synthesized analytical findings, operational anomalies, and actionable business strategies into bilingual executive reports (English & Arabic) embedded directly within the workbook.

---

## 📊 Core KPIs at a Glance

| Metric | Value | Key Takeaway |
| :--- | :---: | :--- |
| **Total Orders** | **1,004** | Tightly contested market across 5 chains (194–212 orders each) |
| **Restaurant Chains** | **5** | Domino's, Papa John's, Little Caesars, Marco's Pizza, Pizza Hut |
| **Pizza Varieties** | **12** | Top 3 types (Non-Veg, Veg, Cheese Burst) drive ~60% of volume |
| **Geographic Coverage** | **84 Cities** | Atlanta, GA leads demand with 78 orders |
| **Total Fulfillment Time** | **29,610 mins** | Overall average of ~29.5 minutes per order |
| **Fastest Chain** | **Papa John's** | **28.2 mins** average prep & delivery time |
| **Fastest City** | **Chicago, IL** | **25.2 mins** average fulfillment time |

---

## 🖥️ Dashboard Walkthrough & Previews

### 1. Executive Overview (`Dashboard-01`)
High-level summary of order volume, top 10 cities, restaurant market share, pizza sizes, and payment method distribution, controlled by `Weekend/Workday` and `Year (2024–2026)` slicers.
![Overview Dashboard](Images/Dashboard-01.jpg)

### 2. Orders & Sales Deep-Dive (`Dashboard-02`)
Focused view on product demand across all 12 pizza varieties and monthly order seasonality.
![Orders Analysis Dashboard](Images/Dashboard-02.jpg)

### 3. Time & Operational Efficiency (`Dashboard-03`)
Granular breakdown of preparation and delivery speed by city, restaurant chain, pizza size/type combinations, payment methods, and monthly trends.
![Time Analysis Dashboard](Images/Dashboard-03.jpg)

### 4. Built-In Analytical Reports (`Dashboard-04` & `Dashboard-05`)
Comprehensive executive summaries documenting statistical findings, operational anomalies, and business recommendations in both English and Arabic.
![English Analytical Report](Images/Dashboard-04.jpg)
![Arabic Analytical Report](Images/Dashboard-05.jpg)

---

## 🔍 Key Analytical Insights & Anomalies

### 1. Sales & Market Distribution
* **Intense Chain Competition:** **Domino's** leads with **212 orders**, closely followed by **Papa John's (204)**, **Little Caesars (199)**, **Marco's Pizza (195)**, and **Pizza Hut (194)**—a narrow 18-order spread between #1 and #5.
* **Product Concentration:** **Non-Veg (216)**, **Veg (202)**, and **Cheese Burst (188)** dominate customer demand, while **Vegan (132)** shows strong secondary traction. Conversely, **Thin Crust (2)** and **Deep Dish (6)** are virtually inactive.
* **Size & Geography:** **Medium** is the most ordered size (followed by Large), while **Atlanta, GA (78)**, **Milwaukee, WI (71)**, and **Louisville, KY (69)** represent the top 3 markets.

### 2. Speed & Efficiency
* **Speed Leaders vs. Laggards:** **Papa John's** is the fastest chain (**28.2 mins**), whereas market leader **Domino's** is the slowest (**30.3 mins**), revealing an inverse relationship between high order volume and delivery speed.
* **Regional Speed Gap:** **Chicago, IL** achieves the fastest fulfillment (**25.2 mins**), outperforming **Milwaukee, WI (30.4 mins)** by over 5 minutes per order.
* **Complexity Impact:** Larger and specialty combinations (e.g., XLarge Non-Veg/Vegan and Large Thai Chicken) reach up to **45.0 mins**, compared to **20.0–21.0 mins** for Medium Thin Crust and Small Vegan orders.

### 3. Operational Anomalies Identified
* **July Volume Drop:** Orders experienced a sharp, irregular drop in **July (<60 orders)** immediately following a June surge and preceding an August/September peak—pointing to a potential data collection gap, POS outage, or temporary store closures.
* **November Fulfillment Bottleneck:** Despite moderate order volume in **November**, average fulfillment time spiked significantly, indicating staffing shortages or seasonal logistics strain.

---

## 💡 Strategic Business Recommendations

### For Existing Restaurant Chains
* **Resolve High-Volume Bottlenecks:** Chains with high order volume (especially **Domino's**) should optimize kitchen dispatching and routing to bring average delivery times below the 30-minute mark and prevent long-term customer churn.
* **Menu & Inventory Pruning:** Phase out or rework ultra-slow-moving items (**Thin Crust** and **Deep Dish**) to reduce ingredient waste and kitchen complexity.
* **Seasonal Workforce Planning:** Hire part-time kitchen and delivery staff ahead of peak demand windows (**June, August, and September**) and address Q4 operational bottlenecks (**November**).

### For New Market Entrants & Investors
* **Lean Core Menu:** Launch with a focused menu centered on **Non-Veg, Veg, and Cheese Burst** pizzas in **Medium and Large** sizes to maximize inventory turnover and cash flow.
* **High-Opportunity Geo-Targeting:** Prioritize expansion in high-demand markets such as **Atlanta, Milwaukee, and Louisville**.
* **Speed as a Competitive Moat:** Build a logistics model targeting **under 28 minutes** per order to outperform the fastest incumbent (**Papa John's** at 28.2 mins).
* **Omnichannel POS Readiness:** Ensure full support for digital wallets, UPI, cards, and loyalty points alongside cash, reflecting strong customer adoption of diverse payment methods.

---

## 🚀 How to Use
1. Clone this repository or download the `.xlsx` file from the `Dashboard/` folder.
2. Open the workbook in **Microsoft Excel** (Desktop version recommended for full visual fidelity).
3. Use the **left navigation icons** to switch between *Overview*, *Orders Analysis*, *Time Analysis*, and *Executive Reports*, and use the top slicers to filter by **Day Type** or **Year**.