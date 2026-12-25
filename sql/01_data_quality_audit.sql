/*
================================================================================
AdventureWorksDW2025 - Data Quality & Pre-View Audit
Purpose: Validates channel totals, currency consistency, foreign-key integrity,
         invalid costs/amounts/dates, and dimension completeness prior to
         creating the gold-layer analytical views (02_ddl_gold_views.sql).
================================================================================
*/

USE AdventureWorksDW2025;
GO

-- 1. Channel Overview: Internet Sales vs. Reseller Sales
SELECT
    'Internet Sales' AS channel,
    MIN(OrderDate) AS min_order_date,
    MAX(OrderDate) AS max_order_date,
    COUNT(*) AS line_items,
    COUNT(DISTINCT SalesOrderNumber) AS unique_orders,
    SUM(SalesAmount) AS total_sales,
    SUM(TotalProductCost) AS total_cost,
    SUM(SalesAmount - TotalProductCost) AS gross_profit
FROM dbo.FactInternetSales
UNION ALL
SELECT
    'Reseller Sales' AS channel,
    MIN(OrderDate) AS min_order_date,
    MAX(OrderDate) AS max_order_date,
    COUNT(*) AS line_items,
    COUNT(DISTINCT SalesOrderNumber) AS unique_orders,
    SUM(SalesAmount) AS total_sales,
    SUM(TotalProductCost) AS total_cost,
    SUM(SalesAmount - TotalProductCost) AS gross_profit
FROM dbo.FactResellerSales;

-- 2. Currency Check: Are all rows USD or multi-currency?
SELECT
    'Internet Sales' AS channel,
    c.CurrencyAlternateKey,
    c.CurrencyName,
    COUNT(*) AS row_count
FROM dbo.FactInternetSales f
JOIN dbo.DimCurrency c ON f.CurrencyKey = c.CurrencyKey
GROUP BY c.CurrencyAlternateKey, c.CurrencyName
UNION ALL
SELECT
    'Reseller Sales' AS channel,
    c.CurrencyAlternateKey,
    c.CurrencyName,
    COUNT(*) AS row_count
FROM dbo.FactResellerSales f
JOIN dbo.DimCurrency c ON f.CurrencyKey = c.CurrencyKey
GROUP BY c.CurrencyAlternateKey, c.CurrencyName;

-- 3. Null Foreign Keys, Invalid Costs/Amounts, & Date Anomalies
SELECT
    'Internet Sales' AS channel,
    SUM(CASE WHEN ProductKey IS NULL THEN 1 ELSE 0 END) AS null_products,
    SUM(CASE WHEN CustomerKey IS NULL THEN 1 ELSE 0 END) AS null_entities,
    SUM(CASE WHEN SalesTerritoryKey IS NULL THEN 1 ELSE 0 END) AS null_territories,
    SUM(CASE WHEN PromotionKey IS NULL THEN 1 ELSE 0 END) AS null_promotions,
    SUM(CASE WHEN SalesAmount <= 0 OR OrderQuantity <= 0 THEN 1 ELSE 0 END) AS invalid_sales,
    SUM(CASE WHEN TotalProductCost IS NULL OR TotalProductCost <= 0 THEN 1 ELSE 0 END) AS invalid_cost,
    SUM(CASE WHEN ShipDate < OrderDate OR DueDate < OrderDate THEN 1 ELSE 0 END) AS invalid_dates
FROM dbo.FactInternetSales
UNION ALL
SELECT
    'Reseller Sales' AS channel,
    SUM(CASE WHEN ProductKey IS NULL THEN 1 ELSE 0 END) AS null_products,
    SUM(CASE WHEN ResellerKey IS NULL THEN 1 ELSE 0 END) AS null_entities,
    SUM(CASE WHEN SalesTerritoryKey IS NULL THEN 1 ELSE 0 END) AS null_territories,
    SUM(CASE WHEN PromotionKey IS NULL THEN 1 ELSE 0 END) AS null_promotions,
    SUM(CASE WHEN SalesAmount <= 0 OR OrderQuantity <= 0 THEN 1 ELSE 0 END) AS invalid_sales,
    SUM(CASE WHEN TotalProductCost IS NULL OR TotalProductCost <= 0 THEN 1 ELSE 0 END) AS invalid_cost,
    SUM(CASE WHEN ShipDate < OrderDate OR DueDate < OrderDate THEN 1 ELSE 0 END) AS invalid_dates
FROM dbo.FactResellerSales;

-- 4. Product Hierarchy & Customer Dimension Completeness
SELECT
    COUNT(*) AS total_products,
    SUM(CASE WHEN ProductSubcategoryKey IS NULL THEN 1 ELSE 0 END) AS uncategorized_products,
    SUM(CASE WHEN FinishedGoodsFlag = 0 THEN 1 ELSE 0 END) AS raw_or_non_salable_items
FROM dbo.DimProduct;

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN YearlyIncome IS NULL THEN 1 ELSE 0 END) AS null_income,
    SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS null_gender
FROM dbo.DimCustomer;
