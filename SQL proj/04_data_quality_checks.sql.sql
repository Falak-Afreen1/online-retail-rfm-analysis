USE EcommerceCustomerAnalytics;
SELECT COUNT(*)
FROM Ecommerce_Retail_Cleaned
WHERE Customer_ID IS NULL;

SELECT COUNT(*) AS Missing_Description
FROM Ecommerce_Retail_Cleaned
WHERE Description IS NULL;

SELECT COUNT(*) AS Missing_InvoiceDates
FROM Ecommerce_Retail_Cleaned
WHERE InvoiceDate_Cleaned IS NULL;

SELECT Invoice,StockCode, Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country,
COUNT(*) AS ExactDupeCount

FROM dbo.Ecommerce_Retail_Cleaned
GROUP BY Invoice,
    StockCode, 
    Description,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country
HAVING COUNT(*) >1;
