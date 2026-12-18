# AdventureWorks Sales Analytics (Power BI)

An interactive four-page Power BI sales analytics report built on SQL Server gold-layer views (`sql/`), covering omnichannel executive performance, product and category profitability, B2C internet customer behavior, and B2B reseller logistics[cite: 43, 44].

> **Status:** Initial `.pbix` and dashboard PNG exports are staged for review; a follow-up commit will replace the workbook and screenshots once tooltip number-formatting fixes are finalized.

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

## Architecture & Workflow

- **SQL Layer (`sql/`):** Gold-layer schema and views (`gold_dim_*` and `gold_fact_*`) prepared from AdventureWorks warehouse data[cite: 43, 44].
- **Semantic Model & UX (`power bi/`):** Star-schema relationships, DAX measures, channel selector support, and custom tooltips[cite: 44].
- **Pending Polish:** Standardizing compact tooltip number formatting across visuals before swapping in the updated `.pbix` and PNG exports.

## Repository Structure

```text
├── images/                                      # High-resolution dashboard screenshots
│   ├── 1_Executive_Omnichannel_Overview.png
│   ├── 2_Product_and_Category_Profitability.png
│   ├── 3_B2C_Internet_Customer_Intelligence.png
│   └── 4_B2B_Reseller_and_Logistics_Performance.png
├── power bi/                                     # Power BI Desktop report and model (.pbix)
│   └── AdventureWorks_Sales_Analytics.pbix
├── sql/                                          # Gold-layer SQL views and scripts
├── LICENSE                                       # MIT License
└── README.md                                     # Project documentation and overview
```
