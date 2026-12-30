USE EcommerceCustomerAnalytics;

-- Rewritten script: remove exact duplicate rows
SELECT DISTINCT *
INTO Ecommerce_Retail_Final
FROM dbo.Ecommerce_Retail_Cleaned;

-- Check the row count
SELECT COUNT(*) AS Final_Rows
FROM dbo.Ecommerce_Retail_Final;

SELECT COUNT(*) AS Distinct_Cleaned_Rows
FROM (SELECT DISTINCT * FROM dbo.Ecommerce_Retail_Cleaned) AS t;