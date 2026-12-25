# AdventureWorks Sales Analytics (Power BI)

[![Power BI](https://img.shields.io/badge/Power_BI-PBIX_Report-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](power%20bi/)
[![T-SQL](https://img.shields.io/badge/SQL_Server-Gold_Layer_Views-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](sql)
[![Case Study](https://img.shields.io/badge/Case_Study-View_Summary-334155?style=for-the-badge)](images/case-study-adventureworks.png)

An interactive four-page Power BI sales analytics report built on SQL Server gold-layer views (`sql/`), covering omnichannel executive performance, product and category profitability, B2C internet customer behavior, and B2B reseller logistics[cite: 21, 23].

**Tech Stack:** SQL Server (T-SQL Gold Views) · Power BI Desktop (DAX) · Star-Schema Modeling[cite: 21, 22, 23]

---

## 🖼️ Dashboard Previews

### Page 1: Executive Overview
*Tracks **Revenue** (**$109.81M**), **Gross Profit** (**$12.55M**), **Gross Margin %** (**11.43%**), **Orders** (**31K**), and **Avg Order Value** (**$3.49K**), paired with a monthly revenue/profit combo trend, yearly Internet vs. Reseller split (2010–2014), a territory donut (United States **57.37%**, Canada **14.89%**), and a promotion-category impact table[cite: 22, 24].*

<details open>
<summary>🔍 Click here to view Executive Omnichannel Overview</summary>

![Executive Omnichannel Overview](images/1_Executive_Omnichannel_Overview.png)[cite: 23, 24]

</details>

### Page 2: Product & Category Profitability
*Tracks **Total Discount Given** (**$527.51K**), **Avg Gross Profit per Unit** (**$45.68**), **Active Products Sold** (**350**), **Avg Unit Price** (**$399.63**), and **Units Sold** (**275K**), alongside category revenue vs. margin %, Top 10 products (led by `Mountain-200 Black, 38` at **$4.40M**), discount amount by category, and subcategory profitability (including `Touring Frames` at **($5.6K)** / **-0.34%**)[cite: 22, 25].*

<details>
<summary>🔍 Click here to view Product & Category Profitability</summary>

![Product & Category Profitability](images/2_Product_and_Category_Profitability.png)[cite: 23, 25]

</details>

### Page 3: B2C Internet Customer Intelligence
*Tracks **Avg. Orders / Customer** (**3.27**), **Unique Customers** (**18K**), **Avg Revenue / Customer** (**$1.59K**), **Repeat Customer %** (**37.14%**), and **Repeat Customer Revenue %** (**93.41%**), with income-tier/gender bars, age-group revenue (peaking at **30–39** with **$10.44M**), occupation rankings, and a country/commute breakdown table[cite: 22, 26].*

<details>
<summary>🔍 Click here to view B2C Internet Customer Intelligence</summary>

![B2C Internet Customer Intelligence](images/3_B2C_Internet_Customer_Intelligence.png)[cite: 23, 26]

</details>

### Page 4: B2B Reseller & Logistics Performance
*Tracks **Avg Reseller Order Value** (**$1.32K**), **Active Resellers** (**635**), **Avg Rev. per Reseller** (**$126.69K**), **Freight Cost % of Sales** (**2.50%**), and **Total Freight Cost** (**$2.01M**), paired with business-type and employee-size margin combos, country counts (led by United States with **391**), and a reseller account scorecard with `-` negative margin formatting (including `Retail Mall` at **-2.88%** / **($22.99K)**)[cite: 22, 27].*

<details>
<summary>🔍 Click here to view B2B Reseller & Logistics Performance</summary>

![B2B Reseller & Logistics Performance](images/4_B2B_Reseller_and_Logistics_Performance.png)[cite: 23, 27]

</details>

---

## 🛠️ Architecture & Workflow

- **SQL Layer (`sql/`):** Gold-layer schema and views (`gold_dim_*` and `gold_fact_*`) prepared from `AdventureWorksDW2025`[cite: 21, 23].
- **Semantic Model & UX:** Star-schema relationships (`gold_dim_customers`, `gold_dim_date`, `gold_dim_products`, `gold_dim_promotions`, `gold_dim_resellers`, `gold_dim_territories`, `gold_fact_internet_sales`, `gold_fact_reseller_sales`), centralized DAX measures, channel selector support, collapsible filter drawer, and formatted tooltips with `-` sign consistency for negative margins[cite: 22, 23, 24, 27].

---

## 📁 Repository Structure

```text
├── data/
│   └── AdventureWorksDW2025.bak              # SQL Server backup source
├── images/
│   ├── 1_Executive_Omnichannel_Overview.png
│   ├── 2_Product_and_Category_Profitability.png
│   ├── 3_B2C_Internet_Customer_Intelligence.png
│   └── 4_B2B_Reseller_and_Logistics_Performance.png
├── power bi/
│   └── (Power BI report workbook)
├── sql/
│   └── (Gold-layer SQL views and scripts)
├── LICENSE
└── README.md
