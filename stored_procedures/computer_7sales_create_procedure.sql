CREATE PROCEDURE computer_sp_dim_sales_data

AS
BEGIN
----------------------------------7.Sales
SELECT * FROM [computer_std_raw].[dbo].[dim_sales_data]
SELECT DISTINCT 
      [Sales_Person_Name]
      ,[Sales_Person_Department]
      ,[Sale_Price]
  FROM [computer_std_raw].[dbo].[dim_sales_data]

--dropping & inserting
DROP TABLE [computer_std_raw].[dbo].[dim_sales_data]
CREATE TABLE [computer_std_raw].[dbo].[dim_sales_data](
    [SalesID] INT IDENTITY (1,1) PRIMARY KEY,
	[Sales_Person_Name] [nvarchar](50) NOT NULL,
	[Sales_Person_Department] [nvarchar](50) NOT NULL,
	[Sale_Price] [int] NOT NULL
) 
INSERT INTO [computer_std_raw].[dbo].[dim_sales_data] (
Sales_Person_Name,
Sales_Person_Department,
Sale_Price
)
SELECT Sales_Person_Name, Sales_Person_Department, Sale_Price
FROM [computer_std_raw].[dbo].[1772542271737_pc_data];
END;