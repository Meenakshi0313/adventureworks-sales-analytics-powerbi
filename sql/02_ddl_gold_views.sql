USE AdventureWorksDW2025;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'gold')
BEGIN
    EXEC('CREATE SCHEMA gold');
END;
GO

-- 1. Gold Dimension: Products
CREATE OR ALTER VIEW gold.dim_products
AS
SELECT
    p.ProductKey,
    p.ProductAlternateKey AS product_sku,
    p.EnglishProductName AS product_name,
    COALESCE(pc.EnglishProductCategoryName, 'Uncategorized') AS product_category,
    COALESCE(psc.EnglishProductSubcategoryName, 'Uncategorized') AS product_subcategory,
    p.ModelName AS model_name,
    COALESCE(p.ProductLine, 'N/A') AS product_line,
    COALESCE(p.Class, 'N/A') AS product_class,
    COALESCE(p.Style, 'N/A') AS product_style,
    COALESCE(p.Color, 'N/A') AS color,
    COALESCE(p.SizeRange, 'N/A') AS size_range,
    p.Weight AS weight,
    CAST(p.FinishedGoodsFlag AS BIT) AS is_finished_good,
    p.StandardCost AS standard_cost,
    p.ListPrice AS list_price,
    p.DealerPrice AS dealer_price,
    CASE 
        WHEN p.ListPrice > 0 THEN CAST((p.ListPrice - p.StandardCost) / p.ListPrice AS DECIMAL(10, 4))
        ELSE 0.0
    END AS list_margin_pct,
    CASE WHEN p.EndDate IS NULL THEN 'Active' ELSE 'Discontinued' END AS product_status
FROM dbo.DimProduct p
LEFT JOIN dbo.DimProductSubcategory psc
    ON p.ProductSubcategoryKey = psc.ProductSubcategoryKey
LEFT JOIN dbo.DimProductCategory pc
    ON psc.ProductCategoryKey = pc.ProductCategoryKey;
GO

-- 2. Gold Dimension: Customers (Internet Sales)
CREATE OR ALTER VIEW gold.dim_customers
AS
SELECT
    c.CustomerKey,
    c.CustomerAlternateKey AS customer_code,
    CONCAT(
        c.FirstName,
        CASE WHEN c.MiddleName IS NOT NULL AND LTRIM(RTRIM(c.MiddleName)) <> '' THEN ' ' + c.MiddleName ELSE '' END,
        ' ',
        c.LastName
    ) AS customer_name,
    CASE LTRIM(RTRIM(c.Gender))
        WHEN 'M' THEN 'Male'
        WHEN 'F' THEN 'Female'
        ELSE 'Unknown'
    END AS gender,
    DATEDIFF(YEAR, c.BirthDate, CAST('2014-01-28' AS DATE)) AS age,
    CASE 
        WHEN DATEDIFF(YEAR, c.BirthDate, CAST('2014-01-28' AS DATE)) < 30 THEN 'Under 30'
        WHEN DATEDIFF(YEAR, c.BirthDate, CAST('2014-01-28' AS DATE)) BETWEEN 30 AND 39 THEN '30-39'
        WHEN DATEDIFF(YEAR, c.BirthDate, CAST('2014-01-28' AS DATE)) BETWEEN 40 AND 49 THEN '40-49'
        WHEN DATEDIFF(YEAR, c.BirthDate, CAST('2014-01-28' AS DATE)) BETWEEN 50 AND 59 THEN '50-59'
        ELSE '60+'
    END AS age_group,
    CASE WHEN LTRIM(RTRIM(c.MaritalStatus)) = 'M' THEN 'Married' ELSE 'Single' END AS marital_status,
    c.YearlyIncome AS yearly_income,
    CASE 
        WHEN c.YearlyIncome < 40000 THEN '< $40K'
        WHEN c.YearlyIncome < 70000 THEN '$40K - $69K'
        WHEN c.YearlyIncome < 100000 THEN '$70K - $99K'
        ELSE '$100K+'
    END AS income_tier,
    c.TotalChildren AS total_children,
    c.EnglishEducation AS education_level,
    c.EnglishOccupation AS occupation,
    CASE WHEN LTRIM(RTRIM(c.HouseOwnerFlag)) = '1' THEN 'Homeowner' ELSE 'Non-Owner' END AS home_ownership,
    c.NumberCarsOwned AS cars_owned,
    c.CommuteDistance AS commute_distance,
    c.DateFirstPurchase AS first_purchase_date,
    COALESCE(g.City, 'Unknown') AS city,
    COALESCE(g.StateProvinceName, 'Unknown') AS state_province,
    COALESCE(g.EnglishCountryRegionName, 'Unknown') AS country_region
FROM dbo.DimCustomer c
LEFT JOIN dbo.DimGeography g
    ON c.GeographyKey = g.GeographyKey;
GO

-- 3. Gold Dimension: Resellers (Reseller Sales)
CREATE OR ALTER VIEW gold.dim_resellers
AS
SELECT
    r.ResellerKey,
    r.ResellerAlternateKey AS reseller_code,
    r.ResellerName AS reseller_name,
    r.BusinessType AS business_type,
    r.ProductLine AS primary_product_line,
    r.NumberEmployees AS employee_count,
    r.OrderFrequency AS order_frequency,
    r.AnnualSales AS annual_sales,
    r.AnnualRevenue AS annual_revenue,
    r.YearOpened AS year_opened,
    COALESCE(g.City, 'Unknown') AS city,
    COALESCE(g.StateProvinceName, 'Unknown') AS state_province,
    COALESCE(g.EnglishCountryRegionName, 'Unknown') AS country_region
