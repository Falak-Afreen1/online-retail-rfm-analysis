USE EcommerceCustomerAnalytics;

-- Combine 2009-2010 and 2010-2011 data into one table
SELECT * INTO Ecommerce_Retail_Combined
FROM [Year 2009-2010]
UNION ALL
SELECT * FROM [Year 2010-2011];