-- create Database
create Database Retailcustomersanalysis;

-- select DB name
SELECT DB_NAME() AS Current_Database;

-- Use your DB
USE Retailcustomersanalysis;
GO

-- check where your tables are located
SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';

-- check rows in both data tables
SELECT COUNT(*) AS rows_2009_2010
FROM [dbo].[year 2009-2010];

SELECT COUNT(*) AS rows_2010_2011
FROM [dbo].[year 2010-2011];

-- combine both tables and convert date types safely.
SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,

    COALESCE(
        TRY_CONVERT(DATETIME2, InvoiceDate, 120),
        TRY_CONVERT(DATETIME2, InvoiceDate, 105)
    ) AS InvoiceDate,

    TRY_CONVERT(DECIMAL(10,2), Price) AS Price,
    Customer_ID,
    Country,
    '2009-2010' AS SourceSheet

INTO dbo.RetailCombined

FROM dbo.[year 2009-2010]

UNION ALL

SELECT
    Invoice,
    StockCode,
    Description,
    Quantity,

    COALESCE(
        TRY_CONVERT(DATETIME2, InvoiceDate, 120),
        TRY_CONVERT(DATETIME2, InvoiceDate, 105)
    ) AS InvoiceDate,

    TRY_CONVERT(DECIMAL(10,2), Price) AS Price,
    Customer_ID,
    Country,
    '2010-2011' AS SourceSheet

FROM dbo.[year 2010-2011];

-- check the conversion work completely
select count(*) as total_rows from dbo.retailcombined;  -- check total_rows
select count(*) as failed_dates from dbo.retailcombined where invoicedate is null;  -- check null dates in date column
select count(*) as failed_price from dbo.retailcombined where price is null;        -- check null prices in price column

-- Data exploration
-- check 1:  missing customer_id
select count(*) as missing_customer_id 
from dbo.retailcombined where customer_id is null;

-- check 2: negative or zero Quantity
select count(*) as negative_qty
from dbo.retailcombined where quantity <= 0;

-- check 3: missing Description
select count(*) as missing_description
from dbo.retailcombined
where description is null;

-- check 4: Exact Duplicate rows
select Invoice, stockCode, Description, Quantity, InvoiceDate, Price, Customer_id, Country,
        count(*) as ExactDUplicatecount
from dbo.retailcombined
group by Invoice, stockCode, Description, Quantity, InvoiceDate, Price, Customer_id, Country
having count(*) > 1;

-- deduplicated And produce the final cleaned table
WITH Deduped AS
(
    SELECT *,
        ROW_NUMBER() OVER
        (
            PARTITION BY
                Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
            ORDER BY (SELECT NULL)
        ) AS RowNum
    FROM dbo.RetailCombined
)

SELECT
    Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
INTO dbo.RetailCleaned
FROM Deduped
WHERE RowNum = 1;

-- data export for jupyter notebook.
select * from dbo.retailcleaned;

-- combined dataset export
select * from dbo.retailcombined;
