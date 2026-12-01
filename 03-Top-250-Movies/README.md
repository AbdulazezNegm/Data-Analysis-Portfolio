# 🎬 IMDb Top 250 Movies — Web Scraping & Power BI Analysis

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![BeautifulSoup](https://img.shields.io/badge/Web_Scraping-BeautifulSoup-4B8BBE?style=for-the-badge)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## 📌 Project Overview
An end-to-end data analytics project combining **automated web scraping in Python** with **interactive business intelligence in Microsoft Power BI**. The project extracts, cleans, and analyzes the **IMDb Top 250 Movies** dataset to uncover historical cinema trends, audience voting behavior, runtime patterns, and age-rating demographics across more than a century of filmmaking (**1920s–2020s**).

Designed with IMDb's signature dark-and-gold visual identity, the Power BI report enables dynamic decade-level filtering to compare classic cinema against modern blockbusters.

---

## 📂 Repository Structure
```text
├── dashboard/      # Interactive Microsoft Power BI report (.pbix)
├── data/           # Scraped and cleaned IMDb Top 250 dataset (.csv)
├── images/         # High-resolution dashboard screenshots
├── script/         # Python web scraping script using BeautifulSoup (.py / .ipynb)
└── README.md       # Project documentation, methodology, and analytical insights
```

---

## 🛠️ End-to-End Workflow
1. **Automated Data Extraction (`Script/`):** Built a custom **Python** scraper using `BeautifulSoup` and `requests` to parse movie rankings, titles, release years, runtimes, IMDb ratings, total audience votes, and age certifications directly into a structured `.csv` file.
2. **Data Inspection & Cleaning (`Data/`):** Audited raw scraped fields, converted formatted vote strings (e.g., `M`/`K`) and duration strings (`hrs/mins`) into clean numeric measures, standardized age certification categories (`Adults +17`, `Teens +13`, `Family`, `All Ages`), and engineered decade cohorts (`1920`–`2020`).
3. **Data Modeling & DAX KPIs (`Dashboard/`):** Created dynamic DAX measures for `Total Movies`, `Average Time`, `Average Rate`, `Total Votes`, and `Average Votes` that respond instantaneously to multi-decade slicer selections.
4. **Interactive Visual Storytelling:** Built a single-page executive dashboard featuring decade filter buttons, a dynamic Top 10 leaderboard, a decade combo trend chart, an age-category treemap, a rating-to-votes distribution chart, and a multi-variable correlation scatter plot.

---

## 📊 Core KPIs & Era Comparison

| Metric | All-Time Top 250 (`Select all`) | Modern Era (`1980s–2020s`) | Key Takeaway |
| :--- | :---: | :---: | :--- |
| **Total Movies** | **250** | **175** | **70%** of IMDb Top 250 films were released from 1980 onward |
| **Average Runtime** | **132.7 min** | **134.1 min** | Modern top-rated films run slightly longer than classic titles |
| **Average Rating** | **8.3** | **8.3** | Rating quality remains remarkably consistent across eras |
| **Total Audience Votes** | **195M** | **164M** | **84.1%** of all votes come from movies released in 1980–2020s |
| **Average Votes / Movie** | **779.9K** | **935.9K** | Modern films attract **+20%** higher average engagement per title |

---

## 🖥️ Dashboard Previews

### 1. All-Time Overview (`Select all` — 1920s to 2020s)
Full historical view displaying all 250 movies, led by **The Shawshank Redemption (#1)**, **The Godfather (#2)**, **The Dark Knight (#3)**, **The Godfather Part II (#4)**, and **The Lord of the Rings: The Return of the King (#5)**.
![IMDb Full Dashboard](Images/Dashboard-01.jpg)

### 2. Multi-Decade Filtered View (`1980s–2020s` Slice)
Dynamic filtering demonstrating how the Top 10 leaderboard, KPI cards, and age-category vote shares recalculate automatically when isolating modern cinema.
![IMDb Filtered Dashboard](Images/Dashboard-02.jpg)

---

## 🔍 Key Analytical Insights

* **The Golden Decades of Top-Rated Cinema:** Movie representation in the Top 250 surges steadily from the 1920s, peaking in the **2000s (~48 movies)**, **2010s (~44 movies)**, and **1990s (~42 movies)**—reflecting both higher global production volume and stronger audience recency bias.
* **Mature Content Dominates Engagement:** **Adults (+17)** titles account for **104M votes (53.3%)** of all audience engagement, more than double **Teens (+13)** at **43M votes (22.1%)**, followed by **All Ages (25M)** and **Family/Other (~23M)**.
* **Rating vs. Vote Volume Sweet Spot:** While elite masterpieces rated **9.0–9.3** achieve the highest *per-movie* vote averages (1.5M–3.0M+ votes each, as seen in the scatter plot), the **8.1–8.2** rating tiers generate the highest *cumulative* vote volume (**>70M combined votes**) due to the large concentration of popular hits in that range.
* **Recency Effect on Voting Power:** Although pre-1980 classics make up **30% (75 films)** of the list, they generate only **15.9% (31M)** of total votes, confirming a strong digital-era skew in online audience participation.

---

## 🚀 How to Use
1. **Run the Scraper (Optional):** Navigate to `Script/`, install dependencies (`pip install requests beautifulsoup4 pandas`), and run the Python script to refresh the raw `.csv` dataset in `Data/`.
2. **Explore the Dashboard:** Open the `.pbix` file inside `Dashboard/` using **Microsoft Power BI Desktop**.
3. **Interactive Filtering:** Click any decade button (`1920` through `2020`) at the top—or hold `Ctrl` to select multiple decades—to dynamically slice all KPIs and visuals, and click `Select all` to reset.