FROM dbo.DimReseller r
LEFT JOIN dbo.DimGeography g
    ON r.GeographyKey = g.GeographyKey;
GO

-- 4. Gold Dimension: Sales Territories
CREATE OR ALTER VIEW gold.dim_territories
AS
SELECT
    SalesTerritoryKey,
    SalesTerritoryRegion AS territory_region,
    SalesTerritoryCountry AS territory_country,
    SalesTerritoryGroup AS territory_group
FROM dbo.DimSalesTerritory;
GO

-- 5. Gold Dimension: Promotions
CREATE OR ALTER VIEW gold.dim_promotions
AS
SELECT
    PromotionKey,
    EnglishPromotionName AS promotion_name,
    EnglishPromotionType AS promotion_type,
    EnglishPromotionCategory AS promotion_category,
    CAST(DiscountPct AS DECIMAL(10, 4)) AS discount_pct,
    MinQty AS min_qty,
    MaxQty AS max_qty
FROM dbo.DimPromotion;
GO

-- 6. Gold Dimension: Date
CREATE OR ALTER VIEW gold.dim_date
AS
SELECT
    DateKey,
    FullDateAlternateKey AS [date],
    CalendarYear AS [year],
    CalendarQuarter AS [quarter],
    CONCAT('Q', CalendarQuarter, ' ', CalendarYear) AS year_quarter,
    MonthNumberOfYear AS month_number,
    EnglishMonthName AS month_name,
    LEFT(EnglishMonthName, 3) + ' ''' + RIGHT(CAST(CalendarYear AS VARCHAR(4)), 2) AS month_year_label,
    CAST(DATEFROMPARTS(CalendarYear, MonthNumberOfYear, 1) AS DATE) AS month_start_date,
    DayNumberOfWeek AS day_of_week_num,
    EnglishDayNameOfWeek AS day_of_week_name
FROM dbo.DimDate
WHERE FullDateAlternateKey BETWEEN '2010-12-29' AND '2014-01-28';
GO

-- 7. Gold Fact: Internet Sales (B2C)
CREATE OR ALTER VIEW gold.fact_internet_sales
AS
SELECT
    f.SalesOrderNumber AS order_number,
    f.SalesOrderLineNumber AS order_line_number,
    'Internet (B2C)' AS sales_channel,
    f.OrderDateKey,
    f.DueDateKey,
    f.ShipDateKey,
    f.ProductKey,
    f.CustomerKey,
    f.SalesTerritoryKey,
    f.PromotionKey,
    curr.CurrencyAlternateKey AS currency_code,
    CAST(f.OrderDate AS DATE) AS order_date,
    CAST(f.DueDate AS DATE) AS due_date,
    CAST(f.ShipDate AS DATE) AS ship_date,
    DATEDIFF(DAY, f.OrderDate, f.ShipDate) AS days_to_ship,
    CASE WHEN f.ShipDate <= f.DueDate THEN 'On Time' ELSE 'Late' END AS shipping_sla_status,
    f.OrderQuantity AS order_quantity,
    f.UnitPrice AS unit_price,
    f.ExtendedAmount AS extended_amount,
    f.DiscountAmount AS discount_amount,
    f.TotalProductCost AS total_product_cost,
    f.SalesAmount AS sales_amount,
    (f.SalesAmount - f.TotalProductCost) AS gross_profit,
    f.TaxAmt AS tax_amount,
    f.Freight AS freight_amount
FROM dbo.FactInternetSales f
LEFT JOIN dbo.DimCurrency curr
    ON f.CurrencyKey = curr.CurrencyKey;
GO

-- 8. Gold Fact: Reseller Sales (B2B)
CREATE OR ALTER VIEW gold.fact_reseller_sales
AS
SELECT
    f.SalesOrderNumber AS order_number,
    f.SalesOrderLineNumber AS order_line_number,
    'Reseller (B2B)' AS sales_channel,
    f.OrderDateKey,
    f.DueDateKey,
    f.ShipDateKey,
    f.ProductKey,
    f.ResellerKey,
    f.EmployeeKey,
    f.SalesTerritoryKey,
    f.PromotionKey,
    curr.CurrencyAlternateKey AS currency_code,
    CAST(f.OrderDate AS DATE) AS order_date,
    CAST(f.DueDate AS DATE) AS due_date,
    CAST(f.ShipDate AS DATE) AS ship_date,
    DATEDIFF(DAY, f.OrderDate, f.ShipDate) AS days_to_ship,
    CASE WHEN f.ShipDate <= f.DueDate THEN 'On Time' ELSE 'Late' END AS shipping_sla_status,
    f.OrderQuantity AS order_quantity,
    f.UnitPrice AS unit_price,
    f.ExtendedAmount AS extended_amount,
    f.DiscountAmount AS discount_amount,
    f.TotalProductCost AS total_product_cost,
    f.SalesAmount AS sales_amount,
    (f.SalesAmount - f.TotalProductCost) AS gross_profit,
    f.TaxAmt AS tax_amount,
    f.Freight AS freight_amount
FROM dbo.FactResellerSales f
LEFT JOIN dbo.DimCurrency curr
    ON f.CurrencyKey = curr.CurrencyKey;
GO
