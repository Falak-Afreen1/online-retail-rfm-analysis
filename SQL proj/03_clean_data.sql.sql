USE EcommerceCustomerAnalytics;

SELECT 
  *,
  TRY_CONVERT(DATETIME2(0),InvoiceDate,105) AS InvoiceDate_cleaned,
  TRY_CONVERT(DECIMAL(10,2),Price)AS Price_Cleaned

INTO Ecommerce_Retail_Cleaned
FROM dbo.Ecommerce_Retail_Combined;

