# AdventureWorks Sales Analytics (Power BI)

[![Power BI Report](https://img.shields.io/badge/Power%20BI-PBIX_Report-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](power%20bi/)
[![SQL Views](https://img.shields.io/badge/T--SQL-Gold_Layer_Views-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](sql)
[![Case Study](https://img.shields.io/badge/Case%20Study-View%20Summary-2C3E50?style=for-the-badge&logo=readme&logoColor=white)](images/case-study-adventureworks.png)

An interactive four-page Power BI sales analytics report built on SQL Server gold-layer views (`sql/`), covering omnichannel executive performance, product and category profitability, B2C internet customer behavior, and B2B reseller logistics.

> **Status:** Initial report snapshot and PNG exports are published for review; a follow-up update will replace the workbook and screenshots once tooltip number-formatting fixes are finalized.

## Dashboard Previews

<details>
<summary>🔍 Click to view Executive Omnichannel Overview</summary>

![Executive Omnichannel Overview](images/1_Executive_Omnichannel_Overview.png)

</details>

<details>
<summary>🔍 Click to view Product & Category Profitability</summary>

![Product and Category Profitability](images/2_Product_and_Category_Profitability.png)

</details>

<details>
<summary>🔍 Click to view B2C Internet Customer Intelligence</summary>

![B2C Internet Customer Intelligence](images/3_B2C_Internet_Customer_Intelligence.png)

</details>

<details>
<summary>🔍 Click to view B2B Reseller & Logistics Performance</summary>

![B2B Reseller and Logistics Performance](images/4_B2B_Reseller_and_Logistics_Performance.png)

</details>

## Page & Metric Highlights

- **Executive Omnichannel Overview:** Tracks **Revenue** (`$109.81M`), **Gross Profit** (`$12.55M`), **Gross Margin %** (`11.43%`), **Orders** (`31K`), and **Avg Order Value** (`$3.49K`), paired with a monthly revenue/profit combo trend, yearly Internet vs. Reseller split (`2010–2014`), a territory donut (led by United States at `57.37%` and Canada at `14.89%`), and a promotion-category impact table.
- **Product & Category Profitability:** Tracks **Total Discount Given** (`$527.51K`), **Avg Gross Profit per Unit** (`$45.68`), **Active Products Sold** (`350`), **Avg Unit Price** (`$399.63`), and **Units Sold** (`275K`), alongside category revenue vs. margin %, Top 10 products (led by `Mountain-200 Black, 38` at `$4.4M`), discount amount by category, and subcategory profitability.
- **B2C Internet Customer Intelligence:** Tracks **Avg. Orders / Customer** (`3.27`), **Unique Customers** (`18K`), **Avg Revenue / Customer** (`$1.59K`), **Repeat Customer %** (`37.14%`), and **Repeat Customer Revenue %** (`93.41%`), with income-tier/gender bars, age-group revenue (peaking at `30-39` with `$10.4M`), occupation rankings, and a country/commute breakdown table.
- **B2B Reseller & Logistics Performance:** Tracks **Avg Reseller Order Value** (`$1.32K`), **Active Resellers** (`635`), **Avg Rev. per Reseller** (`$126.69K`), **Freight Cost % of Sales** (`2.50%`), and **Total Freight Cost** (`$2.01M`), paired with business-type and employee-size margin combos, country counts (led by United States with `391`), and a reseller account scorecard.

## Architecture & Workflow

- **SQL Layer (`sql/`):** Gold-layer schema and views (`gold_dim_*` and `gold_fact_*`) prepared from `AdventureWorksDW2025`.
- **Semantic Model & UX:** Star-schema relationships (`gold_dim_customers`, `gold_dim_date`, `gold_dim_products`, `gold_dim_promotions`, `gold_dim_resellers`, `gold_dim_territories`, `gold_fact_internet_sales`, `gold_fact_reseller_sales`), DAX measures, channel selector support, collapsible filter drawer, and custom tooltips.
- **Pending Polish:** Standardizing compact tooltip number formatting across visuals before swapping in the updated `.pbix` and PNG exports.

## Repository Structure

```text
├── data/                                        # SQL Server backup source
│   └── AdventureWorksDW2025.bak
├── docs/                                        # Additional project exports / notes
├── images/                                      # High-resolution dashboard screenshots
│   ├── 1_Executive_Omnichannel_Overview.png
│   ├── 2_Product_and_Category_Profitability.png
│   ├── 3_B2C_Internet_Customer_Intelligence.png
│   └── 4_B2B_Reseller_and_Logistics_Performance.png
├── sql/                                         # Gold-layer SQL views and scripts
├── LICENSE                                      # MIT License
└── README.md                                    # Project documentation and overview
```
